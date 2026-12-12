import json
import os
import wave
import numpy as np

UA = "Mozilla/5.0 (compatible; Google-Agent; +https://developers.google.com/crawling/docs/crawlers-fetchers/google-agent)"

def read_wav_mono(path):
    with wave.open(path, "rb") as wf:
        sr = wf.getframerate()
        nch = wf.getnchannels()
        sw = wf.getsampwidth()
        raw = wf.readframes(wf.getnframes())
    assert sw == 2, f"Expected 16-bit PCM, got {sw}"
    arr = np.frombuffer(raw, dtype=np.int16).astype(np.float32) / 32768.0
    if nch > 1:
        arr = arr.reshape(-1, nch).mean(axis=1)
    return sr, arr

def write_wav_mono(path, sr, arr):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    pcm = np.clip(arr * 32767.0, -32768, 32767).astype(np.int16)
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(sr)
        wf.writeframes(pcm.tobytes())

def split_into_exact_clauses(arr, sr, n_clauses):
    """
    Find voiced regions and split into exact `n_clauses` segments by selecting
    the (n_clauses - 1) longest low-energy silence valleys.
    """
    hop = int(sr * 0.005)   # 5ms
    win = int(sr * 0.015)   # 15ms
    n_frames = max(1, (len(arr) - win) // hop + 1)
    rms = np.zeros(n_frames, dtype=np.float32)
    for i in range(n_frames):
        seg = arr[i * hop : i * hop + win]
        rms[i] = np.sqrt(np.mean(seg * seg) + 1e-12)

    noise_floor = float(np.percentile(rms, 12))
    peak = float(np.percentile(rms, 95))

    # Sweep threshold to find clean silence runs >= 75ms
    best_silences = None
    for alpha in [0.06, 0.08, 0.045, 0.10, 0.13, 0.035, 0.16]:
        thr = max(noise_floor * 2.2, peak * alpha, 0.0035)
        voiced = rms > thr
        # Trim leading/trailing silence first
        v_idx = np.where(voiced)[0]
        if len(v_idx) < 10:
            continue
        first_v, last_v = int(v_idx[0]), int(v_idx[-1])
        # Find internal unvoiced runs between first_v and last_v
        runs = []
        i = first_v
        while i <= last_v:
            if not voiced[i]:
                j = i
                while j <= last_v and not voiced[j]:
                    j += 1
                dur_ms = (j - i) * 5.0
                if dur_ms >= 65.0:
                    min_e = float(rms[i:j].min())
                    runs.append((dur_ms, -min_e, i, j))
                i = j
            else:
                i += 1
        if len(runs) >= n_clauses - 1:
            # Pick top (n_clauses - 1) longest/deepest pauses
            runs_sorted = sorted(runs, key=lambda x: (x[0], x[1]), reverse=True)[: n_clauses - 1]
            runs_chrono = sorted(runs_sorted, key=lambda x: x[2])
            best_silences = (first_v, last_v, runs_chrono)
            if len(runs) == n_clauses - 1:
                break

    if best_silences is None:
        raise RuntimeError(f"Could not find {n_clauses - 1} clause pauses in audio (len={len(arr)/sr:.2f}s)")

    first_v, last_v, runs_chrono = best_silences
    pad_samples = int(sr * 0.022)  # keep 22ms natural breath onset/release around speech
    fade_samples = int(sr * 0.014) # 14ms cosine fade to prevent clicks

    segments = []
    cur_start = max(0, first_v * hop - pad_samples)
    for _, _, s_i, e_i in runs_chrono:
        seg_end = min(len(arr), s_i * hop + pad_samples)
        segments.append((cur_start, seg_end))
        cur_start = max(0, e_i * hop - pad_samples)
    seg_end = min(len(arr), (last_v + 1) * hop + pad_samples)
    segments.append((cur_start, seg_end))

    clips = []
    for s0, s1 in segments:
        clip = arr[s0:s1].copy()
        if len(clip) > fade_samples * 2:
            fade_in = 0.5 * (1.0 - np.cos(np.linspace(0, np.pi, fade_samples, dtype=np.float32)))
            fade_out = fade_in[::-1]
            clip[:fade_samples] *= fade_in
            clip[-fade_samples:] *= fade_out
        clips.append(clip)
    return clips

def assemble_paced_dialogue(wav_in, wav_out, clauses_meta):
    sr, arr = read_wav_mono(wav_in)
    clips = split_into_exact_clauses(arr, sr, len(clauses_meta))
    out_chunks = []
    timeline = []
    cursor_s = 0.15  # 150ms clean lead-in
    out_chunks.append(np.zeros(int(sr * 0.15), dtype=np.float32))

    for idx, (meta, clip) in enumerate(zip(clauses_meta, clips)):
        dur_s = len(clip) / float(sr)
        pause_ms = int(meta["pause_ms"])
        pause_samples = int(round(sr * (pause_ms / 1000.0)))
        entry = {
            "clause_index": idx,
            "speaker": meta["speaker"],
            "speaker_label": meta["speaker_label"],
            "text": meta["text"],
            "punct": meta["punct"],
            "start_s": round(cursor_s, 4),
            "end_s": round(cursor_s + dur_s, 4),
            "speech_dur_ms": round(dur_s * 1000.0, 1),
            "pause_after_ms": pause_ms,
            "gaze_map": meta["gaze_map"],
        }
        timeline.append(entry)
        out_chunks.append(clip)
        out_chunks.append(np.zeros(pause_samples, dtype=np.float32))
        cursor_s += dur_s + (pause_samples / float(sr))

    full_audio = np.concatenate(out_chunks)
    # Gentle peak normalize to -1.5 dBFS so dialogue is crystal clear
    pk = float(np.max(np.abs(full_audio)) + 1e-8)
    full_audio = full_audio * (0.84 / pk)
    write_wav_mono(wav_out, sr, full_audio)
    return round(len(full_audio) / float(sr), 4), timeline

def main():
    in1 = str(Path(__file__).resolve().parents[2] / "audio" / "raw" / "ps4_scene1_alys_rika_raw.wav")
    in2 = str(Path(__file__).resolve().parents[2] / "audio" / "raw" / "ps4_scene2_chaz_battle_raw.wav")
    audio_dir = str(Path(__file__).resolve().parents[2] / "audio")

    scene1_clauses = [
        {"speaker": "alys", "speaker_label": "莱娜", "text": "前面就是古老砂岩神殿的入口了，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "temple_gate", "rika": "alys", "chaz": "alys", "rune": "temple_gate", "demi": "alys"}},
        {"speaker": "alys", "speaker_label": "莱娜", "text": "大家放慢脚步。", "punct": "。", "pause_ms": 800,
         "gaze_map": {"alys": "chaz", "rika": "alys", "chaz": "alys", "rune": "alys", "demi": "alys"}},
        {"speaker": "alys", "speaker_label": "莱娜", "text": "法儿，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "rika", "rika": "alys", "chaz": "rika", "rune": "rika", "demi": "rika"}},
        {"speaker": "alys", "speaker_label": "莱娜", "text": "你感应到里面的生物能量了吗？", "punct": "？", "pause_ms": 800,
         "gaze_map": {"alys": "rika", "rika": "alys", "chaz": "rika", "rune": "rika", "demi": "rika"}},
        {"speaker": "rika", "speaker_label": "法儿", "text": "嗯，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "rika", "rika": "alys", "chaz": "rika", "rune": "rika", "demi": "rika"}},
        {"speaker": "rika", "speaker_label": "法儿", "text": "石门深处有一股狂暴的波动，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "rika", "rika": "temple_gate", "chaz": "rika", "rune": "temple_gate", "demi": "rika"}},
        {"speaker": "rika", "speaker_label": "法儿", "text": "正朝回廊逼近。", "punct": "。", "pause_ms": 800,
         "gaze_map": {"alys": "rika", "rika": "alys", "chaz": "rika", "rune": "rika", "demi": "rika"}},
        {"speaker": "rika", "speaker_label": "法儿", "text": "鲁迪，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "chaz", "rika": "chaz", "chaz": "rika", "rune": "chaz", "demi": "chaz"}},
        {"speaker": "rika", "speaker_label": "法儿", "text": "拔剑准备迎战吧。", "punct": "。", "pause_ms": 800,
         "gaze_map": {"alys": "chaz", "rika": "chaz", "chaz": "rika", "rune": "temple_gate", "demi": "chaz"}},
    ]

    scene2_clauses = [
        {"speaker": "chaz", "speaker_label": "鲁迪", "text": "变异魔兽冲出来了，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "enemy_head", "rika": "enemy_head", "chaz": "enemy_head", "rune": "enemy_head", "demi": "enemy_head"}},
        {"speaker": "chaz", "speaker_label": "鲁迪", "text": "盯紧它的头部动作。", "punct": "。", "pause_ms": 800,
         "gaze_map": {"alys": "enemy_head", "rika": "enemy_head", "chaz": "enemy_head", "rune": "enemy_head", "demi": "enemy_head"}},
        {"speaker": "chaz", "speaker_label": "鲁迪", "text": "莱娜姐，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "chaz", "rika": "enemy_head", "chaz": "alys", "rune": "enemy_head", "demi": "enemy_head"}},
        {"speaker": "chaz", "speaker_label": "鲁迪", "text": "法儿，", "punct": "，", "pause_ms": 400,
         "gaze_map": {"alys": "enemy_head", "rika": "chaz", "chaz": "rika", "rune": "enemy_head", "demi": "enemy_head"}},
        {"speaker": "chaz", "speaker_label": "鲁迪", "text": "我们一起上！", "punct": "！", "pause_ms": 800,
         "gaze_map": {"alys": "enemy_head", "rika": "enemy_head", "chaz": "enemy_head", "rune": "enemy_head", "demi": "enemy_head"}},
    ]

    dur1, tl1 = assemble_paced_dialogue(in1, os.path.join(audio_dir, "scene1_dialogue_paced.wav"), scene1_clauses)
    dur2, tl2 = assemble_paced_dialogue(in2, os.path.join(audio_dir, "scene2_battle_paced.wav"), scene2_clauses)

    manifest = {
        "pause_spec_ms": {"comma": 400, "period": 800},
        "scene1": {"wav": "res://audio/scene1_dialogue_paced.wav", "duration_s": dur1, "clauses": tl1},
        "scene2": {"wav": "res://audio/scene2_battle_paced.wav", "duration_s": dur2, "clauses": tl2},
    }
    out_json = os.path.join(audio_dir, "voice_gaze_timeline.json")
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=2)

    print(f"Scene 1 total={dur1}s ({len(tl1)} clauses):")
    for c in tl1:
        print(f"  [{c['start_s']:5.2f}s..{c['end_s']:5.2f}s] {c['speaker_label']}: {c['text']} -> pause={c['pause_after_ms']}ms")
    print(f"Scene 2 total={dur2}s ({len(tl2)} clauses):")
    for c in tl2:
        print(f"  [{c['start_s']:5.2f}s..{c['end_s']:5.2f}s] {c['speaker_label']}: {c['text']} -> pause={c['pause_after_ms']}ms")

if __name__ == "__main__":
    main()
