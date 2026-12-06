// Source-derived CPU upload subset, not a world/weather transition scheduler.
// Evidence: LightingRefinement/CharacterUpload/character-upload-contract.json.
// Original callbacks: 152e41070, 152e1ee00, 152e412d0, 152e3c0c0.
using System;
using UnityEngine;
using UnityEngine.Rendering;

public static class MavuikaOriginalCharacterLightingUpload
{
    // EnviroSky.Components.AvatarLight, ordinary Build/Rendering/Environment/EnviroSystem.
    // CAB-ce87007f69536a95266025d888fdb5c2, Transform -8984801081138736989.
    // Parent is identity. Its original Light.useProxyShadowMask is false.
    public static readonly Quaternion SourceAvatarLocalRotation =
        new Quaternion(-0.18305887f, 0.75663424f, -0.23856643f, -0.580586f);

    public static void ApplyCharacterParameters(SourceEnvironmentData.CharacterValues source)
    {
        Vector("_ES_SceneFrontRimColor", source.sceneFrontRimColor);
        Vector("_ES_AvatarFrontRimColor", source.characterFrontRimColor);
        Shader.SetGlobalFloat("_ES_AvatarFrontRimIntensity", source.characterFrontRimIntensity);
        Vector("_ES_AvatarBackRimColor", source.characterBackRimColor);
        Shader.SetGlobalFloat("_ES_AvatarBackRimIntensity", source.characterBackRimIntensity);
        Shader.SetGlobalFloat("_ES_AvatarRimWidth", source.characterRimWidth);
        // This is an original literal upload (152e41121), not a fallback default.
        Shader.SetGlobalFloat("_ES_CharacterAmbientLightOn", 1f);
        // Original PC function 14097b3d0 returns false; the actual branch uses
        // these PS4-named fields on this source Windows build.
        Shader.SetGlobalFloat("_ES_CharacterMainLightBrightness", source.characterMainLightBrightnessPS4);
        Shader.SetGlobalFloat("_ES_CharacterAmbientBrightness", source.characterAmbientBrightnessPS4);
        Shader.SetGlobalFloat("_ES_CharacterMainLightRatio", source.characterMainLightRatioPS4);
        Shader.SetGlobalFloat("_ES_CharacterEnvLightIntensity", source.characterEnvLightIntensity);
        Shader.SetGlobalFloat("_ES_CharacterCloudShadowIntensity", source.characterCloudShadowIntensity);
        Shader.SetGlobalFloat("_ES_CharacterAmbientLightRatio", source.characterAmbientLightRatio);
        Shader.SetGlobalFloat("_ES_CharacterColorTone", source.characterColorTone);
        Shader.SetGlobalFloat("_ES_CharacterPointLightWholeIntensity", source.characterPointLightWholeIntensity);
        Shader.SetGlobalFloat("_ES_CharacterLocalLightLuminanceLimit", source.characterLocalLightLuminanceLimit);
    }

    public static SourceEnvironmentData.LightValues EvaluateClearSkyLightColors(float sourceHour)
    {
        var light = SourceEnvironmentData.EvaluateLight(sourceHour);
        var weather = SourceEnvironmentData.EvaluateWeather(sourceHour);
        // Original EnviroWeatherSettings.EvaluateProfile 148b2b35b..480.
        // Weather alpha is the blend weight, not a direct brightness multiplier.
        light.mainLightColor = Color.Lerp(light.mainLightColor, weather.mainLightColor, weather.mainLightColor.a);
        light.ambientSkyColor = Color.Lerp(light.ambientSkyColor, weather.ambientSkyColor, weather.ambientSkyColor.a);
        light.ambientEquatorColor = Color.Lerp(light.ambientEquatorColor, weather.ambientEquatorColor, weather.ambientEquatorColor.a);
        light.ambientGroundColor = Color.Lerp(light.ambientGroundColor, weather.ambientGroundColor, weather.ambientGroundColor.a);
        return light;
    }

    // Ordinary directional main-light path, after a source profile transition has
    // completed. Original EnviroSky transition multiplier is then exactly 1.
    // Huge point lights, fixed-light mode and cutscene overrides are separate paths.
    public static void ApplySteadyMainLight(Light mainLight, Transform directionalLight,
        SourceEnvironmentData.LightValues source, float sourceHour,
        Quaternion sourceSunWorldRotation, Quaternion sourceMoonWorldRotation, bool shadowsEnabled)
    {
        if (mainLight == null || directionalLight == null)
            throw new ArgumentNullException("The original main/directional light input is required.");
        if (source.useFixMainLight)
            throw new InvalidOperationException("Fixed-light profiles use a different original driver branch.");
        if (float.IsNaN(sourceHour) || sourceHour < 0f || sourceHour > 24f)
            throw new ArgumentOutOfRangeException(nameof(sourceHour));
        float unfadedIntensity = source.mainLightIntensity;
        if (!shadowsEnabled) unfadedIntensity *= source.lightStrengthRatioNoShadow;
        // Original activation tests the intensity BEFORE the dawn/dusk fade.
        mainLight.gameObject.SetActive(unfadedIntensity > 0f);
        if (unfadedIntensity <= 0f) return;
        float day = sourceHour < 12f ? sourceHour / 12f : (sourceHour - 12f) / -12f + 1f;
        bool useSun = day > 0.45f;
        float phase = useSun ? (day - 0.45f) / 0.55f : (0.45f - day) / 0.45f;
        float fade = Mathf.Clamp01(phase * source.dayNightLerpSpeed);
        float intensityRatio = (fade + fade) - fade * fade;
        mainLight.color = source.mainLightColor;
        // Native 152e09678 reads its 0.01 lower clamp from VA1421ab158.
        mainLight.intensity = Mathf.Max(unfadedIntensity * intensityRatio, 0.01f);
        Vector3 forward = (useSun ? sourceSunWorldRotation : sourceMoonWorldRotation) * Vector3.forward;
        Vector3 euler = Quaternion.LookRotation(forward, Vector3.up).eulerAngles;
        euler.x = RemapOriginalMainLightPitch(euler.x, source.lightClampThreshold, source.baseSunDawnThreshold);
        directionalLight.rotation = Quaternion.Euler(euler);
    }

    public static float RemapOriginalMainLightPitch(float lookRotationEulerX, float lightClampThreshold,
        float baseSunDawnThreshold)
    {
        // Exact branch arithmetic from 152e09845..152e09979. The wrap preserves
        // 360 itself, matching the source's strict >360 test (not Mathf.Repeat).
        float boundary = (0.5f - 0.45f) * 0.5f + baseSunDawnThreshold;
        float width = boundary - 0.5f;
        float angle = lookRotationEulerX + 90f;
        for (int i = 0; i < 1000 && (angle < 0f || angle > 360f); i++)
            angle += angle > 360f ? -360f : 360f;
        float phase = angle / 360f;
        float mapped;
        if (phase < 0.5f)
        {
            float edge = 1f - boundary;
            float amount = Mathf.Clamp01((phase - edge) / width);
            float first = edge + lightClampThreshold;
            mapped = first + (0.5f - first) * amount;
        }
        else
        {
            float amount = Mathf.Clamp01((boundary - phase) / width);
            mapped = 0.5f + (boundary - lightClampThreshold - 0.5f) * amount;
        }
        return mapped * 360f - 90f;
    }

    // The original Character AmbientRT fallback consumes packed SH coeff0-coeff6.
    // Compute that native input directly; Unity 6's Trilight SH remains available
    // for the host stage but is not substituted for this character input.
    public static Vector3 ApplyOriginalCharacterAmbient(SourceEnvironmentData.LightValues source,
        float sourceHour, Quaternion sourceSunWorldRotation, Quaternion sourceMoonWorldRotation)
    {
        float day = sourceHour < 12f ? sourceHour / 12f : (sourceHour - 12f) / -12f + 1f;
        bool useSun = day > 0.45f;
        float phase = useSun ? (day - 0.45f) / 0.55f : (0.45f - day) / 0.45f;
        float fade = Mathf.Clamp01(Mathf.Clamp01(phase) * source.dayNightLerpSpeed);
        Vector3 forward = (useSun ? sourceSunWorldRotation : sourceMoonWorldRotation) * Vector3.forward;
        // Native PEONCHJDDJP 152df871f..87fd uses the pre-quadratic fade stored
        // at this+3f8, and the ORIGINAL sun/moon forward before pitch clamping.
        Vector3 axis = Vector3.Slerp(Vector3.up, -forward, fade * source.ambientRotate).normalized;
        Vector3 sky = Linear(source.ambientSkyColor);
        Vector3 equator = Linear(source.ambientEquatorColor);
        Vector3 ground = Linear(source.ambientGroundColor);
        if (source.ambientMode == (int)AmbientMode.Flat) equator = ground = sky;
        else if (source.ambientMode != (int)AmbientMode.Trilight)
            throw new InvalidOperationException("This source ambient adapter requires Trilight or Flat mode.");
        Vector3 value = ComputeNativeAmbientSHW(sky, equator, ground, axis);
        Shader.SetGlobalVector("_SourceCharacterAmbientSHW", new Vector4(value.x, value.y, value.z, 0f));
        return value;
    }

    public static Vector3 ComputeNativeAmbientSHW(Vector3 skyLinear, Vector3 equatorLinear,
        Vector3 groundLinear, Vector3 axis)
    {
        // Original RenderSettings native 1418ce6c0: clear, ambient(equator),
        // directional(axis, sky-equator), directional(-axis, ground-equator).
        // The original native 140946800 initializer computes the second factors
        // as 1/(2*sqrt(float32(pi))) and sqrt(5)/(16*sqrt(float32(pi))).
        // These literals preserve those exact float32 results, not tuned values.
        float coefficient0 = 0.282094806f * 0.282094777f;
        float coefficient6 = (axis.z * axis.z - 0.333333343f) * 0.946174681f * 0.0788478926f;
        Vector3 skyDelta = (skyLinear - equatorLinear) * 2.95679307f;
        Vector3 groundDelta = (groundLinear - equatorLinear) * 2.95679307f;
        // Keep the two native accumulation steps; merging deltas changes float rounding.
        Vector3 c0 = equatorLinear + skyDelta * coefficient0;
        Vector3 c6 = skyDelta * coefficient6;
        c0 += groundDelta * coefficient0;
        c6 += groundDelta * coefficient6;
        return c0 - c6;
    }

    static Vector3 Linear(Color source) => new Vector3(Mathf.GammaToLinearSpace(source.r),
        Mathf.GammaToLinearSpace(source.g), Mathf.GammaToLinearSpace(source.b));

    // The caller owns source hour, sun/moon direction, intensity transitions,
    // scene activation and native probe/shadow bridges. This never invents them.
    public static void ApplyLightGlobals(Light sourceMainLight, Transform sourceDirectionalLight,
        AmbientMode sourceAmbientMode, Color sourceAmbientSkyColor)
    {
        if (sourceMainLight == null || sourceDirectionalLight == null)
            throw new ArgumentNullException("The original main/directional light input is required.");
        Color color = sourceMainLight.color;
        Vector("_ES_MainLightColor", color);
        Vector("_ES_CharacterMainLightColor", color);
        Vector("_ES_CharacterAmbientLightColor",
            sourceAmbientMode == AmbientMode.Trilight || sourceAmbientMode == AmbientMode.Flat
                ? sourceAmbientSkyColor : new Color(0f, 0f, 0f, 1f));
        // Native 159ccdce0 -> 140b685f0 is Mathf.GammaToLinearSpace.
        Vector("_ES_LightColor", new Color(Mathf.GammaToLinearSpace(color.r),
            Mathf.GammaToLinearSpace(color.g), Mathf.GammaToLinearSpace(color.b), color.a));
        Shader.SetGlobalFloat("_ES_LightIntensity", sourceMainLight.intensity);
        Vector3 direction = -sourceDirectionalLight.forward.normalized;
        Shader.SetGlobalVector("_ES_LightDirection", new Vector4(direction.x, direction.y, direction.z, 0f));
        Shader.SetGlobalVector("mhy_AvatarLightDir", ComputeOriginalAvatarDirection(
            sourceDirectionalLight.rotation, sourceMainLight.isActiveAndEnabled));
    }

    public static Vector4 ComputeOriginalAvatarDirection(Quaternion directionalWorldRotation, bool mainLightActive)
    {
        // Native UpdateCharacterLightDir keeps original local X/Z and takes
        // DirLightTransform WORLD yaw. The source parent is identity and its
        // proxy-shadow-mask flag is 0, so camera position is not an input here.
        Vector3 euler = SourceAvatarLocalRotation.eulerAngles;
        euler.y = directionalWorldRotation.eulerAngles.y;
        Vector3 direction = -(Quaternion.Euler(euler) * Vector3.forward);
        return new Vector4(direction.x, direction.y, direction.z, mainLightActive ? 1f : 0f);
    }

    static void Vector(string name, Color source)
    {
        // Native SetGlobalColor and SetGlobalVector resolve to the SAME setter
        // 14143d220. Preserve raw float4; do not request another color conversion.
        Shader.SetGlobalVector(name, new Vector4(source.r, source.g, source.b, source.a));
    }
}
