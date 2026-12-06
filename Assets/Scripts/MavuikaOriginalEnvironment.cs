using System;
using UnityEngine;
using UnityEngine.Rendering;

// Original ESP_Nt_General + Weather_ClearSky_Nt, after its profile transition.
// The selected 12:00 preview hour is explicit; it is not inferred from a video.
// This controller does not implement world probes, volume/cutscene overrides,
// MonoMoonCannonEnviro, HugePointLight, or the original shadow-map renderer.
[ExecuteAlways, DisallowMultipleComponent, DefaultExecutionOrder(-250)]
public sealed class MavuikaOriginalEnvironment : MonoBehaviour
{
    [Range(0f, 24f)] public float sourceHour = 12f;
    public Light mainLight;
    public TextAsset sourceValues;

    [NonSerialized] public SourceEnvironmentData.LightValues currentLight;
    [NonSerialized] public SourceEnvironmentData.CharacterValues currentCharacter;
    [NonSerialized] public Quaternion currentSunRotation, currentMoonRotation;
    [NonSerialized] public Vector3 currentOriginalCharacterAmbient;
    float ambientAppliedHour = float.NaN;

    void OnEnable()
    {
        ambientAppliedHour = float.NaN;
        // AddComponent initially has no serialized reference; Configure assigns it.
        if (mainLight != null) Apply();
    }

    void LateUpdate()
    {
        if (mainLight == null)
        {
            if (!Application.isPlaying) return;
            enabled = false;
            throw new InvalidOperationException("Original environment has no source main-light target.");
        }
        Apply();
    }

    public void Apply()
    {
        if (mainLight == null) throw new InvalidOperationException("Configure the original main light first.");
        if (float.IsNaN(sourceHour) || float.IsInfinity(sourceHour) || sourceHour < 0f || sourceHour > 24f)
            throw new ArgumentOutOfRangeException(nameof(sourceHour));
        if (sourceValues == null) sourceValues = Resources.Load<TextAsset>(SourceEnvironmentData.SourceResourcePath);
        if (sourceValues == null)
            throw new InvalidOperationException("Missing original environment source JSON: " + SourceEnvironmentData.SourceResourcePath);
        if (mainLight.type != LightType.Directional)
            throw new InvalidOperationException("This original environment branch requires a directional Light.");
        if (SourceEnvironmentData.EvaluateSky(sourceHour).ambientProbeGlobalMultiplier != 1f)
            throw new NotSupportedException("The recovered source ambient-probe branch currently supports its original multiplier 1 only.");

        currentLight = MavuikaOriginalCharacterLightingUpload.EvaluateClearSkyLightColors(sourceHour);
        currentCharacter = SourceEnvironmentData.EvaluateCharacter(sourceHour);
        currentSunRotation = SourceEnvironmentData.EvaluateSunRotation(sourceHour);
        currentMoonRotation = SourceEnvironmentData.EvaluateMoonRotation(sourceHour);
        MavuikaOriginalCharacterLightingUpload.ApplySteadyMainLight(mainLight, mainLight.transform,
            currentLight, sourceHour, currentSunRotation, currentMoonRotation,
            mainLight.shadows != LightShadows.None);
        currentOriginalCharacterAmbient = MavuikaOriginalCharacterLightingUpload.ApplyOriginalCharacterAmbient(
            currentLight, sourceHour, currentSunRotation, currentMoonRotation);

        if (ambientAppliedHour != sourceHour)
        {
            // Feed the source Trilight mode/colors to the host renderer's ambient
            // calculation. Native 152e12fc0 uses these same three setters with
            // the raw source colors, without an extra gamma/intensity conversion.
            // No handwritten SH coefficients or color multipliers.
            // This host ambient probe serves the stage and host-shaded objects.
            // The original character shaders separately use the recovered native
            // rotated-Trilight SH.w uploaded above, including ambientRotate=.2.
            // Original world probe grids are absent; global multiplier is source1.
            RenderSettings.ambientMode = (AmbientMode)currentLight.ambientMode;
            RenderSettings.ambientSkyColor = currentLight.ambientSkyColor;
            RenderSettings.ambientEquatorColor = currentLight.ambientEquatorColor;
            RenderSettings.ambientGroundColor = currentLight.ambientGroundColor;
            RenderSettings.sun = mainLight;
            ambientAppliedHour = sourceHour;
        }
        MavuikaOriginalCharacterLightingUpload.ApplyCharacterParameters(currentCharacter);
        MavuikaOriginalCharacterLightingUpload.ApplyLightGlobals(mainLight, mainLight.transform,
            (AmbientMode)currentLight.ambientMode, currentLight.ambientSkyColor);
        // Outline width and _ES_AvatarRimWidthScale have their own recovered
        // driver, MavuikaOriginalOutlineGlobals. Do not overwrite them here.
    }
}
