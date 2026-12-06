// Source BODY + original Deferred0321. Candidate environment limits: Research/PartyActors/WeaponShaders/port-manifest.json.
Shader "PSIV/SourcePartyWeapon_46_71" {
Properties {
    [HideInInspector] _HostCameraFade ("Host camera coverage",Range(0,1))=1
    [HideInInspector] _HostCameraDither ("Host pixel discard",Float)=1
        _DummyMainSettings ("_DummyMainSettings", Float) = 0
        _ElementViewEleID ("_ElementViewEleID", Float) = 0
        _UsePVMask1 ("_UsePVMask1", Float) = 0
        [NoScaleOffset] _PVMask1 ("_PVMask1", 2D) = "black" {}
        _UsePVMask2 ("_UsePVMask2", Float) = 0
        [NoScaleOffset] _PVMask2 ("_PVMask2", 2D) = "black" {}
        _FlareType ("_FlareType", Float) = 0
        _CharacterMainTex ("_CharacterMainTex", Float) = 0
        _MainTex ("_MainTex", 2D) = "white" {}
        _MainTexAlphaUse ("_MainTexAlphaUse", Float) = 0
        _Color ("_Color", Color) = (1,1,1,1)
        _DesaturateScale ("_DesaturateScale", Range(0,1)) = 0
        _DummyFixedForNormal ("_DummyFixedForNormal", Float) = 0
        _UseMaterialMasksTex ("_UseMaterialMasksTex", Float) = 0
        _MaterialMasksTex ("_MaterialMasksTex", 2D) = "black" {}
        _UseToonLightMap ("_UseToonLightMap", Float) = 0
        _UseLightMapColorAO ("_UseLightMapColorAO", Float) = 1
        [NoScaleOffset] _LightMapTex ("_LightMapTex", 2D) = "gray" {}
        _UseBumpMap ("_UseBumpMap", Float) = 0
        [NoScaleOffset] _BumpMap ("_BumpMap", 2D) = "black" {}
        _BumpScale ("_BumpScale", Range(0.0000999999975,1)) = 1
        _UseMobileBumpCompressSmooth ("_UseMobileBumpCompressSmooth", Float) = 0
        _CharacterShadow ("_CharacterShadow", Float) = 0
        _FirstShadowMultColor ("_FirstShadowMultColor", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor ("_CoolShadowMultColor", Color) = (0.899999976,0.699999988,0.75,1)
        _UseVertexColorAO ("_UseVertexColorAO", Float) = 1
        _UseCoolShadowColorOrTex ("_UseCoolShadowColorOrTex", Float) = 0
        _LightArea ("_LightArea", Range(0,1)) = 0.5
        _UseShadowTransition ("_UseShadowTransition", Float) = 0
        _ShadowTransitionRange ("_ShadowTransitionRange", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness ("_ShadowTransitionSoftness", Range(0,2)) = 0.5
        _UseSpecular ("_UseSpecular", Float) = 0
        _Shininess ("_Shininess", Range(0.100000001,100)) = 10
        _SpecMulti ("_SpecMulti", Range(0,1)) = 0.100000001
        _SpecualrInShaow ("_SpecualrInShaow", Range(0,1)) = 0
        [HDR] _SpecularColor ("_SpecularColor", Color) = (1,1,1,1)
        _SpecOpacity ("_SpecOpacity", Range(0,1)) = 0
        _UseCharacterWeaponEffects ("_UseCharacterWeaponEffects", Float) = 0
        _WeaponDissolveTex ("_WeaponDissolveTex", 2D) = "white" {}
        _WeaponDissolveValue ("_WeaponDissolveValue", Range(0,1)) = 0
        _DissolveDirection_Toggle ("_DissolveDirection_Toggle", Float) = 0
        _WeaponPatternTex ("_WeaponPatternTex", 2D) = "white" {}
        [HDR] _WeaponPatternColor ("_WeaponPatternColor", Color) = (1.68200004,1.56872904,0.655485272,0)
        _Pattern_Speed ("_Pattern_Speed", Float) = -0.0329999998
        _WeaponEffectsBloomOnMobile ("_WeaponEffectsBloomOnMobile", Float) = 0
        _UseSkillEmisssion ("_UseSkillEmisssion", Float) = 1
        _SkillEmisssionPower ("_SkillEmisssionPower", Float) = 0.600000024
        [HDR] _SkillEmisssionColor ("_SkillEmisssionColor", Color) = (0,0,0,0)
        _SkillEmissionScaler ("_SkillEmissionScaler", Float) = 3.20000005
        _EmissionMaskID2 ("_EmissionMaskID2", Float) = 0
        _UseCharacterWeaponEmission ("_UseCharacterWeaponEmission", Float) = 0
        _UseMainTexAlphaEmission ("_UseMainTexAlphaEmission", Float) = 0
        _EmissionADDMaskR ("_EmissionADDMaskR", 2D) = "black" {}
        _EmissionADDWarpR ("_EmissionADDWarpR", 2D) = "white" {}
        _EmissionADDWarpSoft ("_EmissionADDWarpSoft", Float) = 1
        [HDR] _Emission_ADD_Color ("_Emission_ADD_Color", Color) = (1,1,1,0)
        _Emission_ADD_Scale ("_Emission_ADD_Scale", Float) = 1
        _Emission_ADD_USpeed ("_Emission_ADD_USpeed", Float) = 0
        _Emission_ADD_VSpeed ("_Emission_ADD_VSpeed", Float) = 0
        _UseCharacterWeaponNoise ("_UseCharacterWeaponNoise", Float) = 0
        _Emission_ADD_Noise ("_Emission_ADD_Noise", 2D) = "white" {}
        _EmissionNoiseScale ("_EmissionNoiseScale", Range(0,1)) = 0
        _Emission_Noise_Uspeed ("_Emission_Noise_Uspeed", Float) = 0
        _Emission_Noise_Vspeed ("_Emission_Noise_Vspeed", Float) = 0
        _UseWeaponBPDissolve ("_UseWeaponBPDissolve", Float) = 0
        _WeaponBPDissolveValue ("_WeaponBPDissolveValue", Range(0,1)) = 0
        _WeaponBPDissolveTriGridScale ("_WeaponBPDissolveTriGridScale", Range(1,40)) = 6
        _WeaponBPDissolveDensity ("_WeaponBPDissolveDensity", Range(0.100000001,10)) = 1
        _WeaponBPDissolveFillSpeed ("_WeaponBPDissolveFillSpeed", Range(0,2)) = 0
        _WeaponBPDissolveFillFrequency ("_WeaponBPDissolveFillFrequency", Range(0.00999999978,10)) = 1
        _WeaponBPDissolveTriGridUVScale ("_WeaponBPDissolveTriGridUVScale", Vector) = (1,1,0,0)
        _WeaponBPDissolveTriGridUVSpeed ("_WeaponBPDissolveTriGridUVSpeed", Vector) = (0,0,0,0)
        _WeaponBPDissolveEdgeWidth ("_WeaponBPDissolveEdgeWidth", Range(0,0.300000012)) = 0.0500000007
        [HDR] _WeaponBPDissolveEdgeColor ("_WeaponBPDissolveEdgeColor", Color) = (0.200000003,0.800000012,1,1)
        _UseCharacterNbrBase ("_UseCharacterNbrBase", Float) = 0
        [HDR] _NbrBaseColor ("_NbrBaseColor", Color) = (0,0,0,1)
        _NbrRoughness ("_NbrRoughness", Range(0,1)) = 0.5
        _NbrScale ("_NbrScale", Range(0,1)) = 0.5
        _NbrRefTex ("_NbrRefTex", 2D) = "black" {}
        _NbrRefScale ("_NbrRefScale", Range(0,1)) = 0
        _NbrRefTiling ("_NbrRefTiling", Range(0,5)) = 1
        _NbrRefBlur ("_NbrRefBlur", Range(0,1)) = 0.5
        _NbrBaseAOByLightmapG ("_NbrBaseAOByLightmapG", Float) = 0
        _MetalMaterial ("_MetalMaterial", Float) = 0
        _MTMap ("_MTMap", 2D) = "white" {}
        _MTMapBrightness ("_MTMapBrightness", Float) = 1
        _MTMapTileScale ("_MTMapTileScale", Float) = 1
        [HDR] _MTMapLightColor ("_MTMapLightColor", Color) = (1,1,1,1)
        [HDR] _MTMapDarkColor ("_MTMapDarkColor", Color) = (0,0,0,0)
        _MTShadowMultiColor ("_MTShadowMultiColor", Color) = (0.800000012,0.800000012,0.800000012,0.800000012)
        _MTShininess ("_MTShininess", Float) = 11
        _MTSpecularScale ("_MTSpecularScale", Float) = 60
        _MTSpecularAttenInShadow ("_MTSpecularAttenInShadow", Range(0,1)) = 0.200000003
        [HDR] _MTSpecularColor ("_MTSpecularColor", Color) = (1,1,1,1)
        _MTUseSpecularRamp ("_MTUseSpecularRamp", Float) = 0
        _MTSpecularRamp ("_MTSpecularRamp", 2D) = "grey" {}
        _MTSharpLayerOffset ("_MTSharpLayerOffset", Range(0.00100000005,1)) = 1
        [HDR] _MTSharpLayerColor ("_MTSharpLayerColor", Color) = (1,1,1,1)
        _MTSpecularOffset ("_MTSpecularOffset", Range(0,1)) = 0
        _MTSpecularShadowScale ("_MTSpecularShadowScale", Range(0,1)) = 0
        _UseCharacterMatcap ("_UseCharacterMatcap", Float) = 0
        _MatcapTex ("_MatcapTex", 2D) = "white" {}
        _MatcapChannelMode ("_MatcapChannelMode", Float) = 0
        _MatcapTexChannel ("_MatcapTexChannel", Float) = 0
        [HDR] _MatcapColor ("_MatcapColor", Color) = (1,1,1,1)
        _MatcapScale ("_MatcapScale", Range(0.100000001,2)) = 1
        _MatcapIntensity ("_MatcapIntensity", Range(0,5)) = 1
        _MatcapUseRamp ("_MatcapUseRamp", Float) = 0
        _MatcapRamp ("_MatcapRamp", 2D) = "grey" {}
        _MatcapBlendMode ("_MatcapBlendMode", Float) = 0
        _MatcapBlendWeight ("_MatcapBlendWeight", Range(0,1)) = 0.5
        _MatcapRotation ("_MatcapRotation", Range(0,360)) = 0
        _MatcapUseFresnelMask ("_MatcapUseFresnelMask", Float) = 0
        _MatcapFresnelPower ("_MatcapFresnelPower", Range(0.100000001,10)) = 5
        _MatcapFresnelIntensity ("_MatcapFresnelIntensity", Range(0,5)) = 1
        _MatcapUseLightMapMask ("_MatcapUseLightMapMask", Float) = 0
        _MatcapLightMapMaskChannel ("_MatcapLightMapMaskChannel", Float) = 0
        _MatcapAOByLightmapG ("_MatcapAOByLightmapG", Float) = 0
        _MatcapAsEmission ("_MatcapAsEmission", Float) = 0
        _MatcapEmissionWeight ("_MatcapEmissionWeight", Range(0,1)) = 0.5
        _CharacterEmission ("_CharacterEmission", Float) = 0
        _EmissionScaler ("_EmissionScaler", Range(0,100)) = 1
        [HideInInspector] _EmissionScaler_State ("_EmissionScaler_State", Vector) = (0,0,0,0)
        [HideInInspector] _EmissionScaler_Value1 ("_EmissionScaler_Value1", Vector) = (0,0,0,0)
        [HideInInspector] _EmissionScaler_Value2 ("_EmissionScaler_Value2", Vector) = (0,0,0,0)
        [HideInInspector] _EmissionScaler_LerpParam ("_EmissionScaler_LerpParam", Vector) = (0,0,0,0)
        _EmissionColor_MHY ("_EmissionColor_MHY", Color) = (1,1,1,1)
        [HDR] _EmissionColor_MHY1 ("_EmissionColor_MHY1", Color) = (1,1,1,1)
        _EmissionScaler1 ("_EmissionScaler1", Range(0,100)) = 1
        _KeepWeaponEffectsOverEmission ("_KeepWeaponEffectsOverEmission", Float) = 0
        _DummyOutline ("_DummyOutline", Float) = 0
        _OutlineWidth ("_OutlineWidth", Range(0,100)) = 0.0399999991
        [HDR] _OutlineColor ("_OutlineColor", Color) = (0,0,0,1)
        _OutLineZOffset ("_OutLineZOffset", Range(0,0.100000001)) = 0
        _OutLineIntensity ("_OutLineIntensity", Range(0,1)) = 0
        _MaxOutlineZOffset ("_MaxOutlineZOffset", Range(0,100)) = 1
        _OutlineOffsetBlockBChannel ("_OutlineOffsetBlockBChannel", Float) = 0
        _OutlineWidthAdjustZs ("_OutlineWidthAdjustZs", Vector) = (0.00999999978,2,6,0)
        _OutlineWidthAdjustScales ("_OutlineWidthAdjustScales", Vector) = (0.104999997,0.245000005,0.600000024,0)
        _DummyMaterial2 ("_DummyMaterial2", Float) = 0
        _UseMaterial2 ("_UseMaterial2", Float) = 0
        _Color2 ("_Color2", Color) = (1,1,1,1)
        _EmissionScaler2 ("_EmissionScaler2", Range(0,100)) = 1
        [HDR] _EmissionColor_MHY2 ("_EmissionColor_MHY2", Color) = (1,1,1,1)
        _FirstShadowMultColor2 ("_FirstShadowMultColor2", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor2 ("_CoolShadowMultColor2", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess2 ("_Shininess2", Range(0.100000001,100)) = 10
        _SpecMulti2 ("_SpecMulti2", Range(0,1)) = 0.100000001
        _SpecOpacity2 ("_SpecOpacity2", Range(0,1)) = 0
        [HDR] _SpecularColor2 ("_SpecularColor2", Color) = (1,1,1,1)
        [HDR] _CharacterCubeColor2 ("_CharacterCubeColor2", Color) = (0,0,0,0)
        _OutLineIntensity2 ("_OutLineIntensity2", Range(0,1)) = 0
        _OutlineColor2 ("_OutlineColor2", Color) = (0,0,0,1)
        _ShadowTransitionRange2 ("_ShadowTransitionRange2", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness2 ("_ShadowTransitionSoftness2", Range(0,2)) = 0.5
        _useShadowSoft2 ("_useShadowSoft2", Range(0,1)) = 0
        _shadowSoftRange2 ("_shadowSoftRange2", Range(0,2)) = 0
        _DummyMaterial3 ("_DummyMaterial3", Float) = 0
        _UseMaterial3 ("_UseMaterial3", Float) = 0
        _Color3 ("_Color3", Color) = (1,1,1,1)
        _EmissionScaler3 ("_EmissionScaler3", Range(0,100)) = 1
        [HDR] _EmissionColor_MHY3 ("_EmissionColor_MHY3", Color) = (1,1,1,1)
        _FirstShadowMultColor3 ("_FirstShadowMultColor3", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor3 ("_CoolShadowMultColor3", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess3 ("_Shininess3", Range(0.100000001,100)) = 10
        _SpecMulti3 ("_SpecMulti3", Range(0,1)) = 0.100000001
        _SpecOpacity3 ("_SpecOpacity3", Range(0,1)) = 0
        [HDR] _SpecularColor3 ("_SpecularColor3", Color) = (1,1,1,1)
        [HDR] _CharacterCubeColor3 ("_CharacterCubeColor3", Color) = (0,0,0,0)
        _OutLineIntensity3 ("_OutLineIntensity3", Range(0,1)) = 0
        _OutlineColor3 ("_OutlineColor3", Color) = (0,0,0,1)
        _ShadowTransitionRange3 ("_ShadowTransitionRange3", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness3 ("_ShadowTransitionSoftness3", Range(0,2)) = 0.5
        _useShadowSoft3 ("_useShadowSoft3", Range(0,1)) = 0
        _shadowSoftRange3 ("_shadowSoftRange3", Range(0,2)) = 0
        _DummyMaterial4 ("_DummyMaterial4", Float) = 0
        _UseMaterial4 ("_UseMaterial4", Float) = 0
        _Color4 ("_Color4", Color) = (1,1,1,1)
        _EmissionScaler4 ("_EmissionScaler4", Range(0,100)) = 1
        [HDR] _EmissionColor_MHY4 ("_EmissionColor_MHY4", Color) = (1,1,1,1)
        _FirstShadowMultColor4 ("_FirstShadowMultColor4", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor4 ("_CoolShadowMultColor4", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess4 ("_Shininess4", Range(0.100000001,100)) = 10
        _SpecMulti4 ("_SpecMulti4", Range(0,1)) = 0.100000001
        _SpecOpacity4 ("_SpecOpacity4", Range(0,1)) = 0
        [HDR] _SpecularColor4 ("_SpecularColor4", Color) = (1,1,1,1)
        [HDR] _CharacterCubeColor4 ("_CharacterCubeColor4", Color) = (0,0,0,0)
        _OutLineIntensity4 ("_OutLineIntensity4", Range(0,1)) = 0
        _OutlineColor4 ("_OutlineColor4", Color) = (0,0,0,1)
        _ShadowTransitionRange4 ("_ShadowTransitionRange4", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness4 ("_ShadowTransitionSoftness4", Range(0,2)) = 0.5
        _useShadowSoft4 ("_useShadowSoft4", Range(0,1)) = 0
        _shadowSoftRange4 ("_shadowSoftRange4", Range(0,2)) = 0
        _DummyMaterial5 ("_DummyMaterial5", Float) = 0
        _UseMaterial5 ("_UseMaterial5", Float) = 0
        _Color5 ("_Color5", Color) = (1,1,1,1)
        _EmissionScaler5 ("_EmissionScaler5", Range(0,100)) = 1
        [HDR] _EmissionColor_MHY5 ("_EmissionColor_MHY5", Color) = (1,1,1,1)
        _FirstShadowMultColor5 ("_FirstShadowMultColor5", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor5 ("_CoolShadowMultColor5", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess5 ("_Shininess5", Range(0.100000001,100)) = 10
        _SpecMulti5 ("_SpecMulti5", Range(0,1)) = 0.100000001
        _SpecOpacity5 ("_SpecOpacity5", Range(0,1)) = 0
        [HDR] _SpecularColor5 ("_SpecularColor5", Color) = (1,1,1,1)
        [HDR] _CharacterCubeColor5 ("_CharacterCubeColor5", Color) = (0,0,0,0)
        _OutLineIntensity5 ("_OutLineIntensity5", Range(0,1)) = 0
        _OutlineColor5 ("_OutlineColor5", Color) = (0,0,0,1)
        _ShadowTransitionRange5 ("_ShadowTransitionRange5", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness5 ("_ShadowTransitionSoftness5", Range(0,2)) = 0.5
        _useShadowSoft5 ("_useShadowSoft5", Range(0,1)) = 0
        _shadowSoftRange5 ("_shadowSoftRange5", Range(0,2)) = 0
        _DrawBackFace ("_DrawBackFace", Float) = 0
        _UseBackFaceUV2 ("_UseBackFaceUV2", Float) = 1
        _BackFaceAlphaClipWithUV1 ("_BackFaceAlphaClipWithUV1", Float) = 0
        _DummyHitColor ("_DummyHitColor", Float) = 0
        _HitColor ("_HitColor", Color) = (0,0,0,0)
        _ElementRimColor ("_ElementRimColor", Color) = (0,0,0,0)
        _HitColorScaler ("_HitColorScaler", Float) = 6
        _HitColorFresnelPower ("_HitColorFresnelPower", Float) = 1.5
        _EmissionStrengthLerp ("_EmissionStrengthLerp", Range(0,1)) = 0
        _ToonPerspectiveEnable ("_ToonPerspectiveEnable", Float) = 0
        _ToonPerspectiveScale ("_ToonPerspectiveScale", Range(0,5)) = 0
        _ToonPerspectiveRadius ("_ToonPerspectiveRadius", Range(0.00100000005,5)) = 0.100000001
        _ToonPerspectiveSmooth ("_ToonPerspectiveSmooth", Range(0.00100000005,5)) = 0.0500000007
        _ToonPerspectiveUseCamDistScale ("_ToonPerspectiveUseCamDistScale", Float) = 1
        _ToonPerspectiveCamBeginDistance ("_ToonPerspectiveCamBeginDistance", Float) = 1
        _ToonPerspectiveCamEndDistance ("_ToonPerspectiveCamEndDistance", Float) = 2
        _ToonPerspectiveBeginScale ("_ToonPerspectiveBeginScale", Range(0,5)) = 0.100000001
        _ToonPerspectiveEndScale ("_ToonPerspectiveEndScale", Range(0,5)) = 1
        [HideInInspector] _ToonPerspectiveRootPosIndex ("_ToonPerspectiveRootPosIndex", Float) = 0
        _DummyUseDither ("_DummyUseDither", Float) = 0
        _UsingDitherAlpha ("_UsingDitherAlpha", Float) = 0
        _DitherAlpha ("_DitherAlpha", Range(0,1)) = 1
        _UseCrystal ("_UseCrystal", Float) = 0
        _NormalScale ("_NormalScale", Range(0,4)) = 1
        _UseInput ("_UseInput", Float) = 0
        _CrystalRotateWithObjectY ("_CrystalRotateWithObjectY", Float) = 0
        _Alpha ("_Alpha", Range(0,1)) = 0
        _ColorBlendHDRProtect ("_ColorBlendHDRProtect", Float) = 0
        _FixCrystalHighlightOnMobile ("_FixCrystalHighlightOnMobile", Float) = 0
        _EnableParallax ("_EnableParallax", Float) = 0
        _ParallaxBlendAmount ("_ParallaxBlendAmount", Range(0,1)) = 0
        _ParallaxTex ("_ParallaxTex", 2D) = "white" {}
        [HideInInspector] _ParallaxTex_SamplerType ("_ParallaxTex_SamplerType", Float) = 0
        _ParallaxTexColorChannelSwitch ("_ParallaxTexColorChannelSwitch", Float) = 0
        _ParallaxHeight ("_ParallaxHeight", Range(0,1)) = 0.100000001
        [HideInInspector] _ParallaxDispersion ("_ParallaxDispersion", Range(0,0.00999999978)) = 0
        _ParallaxViewMask ("_ParallaxViewMask", Float) = 0
        _ParallaxViewAngle ("_ParallaxViewAngle", Range(0,1)) = 0
        [HDR] _ParallaxTint ("_ParallaxTint", Color) = (1,1,1,1)
        _EnableFakeDiamondInternalLight ("_EnableFakeDiamondInternalLight", Float) = 0
        _RefractionIOR ("_RefractionIOR", Float) = 1.39999998
        [NoScaleOffset] _NormalTex ("_NormalTex", 2D) = "bump" {}
        [HideInInspector] _NormalTex_SamplerType ("_NormalTex_SamplerType", Float) = 0
        _TexScale ("_TexScale", Float) = 1
        _PowerExponent ("_PowerExponent", Float) = 1
        [HDR] _InternalLightColor ("_InternalLightColor", Color) = (1,1,1,1)
        _VirtualCubeSize ("_VirtualCubeSize", Range(0.100000001,100)) = 1
        _VirtualCubeOffset ("_VirtualCubeOffset", Vector) = (0,0,0,0)
        _VirtualCubeRotation ("_VirtualCubeRotation", Vector) = (0,0,0,0)
        _VirtualCubeScale ("_VirtualCubeScale", Vector) = (1,1,1,0)
        _EnablePBRLighting ("_EnablePBRLighting", Float) = 0
        _Metallic ("_Metallic", Range(0,1)) = 0
        _Roughness ("_Roughness", Range(0,1)) = 0.5
        _F0 ("_F0", Range(0,1)) = 0.0399999991
        [HDR] _SpecCol ("_SpecCol", Color) = (1,1,1,1)
        _EnableCubeMap ("_EnableCubeMap", Float) = 0
        [NoScaleOffset] _CubeMap ("_CubeMap", Cube) = "white" {}
        [HideInInspector] _CubeMap_SamplerType ("_CubeMap_SamplerType", Float) = 0
        _CubeChannelSwitch ("_CubeChannelSwitch", Float) = 0
        _CubeMapBrightness ("_CubeMapBrightness", Float) = 1
        _CubeMapUseLightDir ("_CubeMapUseLightDir", Float) = 0
        _UseHueTint ("_UseHueTint", Float) = 0
        _TargetHue ("_TargetHue", Range(0,1)) = 0
        _TargetSat ("_TargetSat", Range(0,1)) = 0
        _EnableFresnel ("_EnableFresnel", Float) = 0
        _FresnelPower ("_FresnelPower", Float) = 5
        _FresnelScale ("_FresnelScale", Float) = 1
        [HDR] _FresnelColor ("_FresnelColor", Color) = (1,1,1,1)
        _FresnelColorAdditive ("_FresnelColorAdditive", Float) = 0
        _FresnelInvert ("_FresnelInvert", Float) = 0
        [HideInInspector] _FresnelAlpha ("_FresnelAlpha", Float) = 0
        _UseInnerBall ("_UseInnerBall", Float) = 0
        _LightRadiusWS ("_LightRadiusWS", Float) = 0.25
        _OuterRadiusOS ("_OuterRadiusOS", Float) = 0.5
        _SphereCenterOS ("_SphereCenterOS", Vector) = (0,0,0,0)
        [HDR] _SphereColor ("_SphereColor", Color) = (1,0.800000012,0.300000012,1)
        _Intensity ("_Intensity", Float) = 2
        _Density ("_Density", Float) = 3
        _Opacity ("_Opacity", Range(0,1)) = 1
        _SphereBlendMode ("_SphereBlendMode", Float) = 0
        _VerColorTexMask ("_VerColorTexMask", Float) = 0
        _ParentScale ("_ParentScale", Float) = 1
        _UseAlphaTest ("_UseAlphaTest", Float) = 0
        _MainTexAlphaCutoff ("_MainTexAlphaCutoff", Range(0,1)) = 0.5
        _Dx11ShaderScore ("_Dx11ShaderScore", Float) = 0
        [HideInInspector] _Dx11ShaderVsScore ("_Dx11ShaderVsScore", Float) = 0
        [HideInInspector] _Dx11ShaderPsScore ("_Dx11ShaderPsScore", Float) = 0
        _MHYZBias ("_MHYZBias", Float) = 0
        _PolygonOffsetFactor ("_PolygonOffsetFactor", Float) = 0
        _PolygonOffsetUnit ("_PolygonOffsetUnit", Float) = 0
        _OutlinePolygonOffsetFactor ("_OutlinePolygonOffsetFactor", Float) = 0
        _OutlinePolygonOffsetUnit ("_OutlinePolygonOffsetUnit", Float) = 0
        _CullMode ("_CullMode", Float) = 2
        _OutlineMotionVectorsCull ("_OutlineMotionVectorsCull", Float) = 1
        [HideInInspector] _Scale ("_Scale", Float) = 0.00999999978
        [HideInInspector] _TextureBiasWhenDithering ("_TextureBiasWhenDithering", Float) = -1
        [HideInInspector] _CharacterAmbientSensorShadowOn ("_CharacterAmbientSensorShadowOn", Float) = 0
        [HideInInspector] _CharacterAmbientSensorForceShadowOn ("_CharacterAmbientSensorForceShadowOn", Float) = 0
        [HideInInspector] _CharacterAmbientSensorColorOn ("_CharacterAmbientSensorColorOn", Float) = 0
        [HideInInspector] _EnableCustomParams ("_EnableCustomParams", Float) = 0
        [HideInInspector] _EnableDistanceLerp ("_EnableDistanceLerp", Float) = 0
        [HideInInspector] _SingleColorOutputColor ("_SingleColorOutputColor", Color) = (1,1,1,1)
}
SubShader {
Tags {"DebugView"="On" "Distortion"="None" "EntityUseType"="Character" "IgnoreProjector"="true" "OutlineType"="Complex" "Queue"="Geometry" "Reflected"="Reflected" "RenderType"="Opaque" "tex2DOverride"="CharacterTex2D"}
Cull [_CullMode]
ZWrite On
ZTest LEqual
Blend One Zero, One Zero
BlendOp Add
ColorMask RGBA
Offset [_PolygonOffsetFactor], [_PolygonOffsetUnit]
Stencil {
Ref 0
ReadMask 255
WriteMask 255
Comp Always
Pass Keep
Fail Keep
ZFail Keep
}
CGINCLUDE
#include "UnityCG.cginc"
#include "Lighting.cginc"
#include "Assets/Shaders/SourceCameraDither.cginc"
float _HostCameraFade;
float _Alpha;
float4 _AmbientSensorUVs;
float _AutoExposureScale;
float _CharacterAmbientSensorForceShadowOn;
float _CharacterAmbientSensorShadowOn;
float4 _Color;
float3 _Color2;
float3 _Color3;
float3 _Color4;
float3 _Color5;
float _ColorBlendHDRProtect;
float3 _CoolShadowMultColor;
float3 _CoolShadowMultColor2;
float3 _CoolShadowMultColor3;
float3 _CoolShadowMultColor4;
float3 _CoolShadowMultColor5;
float _CrystalRotateWithObjectY;
float _CubeChannelSwitch;
float _CubeMapBrightness;
float _CubeMapUseLightDir;
float4x4 _DITHERMATRIX;
float _DesaturateScale;
float _DissolveDirection_Toggle;
float _DitherAlpha;
float _DummyFixedForNormal;
float3 _ES_AvatarBackRimColor;
float _ES_AvatarBackRimIntensity;
float3 _ES_AvatarFrontRimColor;
float _ES_AvatarFrontRimIntensity;
float _ES_AvatarRimWidth;
float _ES_AvatarRimWidthScale;
float _ES_CharacterAmbientBrightness;
float _ES_CharacterAmbientLightOn;
float _ES_CharacterColorTone;
float _ES_CharacterEnvLightIntensity;
float _ES_CharacterLocalLightLuminanceLimit;
float _ES_CharacterMainLightBrightness;
float3 _ES_CharacterMainLightColor;
float _ES_CharacterMainLightRatio;
float _ES_CharacterPointLightWholeIntensity;
float4 _ElementRimColor;
float _ElementViewEleDrawOn;
float _ElementViewEleID;
float3 _EmissionColor_MHY;
float3 _EmissionColor_MHY1;
float3 _EmissionColor_MHY2;
float3 _EmissionColor_MHY3;
float3 _EmissionColor_MHY4;
float3 _EmissionColor_MHY5;
float _EmissionMaskID2;
float _EmissionScaler;
float _EmissionScaler1;
float _EmissionScaler2;
float _EmissionScaler3;
float _EmissionScaler4;
float _EmissionScaler5;
float _EmissionStrengthLerp;
float _EnableCubeMap;
float _EnableFakeDiamondInternalLight;
float _EnableFresnel;
float _EnablePBRLighting;
float _EnableParallax;
float _F0;
float3 _FirstShadowMultColor;
float3 _FirstShadowMultColor2;
float3 _FirstShadowMultColor3;
float3 _FirstShadowMultColor4;
float3 _FirstShadowMultColor5;
float _FlareType;
float4 _FresnelColor;
float _FresnelColorAdditive;
float _FresnelInvert;
float _FresnelPower;
float _FresnelScale;
float4 _HitColor;
float _HitColorFresnelPower;
float _HitColorScaler;
float4 _InternalLightColor;
float _IsRenderingHalfResShell;
float _KeepWeaponEffectsOverEmission;
float _LightArea;
float _MHYZBias;
float _MTMapBrightness;
float3 _MTMapDarkColor;
float3 _MTMapLightColor;
float _MTMapTileScale;
float3 _MTShadowMultiColor;
float3 _MTSharpLayerColor;
float _MTSharpLayerOffset;
float _MTShininess;
float _MTSpecularAttenInShadow;
float3 _MTSpecularColor;
float _MTSpecularOffset;
float _MTSpecularScale;
float _MTSpecularShadowScale;
float _MTUseSpecularRamp;
float _MainTexAlphaUse;
float4 _MainTex_ST;
float _Metallic;
float _NbrBaseAOByLightmapG;
float4 _NbrBaseColor;
float _NbrRefBlur;
float _NbrRefScale;
float _NbrRefTiling;
float _NbrRoughness;
float _NbrScale;
float _NormalScale;
float _ParallaxBlendAmount;
float _ParallaxDispersion;
float _ParallaxHeight;
float _ParallaxTexColorChannelSwitch;
float4 _ParallaxTex_ST;
float4 _ParallaxTint;
float _ParallaxViewAngle;
float _ParallaxViewMask;
float _Pattern_Speed;
float _PowerExponent;
float _RefractionIOR;
float _Roughness;
float _ShadowTransitionRange;
float _ShadowTransitionRange2;
float _ShadowTransitionRange3;
float _ShadowTransitionRange4;
float _ShadowTransitionRange5;
float _ShadowTransitionSoftness;
float _ShadowTransitionSoftness2;
float _ShadowTransitionSoftness3;
float _ShadowTransitionSoftness4;
float _ShadowTransitionSoftness5;
float _Shininess;
float _Shininess2;
float _Shininess3;
float _Shininess4;
float _Shininess5;
float _SkillEmissionScaler;
float4 _SkillEmisssionColor;
float _SkillEmisssionPower;
float4 _SourceCharacterAmbientSHW;
float4 _SpecCol;
float _SpecMulti;
float _SpecMulti2;
float _SpecMulti3;
float _SpecMulti4;
float _SpecMulti5;
float _SpecOpacity;
float _SpecOpacity2;
float _SpecOpacity3;
float _SpecOpacity4;
float _SpecOpacity5;
float _SpecualrInShaow;
float3 _SpecularColor;
float3 _SpecularColor2;
float3 _SpecularColor3;
float3 _SpecularColor4;
float3 _SpecularColor5;
float _TargetHue;
float _TargetSat;
float _TexScale;
float _TextureBiasWhenDithering;
float _ToonPerspectiveBeginScale;
float _ToonPerspectiveCamBeginDistance;
float _ToonPerspectiveCamEndDistance;
float _ToonPerspectiveEnable;
float _ToonPerspectiveEndScale;
float _ToonPerspectiveRadius;
int _ToonPerspectiveRootPosIndex;
float4 _ToonPerspectiveRootPosWSArray[8];
float _ToonPerspectiveScale;
float _ToonPerspectiveSmooth;
float _ToonPerspectiveUseCamDistScale;
float _UseCoolShadowColorOrTex;
float _UseHueTint;
float _UseInput;
float _UseLightMapColorAO;
float _UseMaterial2;
float _UseMaterial3;
float _UseMaterial4;
float _UseMaterial5;
float _UseShadowTransition;
float _UseVertexColorAO;
float _UsingDitherAlpha;
float4 _VirtualCubeOffset;
float4 _VirtualCubeRotation;
float4 _VirtualCubeScale;
float _VirtualCubeSize;
float _WeaponBPDissolveDensity;
float4 _WeaponBPDissolveEdgeColor;
float _WeaponBPDissolveEdgeWidth;
float _WeaponBPDissolveFillFrequency;
float _WeaponBPDissolveFillSpeed;
float _WeaponBPDissolveTriGridScale;
float4 _WeaponBPDissolveTriGridUVScale;
float4 _WeaponBPDissolveTriGridUVSpeed;
float _WeaponBPDissolveValue;
float _WeaponDissolveValue;
float4 _WeaponPatternColor;
float4 _WeaponPatternTex_ST;
float4 _mhyJittered;
float4 mhy_AvatarLightDir;
float mhy_CharacterMainLocalLightClipPlaneAlpha;
int mhy_CharacterMainLocalLightClipPlaneCount;
float4 mhy_CharacterMainLocalLightClipPlanes[8];
float mhy_CharacterOneMinusMainLocalLightWeight;
float4 mhy_CharacterOverrideLightDir;
float4 mhy_CharacterOverrideLightDirInShadow;
float mhy_CharacterReceiveShadow;
#if defined(SOURCE_NATIVE_VERTEX_MATRIX)
float4x4 unity_MatrixVPZero;
#endif
Texture2D<float4> _CharacterAmbientSensorTex;
Texture2D<float4> _MainTex;
Texture2D<float4> _LightMapTex;
Texture2D<float4> _MTMap;
Texture2D<float4> _MTSpecularRamp;
Texture2D<float4> _WeaponPatternTex;
Texture2D<float4> _WeaponDissolveTex;
Texture2D<float4> _NbrRefTex;
Texture2D<float4> _ParallaxTex;
Texture2D<float4> _NormalTex;
TextureCube<float4> _CubeMap;
Texture2D<float4> _CameraDepthTexture;
Texture3D<float4> _LightListMaskLookupTexture;
Texture2D<float4> _PrevExposureTex;
SamplerState sampler_CameraDepthTexture;
SamplerState sampler_CharacterAmbientSensorTex;
SamplerState sampler_CubeMap;
SamplerState sampler_LightMapTex;
SamplerState sampler_MTMap;
SamplerState sampler_MTSpecularRamp;
SamplerState sampler_MainTex;
SamplerState sampler_NbrRefTex;
SamplerState sampler_NormalTex;
SamplerState sampler_ParallaxTex;
SamplerState sampler_WeaponDissolveTex;
SamplerState sampler_WeaponPatternTex;
static const float4 NativeIdentity[4]={float4(1,0,0,0),float4(0,1,0,0),float4(0,0,1,0),float4(0,0,0,1)};

// Source VS uses world-cameraPos and the translation-free view-projection matrix.
// Multiplying the host VP by Translate(cameraPos) gives exactly that matrix.
float4x4 SourceCameraRelativeVP() {
    float4x4 result=unity_MatrixVP;
    float4 translation=mul(unity_MatrixVP,float4(_WorldSpaceCameraPos,1));
    result[0][3]=translation.x; result[1][3]=translation.y;
    result[2][3]=translation.z; result[3][3]=translation.w;
    return result;
}
#if !defined(SOURCE_NATIVE_VERTEX_MATRIX)
#define unity_MatrixVPZero SourceCameraRelativeVP()
#endif

struct Input {float4 v0:POSITION0;float4 v1:NORMAL0;float4 v2:TANGENT0;float4 v3:TEXCOORD0;float4 v4:TEXCOORD1;float4 v5:TEXCOORD2;float4 v6:TEXCOORD3;float4 v7:COLOR0;};
struct Output {float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD2;float4 o5:TEXCOORD3;float4 o6:TEXCOORD4;float4 o7:TEXCOORD5;float4 o8:TEXCOORD6;float4 o9:TEXCOORD8;float4 o10:TEXCOORD9;};
struct SourceGBuffer {float4 value0:SV_Target0;float4 value1:SV_Target1;float4 value2:SV_Target2;float4 value3:SV_Target3;float4 value4:SV_Target4;float4 value5:SV_Target5;};
Output vert(Input input) {
float4 v0=input.v0;
float4 v1=input.v1;
float4 v2=input.v2;
float4 v3=input.v3;
float4 v4=input.v4;
float4 v5=input.v5;
float4 v6=input.v6;
float4 v7=input.v7;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0,o6=0,o7=0,o8=0,o9=0,o10=0;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[195].w
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// sample_l_indexable(texture2d)(float,float,float,float) r0.x, cb0[197].xyxx, t0.xyzw, s0, l(0x00000000)
r0.x=(asuint((_CharacterAmbientSensorTex.SampleLevel(sampler_CharacterAmbientSensorTex,(float4(_AmbientSensorUVs.x,_AmbientSensorUVs.y,_AmbientSensorUVs.x,_AmbientSensorUVs.x)).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xyzw)).x;
// lt r0.x, l(0x3f000000), r0.x
r0.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(asfloat(r0.xxxx)))*0xffffffffu).x;
// and r0.x, r0.x, l(0x3f800000)
r0.x=((r0.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// else
} else {
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[196].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn)))*0xffffffffu).y;
// and r0.x, r0.y, l(0x3f800000)
r0.x=((r0.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// endif
}
// lt r0.y, l(0x3f000000), cb0[243].w
r0.y=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w)))*0xffffffffu).y;
// movc r0.x, r0.y, l(0x3f800000), r0.x
r0.x=(uint4((r0.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.xxxx).w)).x;
// lt r0.yz, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[242].wwww
r0.yz=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).yz;
// lt r0.w, l(0x3f000000), cb0[185].w
r0.w=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow)))*0xffffffffu).w;
// or r0.y, r0.w, r0.y
r0.y=((r0.wwww)|(r0.yyyy)).y;
// movc o8.w, r0.y, l(0x00000000), r0.x
o8.w=(uint4((r0.yyyy).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r0.xxxx).w)).w;
// ilt r0.y, l(0x00000000), cb0[123].y
r0.y=(uint4(asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))<asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex)))))*0xffffffffu).y;
// lt r0.w, l(0x00000000), cb0[121].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable)))*0xffffffffu).w;
// and r0.y, r0.w, r0.y
r0.y=((r0.wwww)&(r0.yyyy)).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// iadd r0.y, cb0[123].y, l(0xffffffff)
r0.y=(asuint(asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex))))+asint(uint4(0xffffffffu,0xffffffffu,0xffffffffu,0xffffffffu)))).y;
// imax r0.y, r0.y, l(0x00000000)
r0.y=(asuint(max(asint(r0.yyyy),asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).y;
// imin r0.y, r0.y, l(0x00000007)
r0.y=(asuint(min(asint(r0.yyyy),asint(uint4(0x00000007u,0x00000007u,0x00000007u,0x00000007u))))).y;
// lt r0.w, l(0x00000000), cb0[122].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale)))*0xffffffffu).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// add r1.xyz, cb1[5].xyzx, -cb0[r0.y + 124].xyzx
r1.xyz=(asuint((float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xyzx)))).xyz;
// dp3 r0.w, r1.xyzx, r1.xyzx
r0.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// sqrt r1.x, r0.w
r1.x=(asuint(sqrt(asfloat(r0.wwww)))).x;
// add r1.z, -cb0[122].y, cb0[122].z
r1.z=(asuint((-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance)))+(float4(_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance)))).z;
// add r1.x, r1.x, -cb0[122].y
r1.x=(asuint((asfloat(r1.xxxx))+(-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance))))).x;
// div r1.z, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r1.z
r1.z=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r1.zzzz)))).z;
// mul_sat r1.x, r1.z, r1.x
r1.x=(asuint(saturate((asfloat(r1.zzzz))*(asfloat(r1.xxxx))))).x;
// mad r1.z, r1.x, l(0xc0000000), l(0x40400000)
r1.z=(asuint(mad(asfloat(r1.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r1.x, r1.x, r1.x
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(r1.xxxx)))).x;
// mul r1.x, r1.x, r1.z
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(r1.zzzz)))).x;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul r0.w, r0.w, r1.y
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r1.yyyy)))).w;
// mul r0.w, |r0.w|, l(0x3f8e38e4)
r0.w=(asuint((abs(asfloat(r0.wwww)))*(asfloat(uint4(0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u))))).w;
// min r0.w, r0.w, l(0x3f800000)
r0.w=(asuint(min(asfloat(r0.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r1.y, r0.w, l(0xc0000000), l(0x40400000)
r1.y=(asuint(mad(asfloat(r0.wwww),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).y;
// mul r0.w, r0.w, r0.w
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r0.wwww)))).w;
// mul r0.w, r0.w, r1.y
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r1.yyyy)))).w;
// add r1.y, -cb0[122].w, cb0[123].x
r1.y=(asuint((-(float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))+(float4(_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale)))).y;
// mad r1.x, r1.x, r1.y, cb0[122].w
r1.x=(asuint(mad(asfloat(r1.xxxx),asfloat(r1.yyyy),float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))).x;
// add r1.y, -r1.x, l(0x3f800000)
r1.y=(asuint((-(asfloat(r1.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r0.w, r0.w, r1.y, r1.x
r0.w=(asuint(mad(asfloat(r0.wwww),asfloat(r1.yyyy),asfloat(r1.xxxx)))).w;
// mul r1.xy, cb3[18].ywyy, cb0[r0.y + 124].yyyy
r1.xy=(asuint((float4(unity_MatrixVP[1][1],unity_MatrixVP[3][1],unity_MatrixVP[1][1],unity_MatrixVP[1][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].yyyy))).xy;
// mad r1.xy, cb3[17].ywyy, cb0[r0.y + 124].xxxx, r1.xyxx
r1.xy=(asuint(mad(float4(unity_MatrixVP[1][0],unity_MatrixVP[3][0],unity_MatrixVP[1][0],unity_MatrixVP[1][0]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xxxx,asfloat(r1.xyxx)))).xy;
// mad r1.xy, cb3[19].ywyy, cb0[r0.y + 124].zzzz, r1.xyxx
r1.xy=(asuint(mad(float4(unity_MatrixVP[1][2],unity_MatrixVP[3][2],unity_MatrixVP[1][2],unity_MatrixVP[1][2]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].zzzz,asfloat(r1.xyxx)))).xy;
// add r1.xy, r1.xyxx, cb3[20].ywyy
r1.xy=(asuint((asfloat(r1.xyxx))+(float4(unity_MatrixVP[1][3],unity_MatrixVP[3][3],unity_MatrixVP[1][3],unity_MatrixVP[1][3])))).xy;
// div r1.x, r1.x, r1.y
r1.x=(asuint((asfloat(r1.xxxx))/(asfloat(r1.yyyy)))).x;
// add r1.x, |r1.x|, l(0xbf800000)
r1.x=(asuint((abs(asfloat(r1.xxxx)))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).x;
// max r1.x, r1.x, l(0x00000000)
r1.x=(asuint(max(asfloat(r1.xxxx),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).x;
// mul r1.x, r1.x, l(0x3f000000)
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// min r1.x, r1.x, l(0x3f800000)
r1.x=(asuint(min(asfloat(r1.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r1.y, r1.x, l(0xc0000000), l(0x40400000)
r1.y=(asuint(mad(asfloat(r1.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).y;
// mul r1.x, r1.x, r1.x
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(r1.xxxx)))).x;
// mul r1.x, r1.x, r1.y
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(r1.yyyy)))).x;
// add r1.y, -r0.w, l(0x3f800000)
r1.y=(asuint((-(asfloat(r0.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r0.w, r1.x, r1.y, r0.w
r0.w=(asuint(mad(asfloat(r1.xxxx),asfloat(r1.yyyy),asfloat(r0.wwww)))).w;
// else
} else {
// mov r0.w, cb0[121].y
r0.w=(asuint(float4(_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale))).w;
// endif
}
// lt r1.x, l(0x3a83126f), r0.w
r1.x=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))<(asfloat(r0.wwww)))*0xffffffffu).x;
// ne r1.y, r0.w, l(0x3f800000)
r1.y=(uint4((asfloat(r0.wwww))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// and r1.x, r1.y, r1.x
r1.x=((r1.yyyy)&(r1.xxxx)).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// mul r1.xyz, v0.yyyy, cb2[1].xyzx
r1.xyz=(asuint((v0.yyyy)*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r1.xyz, cb2[0].xyzx, v0.xxxx, r1.xyzx
r1.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),v0.xxxx,asfloat(r1.xyzx)))).xyz;
// mad r1.xyz, cb2[2].xyzx, v0.zzzz, r1.xyzx
r1.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),v0.zzzz,asfloat(r1.xyzx)))).xyz;
// add r1.xyz, r1.xyzx, cb2[3].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3])))).xyz;
// mul r2.xyz, r1.yyyy, cb3[10].xyzx
r2.xyz=(asuint((asfloat(r1.yyyy))*(float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[0][1])))).xyz;
// mad r2.xyz, cb3[9].xyzx, r1.xxxx, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[0][0]),asfloat(r1.xxxx),asfloat(r2.xyzx)))).xyz;
// mad r2.xyz, cb3[11].xyzx, r1.zzzz, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[0][2]),asfloat(r1.zzzz),asfloat(r2.xyzx)))).xyz;
// add r2.xyz, r2.xyzx, cb3[12].xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(float4(unity_MatrixV[0][3],unity_MatrixV[1][3],unity_MatrixV[2][3],unity_MatrixV[0][3])))).xyz;
// mul r1.w, cb3[10].z, cb0[r0.y + 124].y
r1.w=(asuint((float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].yyyy))).w;
// mad r1.w, cb3[9].z, cb0[r0.y + 124].x, r1.w
r1.w=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xxxx,asfloat(r1.wwww)))).w;
// mad r1.w, cb3[11].z, cb0[r0.y + 124].z, r1.w
r1.w=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].zzzz,asfloat(r1.wwww)))).w;
// add r1.w, r1.w, cb3[12].z
r1.w=(asuint((asfloat(r1.wwww))+(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3])))).w;
// add r2.z, -r1.w, r2.z
r2.z=(asuint((-(asfloat(r1.wwww)))+(asfloat(r2.zzzz)))).z;
// add r2.w, -cb0[121].w, cb0[121].z
r2.w=(asuint((-(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth)))+(float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius)))).w;
// add r3.x, cb0[121].w, cb0[121].z
r3.x=(asuint((float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth))+(float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius)))).x;
// add r3.yzw, r1.xxyz, -cb0[r0.y + 124].xxyz
r3.yzw=(asuint((asfloat(r1.xxyz))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xxyz)))).yzw;
// dp3 r0.y, r3.yzwy, r3.yzwy
r0.y=(asuint(dot((asfloat(r3.yzwy)).xyz,(asfloat(r3.yzwy)).xyz).xxxx)).y;
// sqrt r0.y, r0.y
r0.y=(asuint(sqrt(asfloat(r0.yyyy)))).y;
// add r3.x, -r2.w, r3.x
r3.x=(asuint((-(asfloat(r2.wwww)))+(asfloat(r3.xxxx)))).x;
// add r0.y, -r2.w, r0.y
r0.y=(asuint((-(asfloat(r2.wwww)))+(asfloat(r0.yyyy)))).y;
// div r2.w, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r3.x
r2.w=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r3.xxxx)))).w;
// mul_sat r0.y, r0.y, r2.w
r0.y=(asuint(saturate((asfloat(r0.yyyy))*(asfloat(r2.wwww))))).y;
// mad r2.w, r0.y, l(0xc0000000), l(0x40400000)
r2.w=(asuint(mad(asfloat(r0.yyyy),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).w;
// mul r0.y, r0.y, r0.y
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r2.w
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r2.wwww)))).y;
// add r2.w, -r0.w, l(0x3f800000)
r2.w=(asuint((-(asfloat(r0.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.y, r0.y, r2.w, r0.w
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r2.wwww),asfloat(r0.wwww)))).y;
// mad r0.y, r2.z, r0.y, r1.w
r0.y=(asuint(mad(asfloat(r2.zzzz),asfloat(r0.yyyy),asfloat(r1.wwww)))).y;
// mul r2.yzw, r2.yyyy, cb3[14].xxyz
r2.yzw=(asuint((asfloat(r2.yyyy))*(float4(unity_MatrixInvV[0][1],unity_MatrixInvV[0][1],unity_MatrixInvV[1][1],unity_MatrixInvV[2][1])))).yzw;
// mad r2.xyz, cb3[13].xyzx, r2.xxxx, r2.yzwy
r2.xyz=(asuint(mad(float4(unity_MatrixInvV[0][0],unity_MatrixInvV[1][0],unity_MatrixInvV[2][0],unity_MatrixInvV[0][0]),asfloat(r2.xxxx),asfloat(r2.yzwy)))).xyz;
// mad r2.xyz, cb3[15].xyzx, r0.yyyy, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_MatrixInvV[0][2],unity_MatrixInvV[1][2],unity_MatrixInvV[2][2],unity_MatrixInvV[0][2]),asfloat(r0.yyyy),asfloat(r2.xyzx)))).xyz;
// add r2.xyz, r2.xyzx, cb3[16].xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(float4(unity_MatrixInvV[0][3],unity_MatrixInvV[1][3],unity_MatrixInvV[2][3],unity_MatrixInvV[0][3])))).xyz;
// add r2.xyz, r2.xyzx, -cb1[5].xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r0.y, r2.xyzx, r2.xyzx
r0.y=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).y;
// rsq r0.y, r0.y
r0.y=(asuint(rsqrt(asfloat(r0.yyyy)))).y;
// mul r2.xyz, r0.yyyy, r2.xyzx
r2.xyz=(asuint((asfloat(r0.yyyy))*(asfloat(r2.xyzx)))).xyz;
// add r1.xyz, r1.xyzx, -cb1[5].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r0.y, r1.xyzx, r2.xyzx
r0.y=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).y;
// mad r1.xyz, r0.yyyy, r2.xyzx, cb1[5].xyzx
r1.xyz=(asuint(mad(asfloat(r0.yyyy),asfloat(r2.xyzx),float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// mul r2.xyz, r1.yyyy, cb2[5].xyzx
r2.xyz=(asuint((asfloat(r1.yyyy))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])))).xyz;
// mad r1.xyw, cb2[4].xyxz, r1.xxxx, r2.xyxz
r1.xyw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[0][0],unity_WorldToObject[2][0]),asfloat(r1.xxxx),asfloat(r2.xyxz)))).xyw;
// mad r1.xyz, cb2[6].xyzx, r1.zzzz, r1.xywx
r1.xyz=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2]),asfloat(r1.zzzz),asfloat(r1.xywx)))).xyz;
// add r1.xyz, r1.xyzx, cb2[7].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3],unity_WorldToObject[0][3])))).xyz;
// else
} else {
// mov r1.xyz, v0.xyzx
r1.xyz=(asuint(v0.xyzx)).xyz;
// endif
}
// else
} else {
// mov r1.xyz, v0.xyzx
r1.xyz=(asuint(v0.xyzx)).xyz;
// endif
}
// mul r2.xyz, r1.yyyy, cb2[1].xyzx
r2.xyz=(asuint((asfloat(r1.yyyy))*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r2.xyz, cb2[0].xyzx, r1.xxxx, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),asfloat(r1.xxxx),asfloat(r2.xyzx)))).xyz;
// mad r2.xyz, cb2[2].xyzx, r1.zzzz, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),asfloat(r1.zzzz),asfloat(r2.xyzx)))).xyz;
// add r2.xyz, r2.xyzx, cb2[3].xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3])))).xyz;
// add r3.xyz, -r2.xyzx, cb1[5].xyzx
r3.xyz=(asuint((-(asfloat(r2.xyzx)))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// dp3 r0.y, r3.xyzx, r3.xyzx
r0.y=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).y;
// rsq r0.y, r0.y
r0.y=(asuint(rsqrt(asfloat(r0.yyyy)))).y;
// mul o6.xyz, r0.yyyy, r3.xyzx
o6.xyz=(asuint((asfloat(r0.yyyy))*(asfloat(r3.xyzx)))).xyz;
// dp3 r4.x, v1.xyzx, cb2[4].xyzx
r4.x=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0])).xyz).xxxx)).x;
// dp3 r4.y, v1.xyzx, cb2[5].xyzx
r4.y=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])).xyz).xxxx)).y;
// dp3 r4.z, v1.xyzx, cb2[6].xyzx
r4.z=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2])).xyz).xxxx)).z;
// dp3 r0.y, r4.xyzx, r4.xyzx
r0.y=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).y;
// rsq r0.y, r0.y
r0.y=(asuint(rsqrt(asfloat(r0.yyyy)))).y;
// mul r4.xyz, r0.yyyy, r4.xyzx
r4.xyz=(asuint((asfloat(r0.yyyy))*(asfloat(r4.xyzx)))).xyz;
// mul r5.xyzw, r1.yyyy, cb2[1].xyzw
r5.xyzw=(asuint((asfloat(r1.yyyy))*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])))).xyzw;
// mad r5.xyzw, cb2[0].xyzw, r1.xxxx, r5.xyzw
r5.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0]),asfloat(r1.xxxx),asfloat(r5.xyzw)))).xyzw;
// mad r5.xyzw, cb2[2].xyzw, r1.zzzz, r5.xyzw
r5.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2]),asfloat(r1.zzzz),asfloat(r5.xyzw)))).xyzw;
// add r5.xyzw, r5.xyzw, cb2[3].xyzw
r5.xyzw=(asuint((asfloat(r5.xyzw))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])))).xyzw;
// mul r0.y, r5.y, cb3[10].z
r0.y=(asuint((asfloat(r5.yyyy))*(float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1])))).y;
// mad r0.y, cb3[9].z, r5.x, r0.y
r0.y=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),asfloat(r5.xxxx),asfloat(r0.yyyy)))).y;
// mad r0.y, cb3[11].z, r5.z, r0.y
r0.y=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),asfloat(r5.zzzz),asfloat(r0.yyyy)))).y;
// mad r0.y, cb3[12].z, r5.w, r0.y
r0.y=(asuint(mad(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3]),asfloat(r5.wwww),asfloat(r0.yyyy)))).y;
// mov o6.w, -r0.y
o6.w=((r0.yyyy^0x80000000u)).w;
// add r5.xyw, -cb1[5].xyxz, cb2[3].xyxz
r5.xyw=(asuint((-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// mov r6.x, cb2[0].x
r6.x=(asuint(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0]))).x;
// mov r6.y, cb2[1].x
r6.y=(asuint(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1]))).y;
// mov r6.z, cb2[2].x
r6.z=(asuint(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2]))).z;
// mov r6.w, r5.x
r6.w=(r5.xxxx).w;
// mov r1.w, l(0x3f800000)
r1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// dp4 r0.y, r6.xyzw, r1.xyzw
r0.y=(asuint(dot((asfloat(r6.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).y;
// mov r6.x, cb2[0].y
r6.x=(asuint(float4(unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0]))).x;
// mov r6.y, cb2[1].y
r6.y=(asuint(float4(unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1]))).y;
// mov r6.z, cb2[2].y
r6.z=(asuint(float4(unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2]))).z;
// mov r6.w, r5.y
r6.w=(r5.yyyy).w;
// dp4 r0.w, r6.xyzw, r1.xyzw
r0.w=(asuint(dot((asfloat(r6.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).w;
// mov r5.x, cb2[0].z
r5.x=(asuint(float4(unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0]))).x;
// mov r5.y, cb2[1].z
r5.y=(asuint(float4(unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1]))).y;
// mov r5.z, cb2[2].z
r5.z=(asuint(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2]))).z;
// dp4 r2.w, r5.xyzw, r1.xyzw
r2.w=(asuint(dot((asfloat(r5.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).w;
// mov r5.x, cb2[0].w
r5.x=(asuint(float4(unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0]))).x;
// mov r5.y, cb2[1].w
r5.y=(asuint(float4(unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1]))).y;
// mov r5.z, cb2[2].w
r5.z=(asuint(float4(unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2]))).z;
// mov r5.w, cb2[3].w
r5.w=(asuint(float4(unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3]))).w;
// dp4 r1.x, r5.xyzw, r1.xyzw
r1.x=(asuint(dot((asfloat(r5.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).x;
// mul r5.xyzw, r0.wwww, cb3[22].xyzw
r5.xyzw=(asuint((asfloat(r0.wwww))*(float4(unity_MatrixVPZero[0][1],unity_MatrixVPZero[1][1],unity_MatrixVPZero[2][1],unity_MatrixVPZero[3][1])))).xyzw;
// mad r5.xyzw, cb3[21].xyzw, r0.yyyy, r5.xyzw
r5.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][0],unity_MatrixVPZero[1][0],unity_MatrixVPZero[2][0],unity_MatrixVPZero[3][0]),asfloat(r0.yyyy),asfloat(r5.xyzw)))).xyzw;
// mad r5.xyzw, cb3[23].xyzw, r2.wwww, r5.xyzw
r5.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][2],unity_MatrixVPZero[1][2],unity_MatrixVPZero[2][2],unity_MatrixVPZero[3][2]),asfloat(r2.wwww),asfloat(r5.xyzw)))).xyzw;
// mad r1.xyzw, cb3[24].xyzw, r1.xxxx, r5.xyzw
r1.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][3],unity_MatrixVPZero[1][3],unity_MatrixVPZero[2][3],unity_MatrixVPZero[3][3]),asfloat(r1.xxxx),asfloat(r5.xyzw)))).xyzw;
// mad r5.z, -cb0[30].x, r1.w, r1.z
r5.z=(asuint(mad(-(float4(_MHYZBias,_MHYZBias,_MHYZBias,_MHYZBias)),asfloat(r1.wwww),asfloat(r1.zzzz)))).z;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[224].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).y;
// lt r0.w, cb0[224].y, l(0x3f733333)
r0.w=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).w;
// and r0.y, r0.w, r0.y
r0.y=((r0.wwww)&(r0.yyyy)).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// mul r0.y, cb0[254].w, cb1[6].x
r0.y=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).y;
// mul r6.x, r1.w, cb0[254].z
r6.x=(asuint((asfloat(r1.wwww))*(float4(_mhyJittered.z,_mhyJittered.z,_mhyJittered.z,_mhyJittered.z)))).x;
// mul r6.y, r1.w, r0.y
r6.y=(asuint((asfloat(r1.wwww))*(asfloat(r0.yyyy)))).y;
// mad r1.xy, r6.xyxx, l(0x40000000, 0x40000000, 0x00000000, 0x00000000), r1.xyxx
r1.xy=(asuint(mad(asfloat(r6.xyxx),asfloat(uint4(0x40000000u,0x40000000u,0x00000000u,0x00000000u)),asfloat(r1.xyxx)))).xy;
// mov r1.z, r1.w
r1.z=(r1.wwww).z;
// mov r6.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r6.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r6.y, cb1[6].x
r6.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r6.xyz, r1.xyzx, r6.xyzx
r6.xyz=(asuint((asfloat(r1.xyzx))*(asfloat(r6.xyzx)))).xyz;
// mul r6.w, r6.y, l(0x3f000000)
r6.w=(asuint((asfloat(r6.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add r5.xy, r6.zzzz, r6.xwxx
r5.xy=(asuint((asfloat(r6.zzzz))+(asfloat(r6.xwxx)))).xy;
// mov r6.xyz, r5.xyzx
r6.xyz=(r5.xyzx).xyz;
// else
} else {
// mov r7.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r7.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r7.y, cb1[6].x
r7.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r7.xyz, r1.xywx, r7.xyzx
r7.xyz=(asuint((asfloat(r1.xywx))*(asfloat(r7.xyzx)))).xyz;
// mul r7.w, r7.y, l(0x3f000000)
r7.w=(asuint((asfloat(r7.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add r6.xy, r7.zzzz, r7.xwxx
r6.xy=(asuint((asfloat(r7.zzzz))+(asfloat(r7.xwxx)))).xy;
// mov r6.z, r1.z
r6.z=(r1.zzzz).z;
// endif
}
// mad o10.xy, v3.xyxx, cb0[174].xyxx, cb0[174].zwzz
o10.xy=(asuint(mad(v3.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mad o10.zw, v4.xxxy, cb0[174].xxxy, cb0[174].zzzw
o10.zw=(asuint(mad(v4.xxxy,float4(_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.y),float4(_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.w)))).zw;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[29].w
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal)))*0xffffffffu).y;
// add r5.xyw, -r2.xyxz, cb2[3].xyxz
r5.xyw=(asuint((-(asfloat(r2.xyxz)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// movc o9.xyz, r0.yyyy, r5.xywx, r3.xyzx
o9.xyz=(uint4((r0.yyyy).x!=0u?(r5.xywx).x:(r3.xyzx).x,(r0.yyyy).y!=0u?(r5.xywx).y:(r3.xyzx).y,(r0.yyyy).z!=0u?(r5.xywx).z:(r3.xyzx).z,(r0.yyyy).w!=0u?(r5.xywx).w:(r3.xyzx).w)).xyz;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r0.x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r0.xxxx)))*0xffffffffu).x;
// movc r0.xyw, r0.xxxx, cb0[243].xyxz, cb0[242].xyxz
r0.xyw=(uint4((r0.xxxx).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).x,(r0.xxxx).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).y,(r0.xxxx).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).z,(r0.xxxx).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).w)).xyw;
// movc r0.xyz, r0.zzzz, r0.xywx, cb0[238].xyzx
r0.xyz=(uint4((r0.zzzz).x!=0u?(r0.xywx).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).x,(r0.zzzz).y!=0u?(r0.xywx).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).y,(r0.zzzz).z!=0u?(r0.xywx).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).z,(r0.zzzz).w!=0u?(r0.xywx).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).w)).xyz;
// dp3 r0.x, r4.xyzx, r0.xyzx
r0.x=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).x;
// mad o9.w, r0.x, l(0x3efeb852), l(0x3f000000)
o9.w=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0x3efeb852u,0x3efeb852u,0x3efeb852u,0x3efeb852u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mov r1.z, r5.z
r1.z=(r5.zzzz).z;
// mov o0.xyzw, r1.xyzw
o0.xyzw=(r1.xyzw).xyzw;
// mov o1.xyzw, v7.xyzw
o1.xyzw=(asuint(v7.xyzw)).xyzw;
// mov o2.xy, v3.xyxx
o2.xy=(asuint(v3.xyxx)).xy;
// mov o2.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o2.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o3.xy, v4.xyxx
o3.xy=(asuint(v4.xyxx)).xy;
// mov o3.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o3.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o4.xy, v5.xyxx
o4.xy=(asuint(v5.xyxx)).xy;
// mov o4.zw, v6.xxxy
o4.zw=(asuint(v6.xxxy)).zw;
// mov r6.w, r1.w
r6.w=(r1.wwww).w;
// mov o5.xyzw, r6.xyzw
o5.xyzw=(r6.xyzw).xyzw;
// mov o7.xyz, r4.xyzx
o7.xyz=(r4.xyzx).xyz;
// mov o7.w, l(0x3f800000)
o7.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov o8.xyz, r2.xyzx
o8.xyz=(r2.xyzx).xyz;
// ret
Output output;
output.o0=asfloat(o0);
output.o1=asfloat(o1);
output.o2=asfloat(o2);
output.o3=asfloat(o3);
output.o4=asfloat(o4);
output.o5=asfloat(o5);
output.o6=asfloat(o6);
output.o7=asfloat(o7);
output.o8=asfloat(o8);
output.o9=asfloat(o9);
output.o10=asfloat(o10);
return output;
}
SourceGBuffer SourceBody(Output input) {
float4 v0=input.o0;
float4 v1=input.o1;
float4 v2=input.o2;
float4 v3=input.o3;
float4 v4=input.o4;
float4 v5=input.o5;
float4 v6=input.o6;
float4 v7=input.o7;
float4 v8=input.o8;
float4 v9=input.o9;
float4 v10=input.o10;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,r8=0,r9=0,r10=0,r11=0,r12=0,r13=0,r14=0,r15=0,r16=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[224].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// lt r0.x, cb0[224].y, l(0x3f733333)
r0.x=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// div r0.xy, v5.yxyy, v5.wwww
r0.xy=(asuint((v5.yxyy)/(v5.wwww))).xy;
// mul r0.xy, r0.xyxx, cb1[7].yxyy
r0.xy=(asuint((asfloat(r0.xyxx))*(float4(_ScreenParams.y,_ScreenParams.x,_ScreenParams.y,_ScreenParams.y)))).xy;
// mul r0.xy, r0.xyxx, l(0x3e800000, 0x3e800000, 0x00000000, 0x00000000)
r0.xy=(asuint((asfloat(r0.xyxx))*(asfloat(uint4(0x3e800000u,0x3e800000u,0x00000000u,0x00000000u))))).xy;
// ge r0.zw, r0.xxxy, -r0.xxxy
r0.zw=(uint4((asfloat(r0.xxxy))>=(-(asfloat(r0.xxxy))))*0xffffffffu).zw;
// frc r0.xy, |r0.xyxx|
r0.xy=(asuint(frac(abs(asfloat(r0.xyxx))))).xy;
// movc r0.xy, r0.zwzz, r0.xyxx, -r0.xyxx
r0.xy=(uint4((r0.zwzz).x!=0u?(r0.xyxx).x:((r0.xyxx^0x80000000u)).x,(r0.zwzz).y!=0u?(r0.xyxx).y:((r0.xyxx^0x80000000u)).y,(r0.zwzz).z!=0u?(r0.xyxx).z:((r0.xyxx^0x80000000u)).z,(r0.zwzz).w!=0u?(r0.xyxx).w:((r0.xyxx^0x80000000u)).w)).xy;
// mul r0.xy, r0.xyxx, l(0x40800000, 0x40800000, 0x00000000, 0x00000000)
r0.xy=(asuint((asfloat(r0.xyxx))*(asfloat(uint4(0x40800000u,0x40800000u,0x00000000u,0x00000000u))))).xy;
// ftou r0.xy, r0.xyxx
r0.xy=(uint4(asfloat(r0.xyxx))).xy;
// dp4 r1.x, cb0[17].xyzw, icb[r0.y + 0].xyzw
r1.x=(asuint(dot((float4(_DITHERMATRIX[0][0],_DITHERMATRIX[1][0],_DITHERMATRIX[2][0],_DITHERMATRIX[3][0])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).x;
// dp4 r1.y, cb0[18].xyzw, icb[r0.y + 0].xyzw
r1.y=(asuint(dot((float4(_DITHERMATRIX[0][1],_DITHERMATRIX[1][1],_DITHERMATRIX[2][1],_DITHERMATRIX[3][1])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).y;
// dp4 r1.z, cb0[19].xyzw, icb[r0.y + 0].xyzw
r1.z=(asuint(dot((float4(_DITHERMATRIX[0][2],_DITHERMATRIX[1][2],_DITHERMATRIX[2][2],_DITHERMATRIX[3][2])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).z;
// dp4 r1.w, cb0[20].xyzw, icb[r0.y + 0].xyzw
r1.w=(asuint(dot((float4(_DITHERMATRIX[0][3],_DITHERMATRIX[1][3],_DITHERMATRIX[2][3],_DITHERMATRIX[3][3])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).w;
// dp4 r0.x, r1.xyzw, icb[r0.x + 0].xyzw
r0.x=(asuint(dot((asfloat(r1.xyzw)).xyzw,(NativeIdentity[r0.x+0].xyzw).xyzw).xxxx)).x;
// mad r0.x, cb0[224].y, l(0x41880000), -r0.x
r0.x=(asuint(mad(float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha),asfloat(uint4(0x41880000u,0x41880000u,0x41880000u,0x41880000u)),-(asfloat(r0.xxxx))))).x;
// add r0.x, r0.x, l(0xbc23d70a)
r0.x=(asuint((asfloat(r0.xxxx))+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).x;
// lt r0.x, r0.x, l(0x00000000)
r0.x=(uint4((asfloat(r0.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// discard_nz r0.x
if((r0.xxxx).x!=0u) discard;
// endif
}
// endif
}
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[29].w
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal)))*0xffffffffu).x;
// add r0.yzw, -v8.xxyz, cb1[5].xxyz
r0.yzw=(asuint((-(v8.xxyz))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z)))).yzw;
// dp3 r1.x, r0.yzwy, r0.yzwy
r1.x=(asuint(dot((asfloat(r0.yzwy)).xyz,(asfloat(r0.yzwy)).xyz).xxxx)).x;
// rsq r1.x, r1.x
r1.x=(asuint(rsqrt(asfloat(r1.xxxx)))).x;
// mul r0.yzw, r0.yyzw, r1.xxxx
r0.yzw=(asuint((asfloat(r0.yyzw))*(asfloat(r1.xxxx)))).yzw;
// dp3 r1.x, v9.xyzx, v9.xyzx
r1.x=(asuint(dot((v9.xyzx).xyz,(v9.xyzx).xyz).xxxx)).x;
// rsq r1.x, r1.x
r1.x=(asuint(rsqrt(asfloat(r1.xxxx)))).x;
// mul r1.xyz, r1.xxxx, v9.xyzx
r1.xyz=(asuint((asfloat(r1.xxxx))*(v9.xyzx))).xyz;
// movc r0.xyz, r0.xxxx, r0.yzwy, r1.xyzx
r0.xyz=(uint4((r0.xxxx).x!=0u?(r0.yzwy).x:(r1.xyzx).x,(r0.xxxx).y!=0u?(r0.yzwy).y:(r1.xyzx).y,(r0.xxxx).z!=0u?(r0.yzwy).z:(r1.xyzx).z,(r0.xxxx).w!=0u?(r0.yzwy).w:(r1.xyzx).w)).xyz;
// lt r1.xy, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[242].wwww
r1.xy=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).xy;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v7.w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v7.wwww))*0xffffffffu).w;
// movc r2.xyz, r0.wwww, cb0[243].xyzx, cb0[242].xyzx
r2.xyz=(uint4((r0.wwww).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).x,(r0.wwww).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).y,(r0.wwww).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).z,(r0.wwww).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).w)).xyz;
// movc r1.xzw, r1.xxxx, r2.xxyz, cb0[238].xxyz
r1.xzw=(uint4((r1.xxxx).x!=0u?(r2.xxyz).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).x,(r1.xxxx).y!=0u?(r2.xxyz).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).y,(r1.xxxx).z!=0u?(r2.xxyz).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).z,(r1.xxxx).w!=0u?(r2.xxyz).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).w)).xzw;
// add r2.xyz, r0.xyzx, r1.xzwx
r2.xyz=(asuint((asfloat(r0.xyzx))+(asfloat(r1.xzwx)))).xyz;
// dp3 r0.w, r2.xyzx, r2.xyzx
r0.w=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).w;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul r2.xyz, r0.wwww, r2.xyzx
r2.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r2.xyzx)))).xyz;
// add r0.w, cb0[224].z, l(0xbf800000)
r0.w=(asuint((float4(_TextureBiasWhenDithering,_TextureBiasWhenDithering,_TextureBiasWhenDithering,_TextureBiasWhenDithering))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// sample_b_indexable(texture2d)(float,float,float,float) r3.xyzw, v10.xyxx, t0.xyzw, s3, r0.w
r3.xyzw=(asuint((_MainTex.SampleBias(sampler_MainTex,(v10.xyxx).xy,(asfloat(r0.wwww)).x)).xyzw)).xyzw;
// sample_b_indexable(texture2d)(float,float,float,float) r4.xyzw, v10.xyxx, t1.xyzw, s4, r0.w
r4.xyzw=(asuint((_LightMapTex.SampleBias(sampler_LightMapTex,(v10.xyxx).xy,(asfloat(r0.wwww)).x)).xyzw)).xyzw;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[200].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2)))*0xffffffffu).w;
// ge r5.xyzw, r4.wwww, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r5.xyzw=(uint4((asfloat(r4.wwww))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r0.w, r0.w, r5.x
r0.w=((r0.wwww)&(r5.xxxx)).w;
// movc r0.w, r0.w, l(0x40000000), l(0x3f800000)
r0.w=(uint4((r0.wwww).x!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.wwww).y!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.wwww).z!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.wwww).w!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[205].w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)))*0xffffffffu).w;
// and r2.w, r5.y, r2.w
r2.w=((r5.yyyy)&(r2.wwww)).w;
// lt r6.xyz, r4.wwww, l(0x3f19999a, 0x3ecccccd, 0x3f4ccccd, 0x00000000)
r6.xyz=(uint4((asfloat(r4.wwww))<(asfloat(uint4(0x3f19999au,0x3ecccccdu,0x3f4ccccdu,0x00000000u))))*0xffffffffu).xyz;
// and r2.w, r2.w, r6.x
r2.w=((r2.wwww)&(r6.xxxx)).w;
// movc r0.w, r2.w, l(0x40400000), r0.w
r0.w=(uint4((r2.wwww).x!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).x:(r0.wwww).x,(r2.wwww).y!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).y:(r0.wwww).y,(r2.wwww).z!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).z:(r0.wwww).z,(r2.wwww).w!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).w:(r0.wwww).w)).w;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[211].w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))*0xffffffffu).w;
// and r2.w, r5.z, r2.w
r2.w=((r5.zzzz)&(r2.wwww)).w;
// and r2.w, r6.y, r2.w
r2.w=((r6.yyyy)&(r2.wwww)).w;
// movc r0.w, r2.w, l(0x40800000), r0.w
r0.w=(uint4((r2.wwww).x!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).x:(r0.wwww).x,(r2.wwww).y!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).y:(r0.wwww).y,(r2.wwww).z!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).z:(r0.wwww).z,(r2.wwww).w!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).w:(r0.wwww).w)).w;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[217].w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))*0xffffffffu).w;
// and r2.w, r5.w, r2.w
r2.w=((r5.wwww)&(r2.wwww)).w;
// and r2.w, r6.z, r2.w
r2.w=((r6.zzzz)&(r2.wwww)).w;
// movc r0.w, r2.w, l(0x40a00000), r0.w
r0.w=(uint4((r2.wwww).x!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).x:(r0.wwww).x,(r2.wwww).y!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).y:(r0.wwww).y,(r2.wwww).z!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).z:(r0.wwww).z,(r2.wwww).w!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).w:(r0.wwww).w)).w;
// eq r6.xyzw, r0.wwww, l(0x40000000, 0x40400000, 0x40800000, 0x40a00000)
r6.xyzw=(uint4((asfloat(r0.wwww))==(asfloat(uint4(0x40000000u,0x40400000u,0x40800000u,0x40a00000u))))*0xffffffffu).xyzw;
// movc r5.yzw, r6.xxxx, cb0[200].yyzw, cb0[173].xxyz
r5.yzw=(uint4((r6.xxxx).x!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).x:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).x,(r6.xxxx).y!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).y:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).y,(r6.xxxx).z!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).z:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).z,(r6.xxxx).w!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).w:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).w)).yzw;
// movc r5.yzw, r6.yyyy, cb0[206].xxyz, r5.yyzw
r5.yzw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).x:(r5.yyzw).x,(r6.yyyy).y!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).y:(r5.yyzw).y,(r6.yyyy).z!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).z:(r5.yyzw).z,(r6.yyyy).w!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).w:(r5.yyzw).w)).yzw;
// movc r5.yzw, r6.zzzz, cb0[212].xxyz, r5.yyzw
r5.yzw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).x:(r5.yyzw).x,(r6.zzzz).y!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).y:(r5.yyzw).y,(r6.zzzz).z!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).z:(r5.yyzw).z,(r6.zzzz).w!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).w:(r5.yyzw).w)).yzw;
// movc r5.yzw, r6.wwww, cb0[218].xxyz, r5.yyzw
r5.yzw=(uint4((r6.wwww).x!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).x:(r5.yyzw).x,(r6.wwww).y!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).y:(r5.yyzw).y,(r6.wwww).z!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).z:(r5.yyzw).z,(r6.wwww).w!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).w:(r5.yyzw).w)).yzw;
// mul r7.xyz, r3.xyzx, r5.yzwy
r7.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r5.yzwy)))).xyz;
// eq r2.w, cb0[176].x, l(0x3f800000)
r2.w=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// lt r4.w, l(0x3c23d70a), r3.w
r4.w=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r3.wwww)))*0xffffffffu).w;
// and r2.w, r2.w, r4.w
r2.w=((r2.wwww)&(r4.wwww)).w;
// and r4.w, r3.w, r2.w
r4.w=((r3.wwww)&(r2.wwww)).w;
// lt r8.xy, l(0x3fc00000, 0x3f800000, 0x00000000, 0x00000000), cb0[164].wwww
r8.xy=(uint4((asfloat(uint4(0x3fc00000u,0x3f800000u,0x00000000u,0x00000000u)))<(float4(_UseInput,_UseInput,_UseInput,_UseInput)))*0xffffffffu).xy;
// add r7.w, cb0[164].w, l(0xbf800000)
r7.w=(asuint((float4(_UseInput,_UseInput,_UseInput,_UseInput))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// eq r7.w, r0.w, r7.w
r7.w=(uint4((asfloat(r0.wwww))==(asfloat(r7.wwww)))*0xffffffffu).w;
// and r8.x, r7.w, r8.x
r8.x=((r7.wwww)&(r8.xxxx)).x;
// lt r8.z, cb0[164].w, l(0x3f000000)
r8.z=(uint4((float4(_UseInput,_UseInput,_UseInput,_UseInput))<(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))*0xffffffffu).z;
// or r8.x, r8.z, r8.x
r8.x=((r8.zzzz)|(r8.xxxx)).x;
// if_nz r8.x
if((r8.xxxx).x!=0u) {
// mad r8.xzw, r4.xxyz, l(0x40000000, 0x00000000, 0x40000000, 0x40000000), l(0xbf800000, 0x00000000, 0xbf800000, 0xbf800000)
r8.xzw=(asuint(mad(asfloat(r4.xxyz),asfloat(uint4(0x40000000u,0x00000000u,0x40000000u,0x40000000u)),asfloat(uint4(0xbf800000u,0x00000000u,0xbf800000u,0xbf800000u))))).xzw;
// dp3 r9.x, r8.xzwx, r8.xzwx
r9.x=(asuint(dot((asfloat(r8.xzwx)).xyz,(asfloat(r8.xzwx)).xyz).xxxx)).x;
// rsq r9.x, r9.x
r9.x=(asuint(rsqrt(asfloat(r9.xxxx)))).x;
// mul r8.xzw, r8.xxzw, r9.xxxx
r8.xzw=(asuint((asfloat(r8.xxzw))*(asfloat(r9.xxxx)))).xzw;
// eq r9.x, cb0[140].y, l(0x3f800000)
r9.x=(uint4((float4(_NormalScale,_NormalScale,_NormalScale,_NormalScale))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// if_nz r9.x
if((r9.xxxx).x!=0u) {
// mov r9.yzw, r8.xxzw
r9.yzw=(r8.xxzw).yzw;
// endif
}
// max r8.w, r8.w, l(0xbf800000)
r8.w=(asuint(max(asfloat(r8.wwww),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// min r8.w, r8.w, l(0x3f800000)
r8.w=(asuint(min(asfloat(r8.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r10.x, |r8.w|, l(0xbe2c9f73), l(0x3fc89afe)
r10.x=(asuint(mad(abs(asfloat(r8.wwww)),asfloat(uint4(0xbe2c9f73u,0xbe2c9f73u,0xbe2c9f73u,0xbe2c9f73u)),asfloat(uint4(0x3fc89afeu,0x3fc89afeu,0x3fc89afeu,0x3fc89afeu))))).x;
// add r10.y, -|r8.w|, l(0x3f800000)
r10.y=(asuint((-(abs(asfloat(r8.wwww))))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// sqrt r10.y, r10.y
r10.y=(asuint(sqrt(asfloat(r10.yyyy)))).y;
// lt r10.z, l(0x00000000), r8.w
r10.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(asfloat(r8.wwww)))*0xffffffffu).z;
// lt r10.w, r8.w, l(0x00000000)
r10.w=(uint4((asfloat(r8.wwww))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// iadd r10.z, -r10.z, r10.w
r10.z=(asuint(asint(asuint(-asint(r10.zzzz)))+asint(r10.wwww))).z;
// itof r10.z, r10.z
r10.z=(asuint(float4(asint(r10.zzzz)))).z;
// mad r10.x, r10.x, r10.y, l(0xbfc90fdb)
r10.x=(asuint(mad(asfloat(r10.xxxx),asfloat(r10.yyyy),asfloat(uint4(0xbfc90fdbu,0xbfc90fdbu,0xbfc90fdbu,0xbfc90fdbu))))).x;
// mad r10.x, r10.z, r10.x, l(0x3fc90fdb)
r10.x=(asuint(mad(asfloat(r10.zzzz),asfloat(r10.xxxx),asfloat(uint4(0x3fc90fdbu,0x3fc90fdbu,0x3fc90fdbu,0x3fc90fdbu))))).x;
// mul r10.x, r10.x, cb0[140].y
r10.x=(asuint((asfloat(r10.xxxx))*(float4(_NormalScale,_NormalScale,_NormalScale,_NormalScale)))).x;
// sincos r10.x, r11.x, r10.x
{ float4 sourceAngle=asfloat(r10.xxxx); float4 sourceSin,sourceCos; sincos(sourceAngle,sourceSin,sourceCos);
r10.x=asuint(sourceSin).x;
r11.x=asuint(sourceCos).x;
}
// mad r8.w, -r8.w, r8.w, l(0x3f800000)
r8.w=(asuint(mad(-(asfloat(r8.wwww)),asfloat(r8.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// sqrt r8.w, r8.w
r8.w=(asuint(sqrt(asfloat(r8.wwww)))).w;
// lt r10.y, l(0x3727c5ac), r8.w
r10.y=(uint4((asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu)))<(asfloat(r8.wwww)))*0xffffffffu).y;
// rcp r8.w, r8.w
r8.w=(asuint(rcp(asfloat(r8.wwww)))).w;
// mul r8.w, r8.w, r10.x
r8.w=(asuint((asfloat(r8.wwww))*(asfloat(r10.xxxx)))).w;
// movc r8.w, r10.y, r8.w, cb0[140].y
r8.w=(uint4((r10.yyyy).x!=0u?(r8.wwww).x:(asuint(float4(_NormalScale,_NormalScale,_NormalScale,_NormalScale))).x,(r10.yyyy).y!=0u?(r8.wwww).y:(asuint(float4(_NormalScale,_NormalScale,_NormalScale,_NormalScale))).y,(r10.yyyy).z!=0u?(r8.wwww).z:(asuint(float4(_NormalScale,_NormalScale,_NormalScale,_NormalScale))).z,(r10.yyyy).w!=0u?(r8.wwww).w:(asuint(float4(_NormalScale,_NormalScale,_NormalScale,_NormalScale))).w)).w;
// mul r10.xy, r8.wwww, r8.xzxx
r10.xy=(asuint((asfloat(r8.wwww))*(asfloat(r8.xzxx)))).xy;
// mov r10.z, r11.x
r10.z=(r11.xxxx).z;
// movc r8.xzw, r9.xxxx, r9.yywz, r10.xxzy
r8.xzw=(uint4((r9.xxxx).x!=0u?(r9.yywz).x:(r10.xxzy).x,(r9.xxxx).y!=0u?(r9.yywz).y:(r10.xxzy).y,(r9.xxxx).z!=0u?(r9.yywz).z:(r10.xxzy).z,(r9.xxxx).w!=0u?(r9.yywz).w:(r10.xxzy).w)).xzw;
// lt r9.x, l(0x3f000000), cb0[161].w
r9.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(_CrystalRotateWithObjectY,_CrystalRotateWithObjectY,_CrystalRotateWithObjectY,_CrystalRotateWithObjectY)))*0xffffffffu).x;
// if_nz r9.x
if((r9.xxxx).x!=0u) {
// dp2 r9.x, cb3[2].xzxx, cb3[2].xzxx
r9.x=(asuint(dot((float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2])).xy,(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2])).xy).xxxx)).x;
// lt r9.y, l(0x2edbe6ff), r9.x
r9.y=(uint4((asfloat(uint4(0x2edbe6ffu,0x2edbe6ffu,0x2edbe6ffu,0x2edbe6ffu)))<(asfloat(r9.xxxx)))*0xffffffffu).y;
// if_nz r9.y
if((r9.yyyy).x!=0u) {
// rsq r9.x, r9.x
r9.x=(asuint(rsqrt(asfloat(r9.xxxx)))).x;
// mul r9.xy, r9.xxxx, cb3[2].zxzz
r9.xy=(asuint((asfloat(r9.xxxx))*(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2])))).xy;
// dp2 r10.x, r8.xwxx, r9.xyxx
r10.x=(asuint(dot((asfloat(r8.xwxx)).xy,(asfloat(r9.xyxx)).xy).xxxx)).x;
// mul r9.x, r8.w, r9.x
r9.x=(asuint((asfloat(r8.wwww))*(asfloat(r9.xxxx)))).x;
// mad r10.y, -r8.x, r9.y, r9.x
r10.y=(asuint(mad(-(asfloat(r8.xxxx)),asfloat(r9.yyyy),asfloat(r9.xxxx)))).y;
// mov r8.xw, r10.xxxy
r8.xw=(r10.xxxy).xw;
// endif
}
// endif
}
// mov r4.xyz, l(0x00000000,0x3f800000,0x3f000000,0x00000000)
r4.xyz=(uint4(0x00000000u,0x3f800000u,0x3f000000u,0x00000000u)).xyz;
// mov r9.x, l(0x3f000000)
r9.x=(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).x;
// else
} else {
// ge r9.y, l(0x3a83126f), cb0[183].x
r9.y=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))>=(float4(_UseLightMapColorAO,_UseLightMapColorAO,_UseLightMapColorAO,_UseLightMapColorAO)))*0xffffffffu).y;
// and r9.y, r9.y, l(0x3f800000)
r9.y=((r9.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).y;
// add r9.z, -r4.y, l(0x3f000000)
r9.z=(asuint((-(asfloat(r4.yyyy)))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// mad r9.x, r9.y, r9.z, r4.y
r9.x=(asuint(mad(asfloat(r9.yyyy),asfloat(r9.zzzz),asfloat(r4.yyyy)))).x;
// mov r8.xzw, v7.xxyz
r8.xzw=(asuint(v7.xxyz)).xzw;
// endif
}
// add r9.x, r9.x, l(0xbf000000)
r9.x=(asuint((asfloat(r9.xxxx))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).x;
// dp2 r9.x, r9.xxxx, |r9.xxxx|
r9.x=(asuint(dot((asfloat(r9.xxxx)).xy,(abs(asfloat(r9.xxxx))).xy).xxxx)).x;
// add r9.x, r9.x, l(0x3f000000)
r9.x=(asuint((asfloat(r9.xxxx))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// ne r9.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[183].y
r9.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseVertexColorAO,_UseVertexColorAO,_UseVertexColorAO,_UseVertexColorAO)))*0xffffffffu).y;
// mul r9.z, r9.x, v1.x
r9.z=(asuint((asfloat(r9.xxxx))*(v1.xxxx))).z;
// movc r9.x, r9.y, r9.z, r9.x
r9.x=(uint4((r9.yyyy).x!=0u?(r9.zzzz).x:(r9.xxxx).x,(r9.yyyy).y!=0u?(r9.zzzz).y:(r9.xxxx).y,(r9.yyyy).z!=0u?(r9.zzzz).z:(r9.xxxx).z,(r9.yyyy).w!=0u?(r9.zzzz).w:(r9.xxxx).w)).x;
// lt r9.y, r9.x, l(0x3d4ccccd)
r9.y=(uint4((asfloat(r9.xxxx))<(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))*0xffffffffu).y;
// lt r9.z, l(0x3f733333), r9.x
r9.z=(uint4((asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u)))<(asfloat(r9.xxxx)))*0xffffffffu).z;
// add r9.x, r9.x, v9.w
r9.x=(asuint((asfloat(r9.xxxx))+(v9.wwww))).x;
// mul r9.x, r9.x, l(0x3f000000)
r9.x=(asuint((asfloat(r9.xxxx))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// movc r9.x, r9.z, l(0x3f800000), r9.x
r9.x=(uint4((r9.zzzz).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r9.xxxx).x,(r9.zzzz).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r9.xxxx).y,(r9.zzzz).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r9.xxxx).z,(r9.zzzz).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r9.xxxx).w)).x;
// movc r9.x, r9.y, l(0x00000000), r9.x
r9.x=(uint4((r9.yyyy).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r9.xxxx).x,(r9.yyyy).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r9.xxxx).y,(r9.yyyy).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r9.xxxx).z,(r9.yyyy).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r9.xxxx).w)).x;
// lt r9.y, r9.x, cb0[183].z
r9.y=(uint4((asfloat(r9.xxxx))<(float4(_LightArea,_LightArea,_LightArea,_LightArea)))*0xffffffffu).y;
// if_nz r9.y
if((r9.yyyy).x!=0u) {
// ne r9.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[186].z
r9.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).y;
// movc r10.x, r6.x, cb0[205].y, cb0[186].w
r10.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).x:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).x,(r6.xxxx).y!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).y:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).y,(r6.xxxx).z!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).z:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).z,(r6.xxxx).w!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).w:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).w)).x;
// movc r10.y, r6.x, cb0[205].z, cb0[187].x
r10.y=(uint4((r6.xxxx).x!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).x:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).x,(r6.xxxx).y!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).y:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).y,(r6.xxxx).z!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).z:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).z,(r6.xxxx).w!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).w:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).w)).y;
// movc r9.zw, r6.yyyy, cb0[211].yyyz, r10.xxxy
r9.zw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).x:(r10.xxxy).x,(r6.yyyy).y!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).y:(r10.xxxy).y,(r6.yyyy).z!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).z:(r10.xxxy).z,(r6.yyyy).w!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).w:(r10.xxxy).w)).zw;
// movc r9.zw, r6.zzzz, cb0[217].yyyz, r9.zzzw
r9.zw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).x:(r9.zzzw).x,(r6.zzzz).y!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).y:(r9.zzzw).y,(r6.zzzz).z!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).z:(r9.zzzw).z,(r6.zzzz).w!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).w:(r9.zzzw).w)).zw;
// movc r9.zw, r6.wwww, cb0[223].yyyz, r9.zzzw
r9.zw=(uint4((r6.wwww).x!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).x:(r9.zzzw).x,(r6.wwww).y!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).y:(r9.zzzw).y,(r6.wwww).z!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).z:(r9.zzzw).z,(r6.wwww).w!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).w:(r9.zzzw).w)).zw;
// add r9.x, -r9.x, cb0[183].z
r9.x=(asuint((-(asfloat(r9.xxxx)))+(float4(_LightArea,_LightArea,_LightArea,_LightArea)))).x;
// div r9.x, r9.x, r9.z
r9.x=(asuint((asfloat(r9.xxxx))/(asfloat(r9.zzzz)))).x;
// ge r9.z, r9.x, l(0x3f800000)
r9.z=(uint4((asfloat(r9.xxxx))>=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).z;
// add r9.x, r9.x, l(0x3c23d70a)
r9.x=(asuint((asfloat(r9.xxxx))+(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).x;
// log r9.x, r9.x
r9.x=(asuint(log2(asfloat(r9.xxxx)))).x;
// mul r9.x, r9.x, r9.w
r9.x=(asuint((asfloat(r9.xxxx))*(asfloat(r9.wwww)))).x;
// exp r9.x, r9.x
r9.x=(asuint(exp2(asfloat(r9.xxxx)))).x;
// min r9.x, r9.x, l(0x3f800000)
r9.x=(asuint(min(asfloat(r9.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r9.x, r9.z, l(0x3f800000), r9.x
r9.x=(uint4((r9.zzzz).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r9.xxxx).x,(r9.zzzz).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r9.xxxx).y,(r9.zzzz).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r9.xxxx).z,(r9.zzzz).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r9.xxxx).w)).x;
// movc r9.x, r9.y, r9.x, l(0x3f800000)
r9.x=(uint4((r9.yyyy).x!=0u?(r9.xxxx).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r9.yyyy).y!=0u?(r9.xxxx).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r9.yyyy).z!=0u?(r9.xxxx).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r9.yyyy).w!=0u?(r9.xxxx).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).x;
// mov r9.y, l(0x00000000)
r9.y=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y;
// else
} else {
// mov r9.xy, l(0x00000000,0x3f800000,0x00000000,0x00000000)
r9.xy=(uint4(0x00000000u,0x3f800000u,0x00000000u,0x00000000u)).xy;
// endif
}
// add r9.y, -r9.y, l(0x3f800000)
r9.y=(asuint((-(asfloat(r9.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// lt r9.z, l(0x3727c5ac), v8.w
r9.z=(uint4((asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu)))<(v8.wwww))*0xffffffffu).z;
// movc r9.y, r9.z, l(0x3f800000), r9.y
r9.y=(uint4((r9.zzzz).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r9.yyyy).x,(r9.zzzz).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r9.yyyy).y,(r9.zzzz).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r9.yyyy).z,(r9.zzzz).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r9.yyyy).w)).y;
// lt r9.z, l(0x3f000000), cb0[238].w
r9.z=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w)))*0xffffffffu).z;
// add r9.w, cb0[2].w, cb0[2].w
r9.w=(asuint((float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w))+(float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w)))).w;
// min r9.w, r9.w, l(0x3f800000)
r9.w=(asuint(min(asfloat(r9.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// movc r9.z, r9.z, r9.w, l(0x3f800000)
r9.z=(uint4((r9.zzzz).x!=0u?(r9.wwww).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r9.zzzz).y!=0u?(r9.wwww).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r9.zzzz).z!=0u?(r9.wwww).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r9.zzzz).w!=0u?(r9.wwww).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).z;
// and r9.w, r5.x, l(0x3f800000)
r9.w=((r5.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).w;
// lt r10.x, l(0x3f666666), r4.x
r10.x=(uint4((asfloat(uint4(0x3f666666u,0x3f666666u,0x3f666666u,0x3f666666u)))<(asfloat(r4.xxxx)))*0xffffffffu).x;
// if_nz r10.x
if((r10.xxxx).x!=0u) {
// mul r10.xyz, v7.yyyy, cb2[15].xyzx
r10.xyz=(asuint((v7.yyyy)*(float4(unity_WorldToCamera[0][1],unity_WorldToCamera[1][1],unity_WorldToCamera[2][1],unity_WorldToCamera[0][1])))).xyz;
// mad r10.xyz, cb2[14].xyzx, v7.xxxx, r10.xyzx
r10.xyz=(asuint(mad(float4(unity_WorldToCamera[0][0],unity_WorldToCamera[1][0],unity_WorldToCamera[2][0],unity_WorldToCamera[0][0]),v7.xxxx,asfloat(r10.xyzx)))).xyz;
// mad r10.xyz, cb2[16].xyzx, v7.zzzz, r10.xyzx
r10.xyz=(asuint(mad(float4(unity_WorldToCamera[0][2],unity_WorldToCamera[1][2],unity_WorldToCamera[2][2],unity_WorldToCamera[0][2]),v7.zzzz,asfloat(r10.xyzx)))).xyz;
// add r10.w, r10.y, cb0[296].z
r10.w=(asuint((asfloat(r10.yyyy))+(float4(_MTSpecularOffset,_MTSpecularOffset,_MTSpecularOffset,_MTSpecularOffset)))).w;
// dp3 r10.y, r10.xzwx, r10.xzwx
r10.y=(asuint(dot((asfloat(r10.xzwx)).xyz,(asfloat(r10.xzwx)).xyz).xxxx)).y;
// rsq r10.y, r10.y
r10.y=(asuint(rsqrt(asfloat(r10.yyyy)))).y;
// mul r10.yz, r10.yyyy, r10.xxwx
r10.yz=(asuint((asfloat(r10.yyyy))*(asfloat(r10.xxwx)))).yz;
// mul r10.x, r10.y, cb0[227].z
r10.x=(asuint((asfloat(r10.yyyy))*(float4(_MTMapTileScale,_MTMapTileScale,_MTMapTileScale,_MTMapTileScale)))).x;
// mad r10.xy, r10.xzxx, l(0x3f000000, 0x3f000000, 0x00000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x00000000, 0x00000000)
r10.xy=(asuint(mad(asfloat(r10.xzxx),asfloat(uint4(0x3f000000u,0x3f000000u,0x00000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x00000000u,0x00000000u))))).xy;
// sample_indexable(texture2d)(float,float,float,float) r10.x, r10.xyxx, t2.xyzw, s5
r10.x=(asuint((_MTMap.Sample(sampler_MTMap,(asfloat(r10.xyxx)).xy)).xyzw)).x;
// mul_sat r10.x, r10.x, cb0[227].y
r10.x=(asuint(saturate((asfloat(r10.xxxx))*(float4(_MTMapBrightness,_MTMapBrightness,_MTMapBrightness,_MTMapBrightness))))).x;
// add r10.yzw, cb0[228].xxyz, -cb0[229].xxyz
r10.yzw=(asuint((float4(_MTMapLightColor.x,_MTMapLightColor.x,_MTMapLightColor.y,_MTMapLightColor.z))+(-(float4(_MTMapDarkColor.x,_MTMapDarkColor.x,_MTMapDarkColor.y,_MTMapDarkColor.z))))).yzw;
// mad r10.xyz, r10.xxxx, r10.yzwy, cb0[229].xyzx
r10.xyz=(asuint(mad(asfloat(r10.xxxx),asfloat(r10.yzwy),float4(_MTMapDarkColor.x,_MTMapDarkColor.y,_MTMapDarkColor.z,_MTMapDarkColor.x)))).xyz;
// mul r10.xyz, r7.xyzx, r10.xyzx
r10.xyz=(asuint((asfloat(r7.xyzx))*(asfloat(r10.xyzx)))).xyz;
// dp3 r10.w, v7.xyzx, r2.xyzx
r10.w=(asuint(dot((v7.xyzx).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).w;
// max r10.w, r10.w, l(0x3a83126f)
r10.w=(asuint(max(asfloat(r10.wwww),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).w;
// log r10.w, r10.w
r10.w=(asuint(log2(asfloat(r10.wwww)))).w;
// mul r10.w, r10.w, cb0[230].w
r10.w=(asuint((asfloat(r10.wwww))*(float4(_MTShininess,_MTShininess,_MTShininess,_MTShininess)))).w;
// exp r10.w, r10.w
r10.w=(asuint(exp2(asfloat(r10.wwww)))).w;
// mul_sat r11.x, r10.w, cb0[231].w
r11.x=(asuint(saturate((asfloat(r10.wwww))*(float4(_MTSpecularScale,_MTSpecularScale,_MTSpecularScale,_MTSpecularScale))))).x;
// mad r12.xyz, r1.xzwx, l(0xbf800000, 0x3f800000, 0xbf800000, 0x00000000), r0.xyzx
r12.xyz=(asuint(mad(asfloat(r1.xzwx),asfloat(uint4(0xbf800000u,0x3f800000u,0xbf800000u,0x00000000u)),asfloat(r0.xyzx)))).xyz;
// dp3 r10.w, r12.xyzx, r12.xyzx
r10.w=(asuint(dot((asfloat(r12.xyzx)).xyz,(asfloat(r12.xyzx)).xyz).xxxx)).w;
// rsq r10.w, r10.w
r10.w=(asuint(rsqrt(asfloat(r10.wwww)))).w;
// mul r12.xyz, r10.wwww, r12.xyzx
r12.xyz=(asuint((asfloat(r10.wwww))*(asfloat(r12.xyzx)))).xyz;
// dp3 r10.w, v7.xyzx, r12.xyzx
r10.w=(asuint(dot((v7.xyzx).xyz,(asfloat(r12.xyzx)).xyz).xxxx)).w;
// max r10.w, r10.w, l(0x3a83126f)
r10.w=(asuint(max(asfloat(r10.wwww),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).w;
// lt r11.z, cb0[232].z, r11.x
r11.z=(uint4((float4(_MTSharpLayerOffset,_MTSharpLayerOffset,_MTSharpLayerOffset,_MTSharpLayerOffset))<(asfloat(r11.xxxx)))*0xffffffffu).z;
// ne r11.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[232].y
r11.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_MTUseSpecularRamp,_MTUseSpecularRamp,_MTUseSpecularRamp,_MTUseSpecularRamp)))*0xffffffffu).w;
// mov r11.y, l(0x3f000000)
r11.y=(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).y;
// sample_indexable(texture2d)(float,float,float,float) r12.xyz, r11.xyxx, t3.xyzw, s6
r12.xyz=(asuint((_MTSpecularRamp.Sample(sampler_MTSpecularRamp,(asfloat(r11.xyxx)).xy)).xyzw)).xyz;
// mul r12.xyz, r4.zzzz, r12.xyzx
r12.xyz=(asuint((asfloat(r4.zzzz))*(asfloat(r12.xyzx)))).xyz;
// mul r13.xyz, r11.xxxx, cb0[231].xyzx
r13.xyz=(asuint((asfloat(r11.xxxx))*(float4(_MTSpecularColor.x,_MTSpecularColor.y,_MTSpecularColor.z,_MTSpecularColor.x)))).xyz;
// mul r13.xyz, r4.zzzz, r13.xyzx
r13.xyz=(asuint((asfloat(r4.zzzz))*(asfloat(r13.xyzx)))).xyz;
// movc r11.xyw, r11.wwww, r12.xyxz, r13.xyxz
r11.xyw=(uint4((r11.wwww).x!=0u?(r12.xyxz).x:(r13.xyxz).x,(r11.wwww).y!=0u?(r12.xyxz).y:(r13.xyxz).y,(r11.wwww).z!=0u?(r12.xyxz).z:(r13.xyxz).z,(r11.wwww).w!=0u?(r12.xyxz).w:(r13.xyxz).w)).xyw;
// movc r11.xyz, r11.zzzz, cb0[233].xyzx, r11.xywx
r11.xyz=(uint4((r11.zzzz).x!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).x:(r11.xywx).x,(r11.zzzz).y!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).y:(r11.xywx).y,(r11.zzzz).z!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).z:(r11.xywx).z,(r11.zzzz).w!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).w:(r11.xywx).w)).xyz;
// mul r11.w, cb0[230].w, l(0x41200000)
r11.w=(asuint((float4(_MTShininess,_MTShininess,_MTShininess,_MTShininess))*(asfloat(uint4(0x41200000u,0x41200000u,0x41200000u,0x41200000u))))).w;
// log r10.w, r10.w
r10.w=(asuint(log2(asfloat(r10.wwww)))).w;
// mul r10.w, r10.w, r11.w
r10.w=(asuint((asfloat(r10.wwww))*(asfloat(r11.wwww)))).w;
// exp r10.w, r10.w
r10.w=(asuint(exp2(asfloat(r10.wwww)))).w;
// min r10.w, r10.w, l(0x3f800000)
r10.w=(asuint(min(asfloat(r10.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mul r10.w, r10.w, cb0[296].w
r10.w=(asuint((asfloat(r10.wwww))*(float4(_MTSpecularShadowScale,_MTSpecularShadowScale,_MTSpecularShadowScale,_MTSpecularShadowScale)))).w;
// mad r11.xyz, r10.wwww, r4.zzzz, r11.xyzx
r11.xyz=(asuint(mad(asfloat(r10.wwww),asfloat(r4.zzzz),asfloat(r11.xyzx)))).xyz;
// add r10.w, cb0[232].x, l(0xbf800000)
r10.w=(asuint((float4(_MTSpecularAttenInShadow,_MTSpecularAttenInShadow,_MTSpecularAttenInShadow,_MTSpecularAttenInShadow))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// mad r10.w, v8.w, r10.w, l(0x3f800000)
r10.w=(asuint(mad(v8.wwww,asfloat(r10.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mul r11.xyz, r10.wwww, r11.xyzx
r11.xyz=(asuint((asfloat(r10.wwww))*(asfloat(r11.xyzx)))).xyz;
// ne r10.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[186].z
r10.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).w;
// add r12.xyz, cb0[230].xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r12.xyz=(asuint((float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r12.xyz, r9.xxxx, r12.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r12.xyz=(asuint(mad(asfloat(r9.xxxx),asfloat(r12.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r12.xyz, r10.wwww, r12.xyzx, cb0[230].xyzx
r12.xyz=(uint4((r10.wwww).x!=0u?(r12.xyzx).x:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).x,(r10.wwww).y!=0u?(r12.xyzx).y:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).y,(r10.wwww).z!=0u?(r12.xyzx).z:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).z,(r10.wwww).w!=0u?(r12.xyzx).w:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).w)).xyz;
// mul r13.xyz, r10.xyzx, r12.xyzx
r13.xyz=(asuint((asfloat(r10.xyzx))*(asfloat(r12.xyzx)))).xyz;
// ne r10.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r9.y
r10.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r9.yyyy)))*0xffffffffu).w;
// movc r12.xyz, r10.wwww, r12.xyzx, cb0[235].xxxx
r12.xyz=(uint4((r10.wwww).x!=0u?(r12.xyzx).x:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).x,(r10.wwww).y!=0u?(r12.xyzx).y:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).y,(r10.wwww).z!=0u?(r12.xyzx).z:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).z,(r10.wwww).w!=0u?(r12.xyzx).w:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).w)).xyz;
// mul r14.xyz, r10.xyzx, r12.xyzx
r14.xyz=(asuint((asfloat(r10.xyzx))*(asfloat(r12.xyzx)))).xyz;
// lt r10.w, r9.z, l(0x3f800000)
r10.w=(uint4((asfloat(r9.zzzz))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// mad r10.xyz, r10.xyzx, r12.xyzx, -r13.xyzx
r10.xyz=(asuint(mad(asfloat(r10.xyzx),asfloat(r12.xyzx),-(asfloat(r13.xyzx))))).xyz;
// mad r10.xyz, r9.zzzz, r10.xyzx, r13.xyzx
r10.xyz=(asuint(mad(asfloat(r9.zzzz),asfloat(r10.xyzx),asfloat(r13.xyzx)))).xyz;
// movc r10.xyz, r10.wwww, r10.xyzx, r14.xyzx
r10.xyz=(uint4((r10.wwww).x!=0u?(r10.xyzx).x:(r14.xyzx).x,(r10.wwww).y!=0u?(r10.xyzx).y:(r14.xyzx).y,(r10.wwww).z!=0u?(r10.xyzx).z:(r14.xyzx).z,(r10.wwww).w!=0u?(r10.xyzx).w:(r14.xyzx).w)).xyz;
// mul r11.xyz, r11.xyzx, cb0[235].xxxx
r11.xyz=(asuint((asfloat(r11.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// else
} else {
// eq r10.w, r0.w, l(0x3f800000)
r10.w=(uint4((asfloat(r0.wwww))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// if_nz r10.w
if((r10.wwww).x!=0u) {
// ne r11.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[184].w
r11.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).w;
// add r12.xyz, cb0[184].xyzx, -cb0[185].xyzx
r12.xyz=(asuint((float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))+(-(float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x))))).xyz;
// mad r12.xyz, cb0[236].wwww, r12.xyzx, cb0[185].xyzx
r12.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r12.xyzx),float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x)))).xyz;
// movc r12.xyz, r11.wwww, r12.xyzx, cb0[184].xyzx
r12.xyz=(uint4((r11.wwww).x!=0u?(r12.xyzx).x:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).x,(r11.wwww).y!=0u?(r12.xyzx).y:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).y,(r11.wwww).z!=0u?(r12.xyzx).z:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).z,(r11.wwww).w!=0u?(r12.xyzx).w:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).w)).xyz;
// else
} else {
// if_nz r6.x
if((r6.xxxx).x!=0u) {
// ne r11.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[184].w
r11.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).w;
// add r14.xyz, cb0[202].xyzx, -cb0[203].xyzx
r14.xyz=(asuint((float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))+(-(float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x))))).xyz;
// mad r14.xyz, cb0[236].wwww, r14.xyzx, cb0[203].xyzx
r14.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r14.xyzx),float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x)))).xyz;
// movc r12.xyz, r11.wwww, r14.xyzx, cb0[202].xyzx
r12.xyz=(uint4((r11.wwww).x!=0u?(r14.xyzx).x:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).x,(r11.wwww).y!=0u?(r14.xyzx).y:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).y,(r11.wwww).z!=0u?(r14.xyzx).z:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).z,(r11.wwww).w!=0u?(r14.xyzx).w:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).w)).xyz;
// else
} else {
// ne r11.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[184].w
r11.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).w;
// add r14.xyz, cb0[208].xyzx, -cb0[209].xyzx
r14.xyz=(asuint((float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))+(-(float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x))))).xyz;
// mad r14.xyz, cb0[236].wwww, r14.xyzx, cb0[209].xyzx
r14.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r14.xyzx),float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x)))).xyz;
// movc r14.xyz, r11.wwww, r14.xyzx, cb0[208].xyzx
r14.xyz=(uint4((r11.wwww).x!=0u?(r14.xyzx).x:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).x,(r11.wwww).y!=0u?(r14.xyzx).y:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).y,(r11.wwww).z!=0u?(r14.xyzx).z:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).z,(r11.wwww).w!=0u?(r14.xyzx).w:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).w)).xyz;
// add r15.xyz, cb0[214].xyzx, -cb0[215].xyzx
r15.xyz=(asuint((float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))+(-(float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x))))).xyz;
// mad r15.xyz, cb0[236].wwww, r15.xyzx, cb0[215].xyzx
r15.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r15.xyzx),float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x)))).xyz;
// movc r15.xyz, r11.wwww, r15.xyzx, cb0[214].xyzx
r15.xyz=(uint4((r11.wwww).x!=0u?(r15.xyzx).x:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).x,(r11.wwww).y!=0u?(r15.xyzx).y:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).y,(r11.wwww).z!=0u?(r15.xyzx).z:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).z,(r11.wwww).w!=0u?(r15.xyzx).w:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).w)).xyz;
// add r16.xyz, cb0[220].xyzx, -cb0[221].xyzx
r16.xyz=(asuint((float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))+(-(float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x))))).xyz;
// mad r16.xyz, cb0[236].wwww, r16.xyzx, cb0[221].xyzx
r16.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r16.xyzx),float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x)))).xyz;
// movc r16.xyz, r11.wwww, r16.xyzx, cb0[220].xyzx
r16.xyz=(uint4((r11.wwww).x!=0u?(r16.xyzx).x:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).x,(r11.wwww).y!=0u?(r16.xyzx).y:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).y,(r11.wwww).z!=0u?(r16.xyzx).z:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).z,(r11.wwww).w!=0u?(r16.xyzx).w:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).w)).xyz;
// movc r15.xyz, r6.zzzz, r15.xyzx, r16.xyzx
r15.xyz=(uint4((r6.zzzz).x!=0u?(r15.xyzx).x:(r16.xyzx).x,(r6.zzzz).y!=0u?(r15.xyzx).y:(r16.xyzx).y,(r6.zzzz).z!=0u?(r15.xyzx).z:(r16.xyzx).z,(r6.zzzz).w!=0u?(r15.xyzx).w:(r16.xyzx).w)).xyz;
// movc r12.xyz, r6.yyyy, r14.xyzx, r15.xyzx
r12.xyz=(uint4((r6.yyyy).x!=0u?(r14.xyzx).x:(r15.xyzx).x,(r6.yyyy).y!=0u?(r14.xyzx).y:(r15.xyzx).y,(r6.yyyy).z!=0u?(r14.xyzx).z:(r15.xyzx).z,(r6.yyyy).w!=0u?(r14.xyzx).w:(r15.xyzx).w)).xyz;
// endif
}
// endif
}
// lt r11.w, r9.z, l(0x3f800000)
r11.w=(uint4((asfloat(r9.zzzz))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// and r14.xyz, r12.xyzx, r11.wwww
r14.xyz=((r12.xyzx)&(r11.wwww)).xyz;
// ne r12.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[186].z
r12.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).w;
// ne r13.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v8.w
r13.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v8.wwww))*0xffffffffu).w;
// not r13.w, r13.w
r13.w=(~(r13.wwww)).w;
// and r12.w, r12.w, r13.w
r12.w=((r12.wwww)&(r13.wwww)).w;
// add r15.xyz, r12.xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r15.xyz=(asuint((asfloat(r12.xyzx))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r15.xyz, r9.xxxx, r15.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r15.xyz=(asuint(mad(asfloat(r9.xxxx),asfloat(r15.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r15.xyz, r12.wwww, r15.xyzx, r12.xyzx
r15.xyz=(uint4((r12.wwww).x!=0u?(r15.xyzx).x:(r12.xyzx).x,(r12.wwww).y!=0u?(r15.xyzx).y:(r12.xyzx).y,(r12.wwww).z!=0u?(r15.xyzx).z:(r12.xyzx).z,(r12.wwww).w!=0u?(r15.xyzx).w:(r12.xyzx).w)).xyz;
// mul r13.xyz, r7.xyzx, r12.xyzx
r13.xyz=(asuint((asfloat(r7.xyzx))*(asfloat(r12.xyzx)))).xyz;
// ne r9.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r9.y
r9.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r9.yyyy)))*0xffffffffu).x;
// mul r12.xyz, r7.xyzx, r15.xyzx
r12.xyz=(asuint((asfloat(r7.xyzx))*(asfloat(r15.xyzx)))).xyz;
// mul r15.xyz, r7.xyzx, cb0[235].xxxx
r15.xyz=(asuint((asfloat(r7.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// movc r12.xyz, r9.xxxx, r12.xyzx, r15.xyzx
r12.xyz=(uint4((r9.xxxx).x!=0u?(r12.xyzx).x:(r15.xyzx).x,(r9.xxxx).y!=0u?(r12.xyzx).y:(r15.xyzx).y,(r9.xxxx).z!=0u?(r12.xyzx).z:(r15.xyzx).z,(r9.xxxx).w!=0u?(r12.xyzx).w:(r15.xyzx).w)).xyz;
// mul r15.xyz, r7.xyzx, r14.xyzx
r15.xyz=(asuint((asfloat(r7.xyzx))*(asfloat(r14.xyzx)))).xyz;
// mad r14.xyz, -r7.xyzx, r14.xyzx, r12.xyzx
r14.xyz=(asuint(mad(-(asfloat(r7.xyzx)),asfloat(r14.xyzx),asfloat(r12.xyzx)))).xyz;
// mad r14.xyz, r9.zzzz, r14.xyzx, r15.xyzx
r14.xyz=(asuint(mad(asfloat(r9.zzzz),asfloat(r14.xyzx),asfloat(r15.xyzx)))).xyz;
// movc r10.xyz, r11.wwww, r14.xyzx, r12.xyzx
r10.xyz=(uint4((r11.wwww).x!=0u?(r14.xyzx).x:(r12.xyzx).x,(r11.wwww).y!=0u?(r14.xyzx).y:(r12.xyzx).y,(r11.wwww).z!=0u?(r14.xyzx).z:(r12.xyzx).z,(r11.wwww).w!=0u?(r14.xyzx).w:(r12.xyzx).w)).xyz;
// movc r9.x, r6.z, cb0[215].w, cb0[221].w
r9.x=(uint4((r6.zzzz).x!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).x:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).x,(r6.zzzz).y!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).y:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).y,(r6.zzzz).z!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).z:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).z,(r6.zzzz).w!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).w:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).w)).x;
// movc r9.y, r6.z, cb0[217].x, cb0[223].x
r9.y=(uint4((r6.zzzz).x!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).x:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).x,(r6.zzzz).y!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).y:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).y,(r6.zzzz).z!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).z:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).z,(r6.zzzz).w!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).w:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).w)).y;
// movc r12.xyzw, r6.zzzz, cb0[216].xyzw, cb0[222].xyzw
r12.xyzw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).x:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).x,(r6.zzzz).y!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).y:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).y,(r6.zzzz).z!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).z:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).z,(r6.zzzz).w!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).w:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).w)).xyzw;
// movc r9.x, r6.y, cb0[209].w, r9.x
r9.x=(uint4((r6.yyyy).x!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).x:(r9.xxxx).x,(r6.yyyy).y!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).y:(r9.xxxx).y,(r6.yyyy).z!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).z:(r9.xxxx).z,(r6.yyyy).w!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).w:(r9.xxxx).w)).x;
// movc r9.y, r6.y, cb0[211].x, r9.y
r9.y=(uint4((r6.yyyy).x!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).x:(r9.yyyy).x,(r6.yyyy).y!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).y:(r9.yyyy).y,(r6.yyyy).z!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).z:(r9.yyyy).z,(r6.yyyy).w!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).w:(r9.yyyy).w)).y;
// movc r12.xyzw, r6.yyyy, cb0[210].xyzw, r12.xyzw
r12.xyzw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).x:(r12.xyzw).x,(r6.yyyy).y!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).y:(r12.xyzw).y,(r6.yyyy).z!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).z:(r12.xyzw).z,(r6.yyyy).w!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).w:(r12.xyzw).w)).xyzw;
// movc r14.x, r6.x, cb0[203].w, r9.x
r14.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).x:(r9.xxxx).x,(r6.xxxx).y!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).y:(r9.xxxx).y,(r6.xxxx).z!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).z:(r9.xxxx).z,(r6.xxxx).w!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).w:(r9.xxxx).w)).x;
// movc r14.y, r6.x, cb0[204].x, r12.x
r14.y=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).x:(r12.xxxx).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).y:(r12.xxxx).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).z:(r12.xxxx).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).w:(r12.xxxx).w)).y;
// movc r9.x, r6.x, cb0[205].x, r9.y
r9.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).x:(r9.yyyy).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).y:(r9.yyyy).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).z:(r9.yyyy).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).w:(r9.yyyy).w)).x;
// movc r12.xyz, r6.xxxx, cb0[204].yzwy, r12.yzwy
r12.xyz=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).x:(r12.yzwy).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).y:(r12.yzwy).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).z:(r12.yzwy).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).w:(r12.yzwy).w)).xyz;
// movc r12.xyz, r10.wwww, cb0[187].yzwy, r12.xyzx
r12.xyz=(uint4((r10.wwww).x!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).x:(r12.xyzx).x,(r10.wwww).y!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).y:(r12.xyzx).y,(r10.wwww).z!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).z:(r12.xyzx).z,(r10.wwww).w!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).w:(r12.xyzx).w)).xyz;
// movc r14.xy, r10.wwww, cb0[189].xyxx, r14.xyxx
r14.xy=(uint4((r10.wwww).x!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).x:(r14.xyxx).x,(r10.wwww).y!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).y:(r14.xyxx).y,(r10.wwww).z!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).z:(r14.xyxx).z,(r10.wwww).w!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).w:(r14.xyxx).w)).xy;
// movc r9.x, r10.w, cb0[188].w, r9.x
r9.x=(uint4((r10.wwww).x!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).x:(r9.xxxx).x,(r10.wwww).y!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).y:(r9.xxxx).y,(r10.wwww).z!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).z:(r9.xxxx).z,(r10.wwww).w!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).w:(r9.xxxx).w)).x;
// dp3 r9.y, v7.xyzx, r2.xyzx
r9.y=(asuint(dot((v7.xyzx).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).y;
// max r9.y, r9.y, l(0x38d1b717)
r9.y=(asuint(max(asfloat(r9.yyyy),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).y;
// log r9.y, r9.y
r9.y=(asuint(log2(asfloat(r9.yyyy)))).y;
// mul r9.y, r9.y, r14.x
r9.y=(asuint((asfloat(r9.yyyy))*(asfloat(r14.xxxx)))).y;
// exp r9.y, r9.y
r9.y=(asuint(exp2(asfloat(r9.yyyy)))).y;
// add r10.w, -r4.z, l(0x3f800000)
r10.w=(asuint((-(asfloat(r4.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// lt r9.y, r10.w, r9.y
r9.y=(uint4((asfloat(r10.wwww))<(asfloat(r9.yyyy)))*0xffffffffu).y;
// mul r12.xyz, r12.xyzx, r14.yyyy
r12.xyz=(asuint((asfloat(r12.xyzx))*(asfloat(r14.yyyy)))).xyz;
// mul r12.xyz, r4.xxxx, r12.xyzx
r12.xyz=(asuint((asfloat(r4.xxxx))*(asfloat(r12.xyzx)))).xyz;
// mad r14.xyz, r3.xyzx, r5.yzwy, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r14.xyz=(asuint(mad(asfloat(r3.xyzx),asfloat(r5.yzwy),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r14.xyz, r9.xxxx, r14.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r14.xyz=(asuint(mad(asfloat(r9.xxxx),asfloat(r14.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mul r12.xyz, r12.xyzx, r14.xyzx
r12.xyz=(asuint((asfloat(r12.xyzx))*(asfloat(r14.xyzx)))).xyz;
// mov r12.w, l(0x3f800000)
r12.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// and r12.xyzw, r9.yyyy, r12.xyzw
r12.xyzw=((r9.yyyy)&(r12.xyzw)).xyzw;
// mul r12.xyz, r12.xyzx, cb0[235].xxxx
r12.xyz=(asuint((asfloat(r12.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// mul r11.xyz, r12.wwww, r12.xyzx
r11.xyz=(asuint((asfloat(r12.wwww))*(asfloat(r12.xyzx)))).xyz;
// endif
}
// dp3 r0.x, v7.xyzx, r0.xyzx
r0.x=(asuint(dot((v7.xyzx).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).x;
// add r0.y, -r0.x, l(0x3f800000)
r0.y=(asuint((-(asfloat(r0.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// max r0.y, r0.y, l(0x38d1b717)
r0.y=(asuint(max(asfloat(r0.yyyy),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).y;
// mul r0.z, r0.y, r0.y
r0.z=(asuint((asfloat(r0.yyyy))*(asfloat(r0.yyyy)))).z;
// mul r0.y, r0.z, r0.y
r0.y=(asuint((asfloat(r0.zzzz))*(asfloat(r0.yyyy)))).y;
// mad r9.xy, v10.zwzz, cb0[265].xyxx, cb0[265].zwzz
r9.xy=(asuint(mad(v10.zwzz,float4(_WeaponPatternTex_ST.x,_WeaponPatternTex_ST.y,_WeaponPatternTex_ST.x,_WeaponPatternTex_ST.x),float4(_WeaponPatternTex_ST.z,_WeaponPatternTex_ST.w,_WeaponPatternTex_ST.z,_WeaponPatternTex_ST.z)))).xy;
// mul r0.z, cb0[266].x, cb1[0].y
r0.z=(asuint((float4(_Pattern_Speed,_Pattern_Speed,_Pattern_Speed,_Pattern_Speed))*(float4(_Time.y,_Time.y,_Time.y,_Time.y)))).z;
// frc r0.z, r0.z
r0.z=(asuint(frac(asfloat(r0.zzzz)))).z;
// add r9.xy, r0.zzzz, r9.xyxx
r9.xy=(asuint((asfloat(r0.zzzz))+(asfloat(r9.xyxx)))).xy;
// sample_indexable(texture2d)(float,float,float,float) r0.z, r9.xyxx, t4.yzxw, s7
r0.z=(asuint((_WeaponPatternTex.Sample(sampler_WeaponPatternTex,(asfloat(r9.xyxx)).xy)).yzxw)).z;
// add r4.x, cb0[266].y, l(0xbe800000)
r4.x=(asuint((float4(_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue))+(asfloat(uint4(0xbe800000u,0xbe800000u,0xbe800000u,0xbe800000u))))).x;
// mul r4.x, r4.x, l(0x40c8f5c3)
r4.x=(asuint((asfloat(r4.xxxx))*(asfloat(uint4(0x40c8f5c3u,0x40c8f5c3u,0x40c8f5c3u,0x40c8f5c3u))))).x;
// sincos r4.x, null, r4.x
{ float4 sourceAngle=asfloat(r4.xxxx); float4 sourceSin,sourceCos; sincos(sourceAngle,sourceSin,sourceCos);
r4.x=asuint(sourceSin).x;
}
// add r4.x, r4.x, l(0x3f800000)
r4.x=(asuint((asfloat(r4.xxxx))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mul r4.x, r4.x, l(0x3f000000)
r4.x=(asuint((asfloat(r4.xxxx))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// mad r0.y, r0.y, l(0x3f8ccccd), r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(uint4(0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu)),asfloat(r0.zzzz)))).y;
// ne r0.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[266].z
r0.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DissolveDirection_Toggle,_DissolveDirection_Toggle,_DissolveDirection_Toggle,_DissolveDirection_Toggle)))*0xffffffffu).z;
// add r9.x, -v10.w, l(0x3f800000)
r9.x=(asuint((-(v10.wwww))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r0.z, r0.z, r9.x, v10.w
r0.z=(uint4((r0.zzzz).x!=0u?(r9.xxxx).x:(asuint(v10.wwww)).x,(r0.zzzz).y!=0u?(r9.xxxx).y:(asuint(v10.wwww)).y,(r0.zzzz).z!=0u?(r9.xxxx).z:(asuint(v10.wwww)).z,(r0.zzzz).w!=0u?(r9.xxxx).w:(asuint(v10.wwww)).w)).z;
// mad r0.z, cb0[266].y, l(0x40066666), r0.z
r0.z=(asuint(mad(float4(_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue),asfloat(uint4(0x40066666u,0x40066666u,0x40066666u,0x40066666u)),asfloat(r0.zzzz)))).z;
// add r9.y, r0.z, l(0xbf800000)
r9.y=(asuint((asfloat(r0.zzzz))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).y;
// mov r9.x, v10.z
r9.x=(asuint(v10.zzzz)).x;
// sample_indexable(texture2d)(float,float,float,float) r9.xy, r9.xyxx, t5.xyzw, s8
r9.xy=(asuint((_WeaponDissolveTex.Sample(sampler_WeaponDissolveTex,(asfloat(r9.xyxx)).xy)).xyzw)).xy;
// mul r0.z, r9.y, l(0x40400000)
r0.z=(asuint((asfloat(r9.yyyy))*(asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mad r0.y, r0.y, r4.x, r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r4.xxxx),asfloat(r0.zzzz)))).y;
// mov_sat r0.x, r0.x
r0.x=(asuint(saturate(asfloat(r0.xxxx)))).x;
// add r0.x, -r0.x, l(0x3f800000)
r0.x=(asuint((-(asfloat(r0.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// max r0.x, r0.x, l(0x38d1b717)
r0.x=(asuint(max(asfloat(r0.xxxx),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).x;
// log r0.x, r0.x
r0.x=(asuint(log2(asfloat(r0.xxxx)))).x;
// mul r0.z, r0.x, cb0[274].y
r0.z=(asuint((asfloat(r0.xxxx))*(float4(_SkillEmisssionPower,_SkillEmisssionPower,_SkillEmisssionPower,_SkillEmisssionPower)))).z;
// exp r0.z, r0.z
r0.z=(asuint(exp2(asfloat(r0.zzzz)))).z;
// mul r12.xyz, r0.zzzz, cb0[275].xyzx
r12.xyz=(asuint((asfloat(r0.zzzz))*(float4(_SkillEmisssionColor.x,_SkillEmisssionColor.y,_SkillEmisssionColor.z,_SkillEmisssionColor.x)))).xyz;
// mul r12.xyz, r12.xyzx, cb0[276].xxxx
r12.xyz=(asuint((asfloat(r12.xyzx))*(float4(_SkillEmissionScaler,_SkillEmissionScaler,_SkillEmissionScaler,_SkillEmissionScaler)))).xyz;
// ne r0.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[274].x
r0.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EmissionMaskID2,_EmissionMaskID2,_EmissionMaskID2,_EmissionMaskID2)))*0xffffffffu).z;
// mul r14.xyz, r9.wwww, r12.xyzx
r14.xyz=(asuint((asfloat(r9.wwww))*(asfloat(r12.xyzx)))).xyz;
// movc r12.xyz, r0.zzzz, r14.xyzx, r12.xyzx
r12.xyz=(uint4((r0.zzzz).x!=0u?(r14.xyzx).x:(r12.xyzx).x,(r0.zzzz).y!=0u?(r14.xyzx).y:(r12.xyzx).y,(r0.zzzz).z!=0u?(r14.xyzx).z:(r12.xyzx).z,(r0.zzzz).w!=0u?(r14.xyzx).w:(r12.xyzx).w)).xyz;
// mad r12.xyz, r0.yyyy, cb0[264].xyzx, r12.xyzx
r12.xyz=(asuint(mad(asfloat(r0.yyyy),float4(_WeaponPatternColor.x,_WeaponPatternColor.y,_WeaponPatternColor.z,_WeaponPatternColor.x),asfloat(r12.xyzx)))).xyz;
// add r10.xyz, r10.xyzx, r12.xyzx
r10.xyz=(asuint((asfloat(r10.xyzx))+(asfloat(r12.xyzx)))).xyz;
// dp3 r0.y, cb0[294].xyzx, cb0[294].xyzx
r0.y=(asuint(dot((float4(_NbrBaseColor.x,_NbrBaseColor.y,_NbrBaseColor.z,_NbrBaseColor.x)).xyz,(float4(_NbrBaseColor.x,_NbrBaseColor.y,_NbrBaseColor.z,_NbrBaseColor.x)).xyz).xxxx)).y;
// sqrt r0.y, r0.y
r0.y=(asuint(sqrt(asfloat(r0.yyyy)))).y;
// mad r3.xyz, -r3.xyzx, r5.yzwy, cb0[294].xyzx
r3.xyz=(asuint(mad(-(asfloat(r3.xyzx)),asfloat(r5.yzwy),float4(_NbrBaseColor.x,_NbrBaseColor.y,_NbrBaseColor.z,_NbrBaseColor.x)))).xyz;
// mad r3.xyz, r0.yyyy, r3.xyzx, r7.xyzx
r3.xyz=(asuint(mad(asfloat(r0.yyyy),asfloat(r3.xyzx),asfloat(r7.xyzx)))).xyz;
// mul r0.y, r4.z, cb0[295].x
r0.y=(asuint((asfloat(r4.zzzz))*(float4(_NbrRoughness,_NbrRoughness,_NbrRoughness,_NbrRoughness)))).y;
// dp3_sat r0.z, v7.xyzx, r2.xyzx
r0.z=(asuint(saturate(dot((v7.xyzx).xyz,(asfloat(r2.xyzx)).xyz).xxxx))).z;
// mul r0.y, r0.y, r0.y
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.yyyy)))).y;
// mad r2.x, r0.z, r0.y, -r0.z
r2.x=(asuint(mad(asfloat(r0.zzzz),asfloat(r0.yyyy),-(asfloat(r0.zzzz))))).x;
// mad r0.z, r2.x, r0.z, l(0x3f800000)
r0.z=(asuint(mad(asfloat(r2.xxxx),asfloat(r0.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// mul r0.z, r0.z, r0.z
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(r0.zzzz)))).z;
// ne r2.x, r0.z, r0.y
r2.x=(uint4((asfloat(r0.zzzz))!=(asfloat(r0.yyyy)))*0xffffffffu).x;
// div r0.y, r0.y, r0.z
r0.y=(asuint((asfloat(r0.yyyy))/(asfloat(r0.zzzz)))).y;
// mul r0.y, r0.y, l(0x3ea2f983)
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u))))).y;
// movc r0.y, r2.x, r0.y, l(0x3ea2f983)
r0.y=(uint4((r2.xxxx).x!=0u?(r0.yyyy).x:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).x,(r2.xxxx).y!=0u?(r0.yyyy).y:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).y,(r2.xxxx).z!=0u?(r0.yyyy).z:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).z,(r2.xxxx).w!=0u?(r0.yyyy).w:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).w)).y;
// mul r2.xyz, r3.xyzx, r0.yyyy
r2.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r0.yyyy)))).xyz;
// mul r2.xyz, r2.xyzx, cb0[295].yyyy
r2.xyz=(asuint((asfloat(r2.xyzx))*(float4(_NbrScale,_NbrScale,_NbrScale,_NbrScale)))).xyz;
// mul r2.xyz, r2.xyzx, l(0x40490fdb, 0x40490fdb, 0x40490fdb, 0x00000000)
r2.xyz=(asuint((asfloat(r2.xyzx))*(asfloat(uint4(0x40490fdbu,0x40490fdbu,0x40490fdbu,0x00000000u))))).xyz;
// mul r0.yz, v7.yyyy, cb2[15].xxyx
r0.yz=(asuint((v7.yyyy)*(float4(unity_WorldToCamera[0][1],unity_WorldToCamera[0][1],unity_WorldToCamera[1][1],unity_WorldToCamera[0][1])))).yz;
// mad r0.yz, cb2[14].xxyx, v7.xxxx, r0.yyzy
r0.yz=(asuint(mad(float4(unity_WorldToCamera[0][0],unity_WorldToCamera[0][0],unity_WorldToCamera[1][0],unity_WorldToCamera[0][0]),v7.xxxx,asfloat(r0.yyzy)))).yz;
// mad r3.yz, cb2[16].xxyx, v7.zzzz, r0.yyzy
r3.yz=(asuint(mad(float4(unity_WorldToCamera[0][2],unity_WorldToCamera[0][2],unity_WorldToCamera[1][2],unity_WorldToCamera[0][2]),v7.zzzz,asfloat(r0.yyzy)))).yz;
// mul r3.x, r3.y, cb0[295].w
r3.x=(asuint((asfloat(r3.yyyy))*(float4(_NbrRefTiling,_NbrRefTiling,_NbrRefTiling,_NbrRefTiling)))).x;
// mad r0.yz, r3.xxzx, l(0x00000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x00000000, 0x3f000000, 0x3f000000, 0x00000000)
r0.yz=(asuint(mad(asfloat(r3.xxzx),asfloat(uint4(0x00000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x00000000u,0x3f000000u,0x3f000000u,0x00000000u))))).yz;
// mad r3.x, -cb0[296].x, l(0x3f333333), l(0x3fd9999a)
r3.x=(asuint(mad(-(float4(_NbrRefBlur,_NbrRefBlur,_NbrRefBlur,_NbrRefBlur)),asfloat(uint4(0x3f333333u,0x3f333333u,0x3f333333u,0x3f333333u)),asfloat(uint4(0x3fd9999au,0x3fd9999au,0x3fd9999au,0x3fd9999au))))).x;
// mul r3.x, r3.x, cb0[296].x
r3.x=(asuint((asfloat(r3.xxxx))*(float4(_NbrRefBlur,_NbrRefBlur,_NbrRefBlur,_NbrRefBlur)))).x;
// mul r3.x, r3.x, l(0x40c00000)
r3.x=(asuint((asfloat(r3.xxxx))*(asfloat(uint4(0x40c00000u,0x40c00000u,0x40c00000u,0x40c00000u))))).x;
// sample_l_indexable(texture2d)(float,float,float,float) r0.y, r0.yzyy, t6.yxzw, s9, r3.x
r0.y=(asuint((_NbrRefTex.SampleLevel(sampler_NbrRefTex,(asfloat(r0.yzyy)).xy,(asfloat(r3.xxxx)).x)).yxzw)).y;
// mul r0.y, r0.y, cb0[295].z
r0.y=(asuint((asfloat(r0.yyyy))*(float4(_NbrRefScale,_NbrRefScale,_NbrRefScale,_NbrRefScale)))).y;
// dp3_sat r0.z, v7.xyzx, r1.xzwx
r0.z=(asuint(saturate(dot((v7.xyzx).xyz,(asfloat(r1.xzwx)).xyz).xxxx))).z;
// mad r2.xyz, r2.xyzx, r0.zzzz, r0.yyyy
r2.xyz=(asuint(mad(asfloat(r2.xyzx),asfloat(r0.zzzz),asfloat(r0.yyyy)))).xyz;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[296].y
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_NbrBaseAOByLightmapG,_NbrBaseAOByLightmapG,_NbrBaseAOByLightmapG,_NbrBaseAOByLightmapG)))*0xffffffffu).y;
// add r0.z, r4.y, r4.y
r0.z=(asuint((asfloat(r4.yyyy))+(asfloat(r4.yyyy)))).z;
// movc r0.y, r0.y, r0.z, l(0x3f800000)
r0.y=(uint4((r0.yyyy).x!=0u?(r0.zzzz).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.yyyy).y!=0u?(r0.zzzz).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.yyyy).z!=0u?(r0.zzzz).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.yyyy).w!=0u?(r0.zzzz).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).y;
// mul r2.xyz, r0.yyyy, r2.xyzx
r2.xyz=(asuint((asfloat(r0.yyyy))*(asfloat(r2.xyzx)))).xyz;
// and r2.xyz, r2.xyzx, r5.xxxx
r2.xyz=((r2.xyzx)&(r5.xxxx)).xyz;
// add r2.xyz, r2.xyzx, r11.xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(asfloat(r11.xyzx)))).xyz;
// mul r3.xyz, r7.xyzx, cb0[194].xyzx
r3.xyz=(asuint((asfloat(r7.xyzx))*(float4(_EmissionColor_MHY.x,_EmissionColor_MHY.y,_EmissionColor_MHY.z,_EmissionColor_MHY.x)))).xyz;
// mul r3.xyz, r3.xyzx, cb0[193].zzzz
r3.xyz=(asuint((asfloat(r3.xyzx))*(float4(_EmissionScaler,_EmissionScaler,_EmissionScaler,_EmissionScaler)))).xyz;
// mul r4.xyz, cb0[201].yzwy, cb0[201].xxxx
r4.xyz=(asuint((float4(_EmissionColor_MHY2.x,_EmissionColor_MHY2.y,_EmissionColor_MHY2.z,_EmissionColor_MHY2.x))*(float4(_EmissionScaler2,_EmissionScaler2,_EmissionScaler2,_EmissionScaler2)))).xyz;
// mul r5.xyz, cb0[206].wwww, cb0[207].xyzx
r5.xyz=(asuint((float4(_EmissionScaler3,_EmissionScaler3,_EmissionScaler3,_EmissionScaler3))*(float4(_EmissionColor_MHY3.x,_EmissionColor_MHY3.y,_EmissionColor_MHY3.z,_EmissionColor_MHY3.x)))).xyz;
// mul r7.xyz, cb0[212].wwww, cb0[213].xyzx
r7.xyz=(asuint((float4(_EmissionScaler4,_EmissionScaler4,_EmissionScaler4,_EmissionScaler4))*(float4(_EmissionColor_MHY4.x,_EmissionColor_MHY4.y,_EmissionColor_MHY4.z,_EmissionColor_MHY4.x)))).xyz;
// mul r11.xyz, cb0[218].wwww, cb0[219].xyzx
r11.xyz=(asuint((float4(_EmissionScaler5,_EmissionScaler5,_EmissionScaler5,_EmissionScaler5))*(float4(_EmissionColor_MHY5.x,_EmissionColor_MHY5.y,_EmissionColor_MHY5.z,_EmissionColor_MHY5.x)))).xyz;
// eq r0.y, r0.w, l(0x3f800000)
r0.y=(uint4((asfloat(r0.wwww))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// mul r14.xyz, cb0[193].wwww, cb0[195].xyzx
r14.xyz=(asuint((float4(_EmissionScaler1,_EmissionScaler1,_EmissionScaler1,_EmissionScaler1))*(float4(_EmissionColor_MHY1.x,_EmissionColor_MHY1.y,_EmissionColor_MHY1.z,_EmissionColor_MHY1.x)))).xyz;
// mul r14.xyz, r3.xyzx, r14.xyzx
r14.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r14.xyzx)))).xyz;
// mul r4.xyz, r3.xyzx, r4.xyzx
r4.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r4.xyzx)))).xyz;
// mul r5.xyz, r3.xyzx, r5.xyzx
r5.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r5.xyzx)))).xyz;
// mul r7.xyz, r3.xyzx, r7.xyzx
r7.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r7.xyzx)))).xyz;
// mul r11.xyz, r3.xyzx, r11.xyzx
r11.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r11.xyzx)))).xyz;
// movc r3.xyz, r6.wwww, r11.xyzx, r3.xyzx
r3.xyz=(uint4((r6.wwww).x!=0u?(r11.xyzx).x:(r3.xyzx).x,(r6.wwww).y!=0u?(r11.xyzx).y:(r3.xyzx).y,(r6.wwww).z!=0u?(r11.xyzx).z:(r3.xyzx).z,(r6.wwww).w!=0u?(r11.xyzx).w:(r3.xyzx).w)).xyz;
// movc r3.xyz, r6.zzzz, r7.xyzx, r3.xyzx
r3.xyz=(uint4((r6.zzzz).x!=0u?(r7.xyzx).x:(r3.xyzx).x,(r6.zzzz).y!=0u?(r7.xyzx).y:(r3.xyzx).y,(r6.zzzz).z!=0u?(r7.xyzx).z:(r3.xyzx).z,(r6.zzzz).w!=0u?(r7.xyzx).w:(r3.xyzx).w)).xyz;
// movc r3.xyz, r6.yyyy, r5.xyzx, r3.xyzx
r3.xyz=(uint4((r6.yyyy).x!=0u?(r5.xyzx).x:(r3.xyzx).x,(r6.yyyy).y!=0u?(r5.xyzx).y:(r3.xyzx).y,(r6.yyyy).z!=0u?(r5.xyzx).z:(r3.xyzx).z,(r6.yyyy).w!=0u?(r5.xyzx).w:(r3.xyzx).w)).xyz;
// movc r3.xyz, r6.xxxx, r4.xyzx, r3.xyzx
r3.xyz=(uint4((r6.xxxx).x!=0u?(r4.xyzx).x:(r3.xyzx).x,(r6.xxxx).y!=0u?(r4.xyzx).y:(r3.xyzx).y,(r6.xxxx).z!=0u?(r4.xyzx).z:(r3.xyzx).z,(r6.xxxx).w!=0u?(r4.xyzx).w:(r3.xyzx).w)).xyz;
// movc r0.yzw, r0.yyyy, r14.xxyz, r3.xxyz
r0.yzw=(uint4((r0.yyyy).x!=0u?(r14.xxyz).x:(r3.xxyz).x,(r0.yyyy).y!=0u?(r14.xxyz).y:(r3.xxyz).y,(r0.yyyy).z!=0u?(r14.xxyz).z:(r3.xxyz).z,(r0.yyyy).w!=0u?(r14.xxyz).w:(r3.xxyz).w)).yzw;
// lt r3.x, r9.z, l(0x3f800000)
r3.x=(uint4((asfloat(r9.zzzz))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// mul r4.xyz, r9.zzzz, r2.xyzx
r4.xyz=(asuint((asfloat(r9.zzzz))*(asfloat(r2.xyzx)))).xyz;
// movc r2.xyz, r3.xxxx, r4.xyzx, r2.xyzx
r2.xyz=(uint4((r3.xxxx).x!=0u?(r4.xyzx).x:(r2.xyzx).x,(r3.xxxx).y!=0u?(r4.xyzx).y:(r2.xyzx).y,(r3.xxxx).z!=0u?(r4.xyzx).z:(r2.xyzx).z,(r3.xxxx).w!=0u?(r4.xyzx).w:(r2.xyzx).w)).xyz;
// add r3.xyz, r2.xyzx, r10.xyzx
r3.xyz=(asuint((asfloat(r2.xyzx))+(asfloat(r10.xyzx)))).xyz;
// add r0.yzw, r0.yyzw, -r3.xxyz
r0.yzw=(asuint((asfloat(r0.yyzw))+(-(asfloat(r3.xxyz))))).yzw;
// mad r0.yzw, r4.wwww, r0.yyzw, r3.xxyz
r0.yzw=(asuint(mad(asfloat(r4.wwww),asfloat(r0.yyzw),asfloat(r3.xxyz)))).yzw;
// lt r4.x, l(0x3f000000), cb0[29].x
r4.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(_KeepWeaponEffectsOverEmission,_KeepWeaponEffectsOverEmission,_KeepWeaponEffectsOverEmission,_KeepWeaponEffectsOverEmission)))*0xffffffffu).x;
// mad r5.xyz, r12.xyzx, r4.wwww, r0.yzwy
r5.xyz=(asuint(mad(asfloat(r12.xyzx),asfloat(r4.wwww),asfloat(r0.yzwy)))).xyz;
// movc r0.yzw, r4.xxxx, r5.xxyz, r0.yyzw
r0.yzw=(uint4((r4.xxxx).x!=0u?(r5.xxyz).x:(r0.yyzw).x,(r4.xxxx).y!=0u?(r5.xxyz).y:(r0.yyzw).y,(r4.xxxx).z!=0u?(r5.xxyz).z:(r0.yyzw).z,(r4.xxxx).w!=0u?(r5.xxyz).w:(r0.yyzw).w)).yzw;
// movc r0.yzw, r2.wwww, r0.yyzw, r3.xxyz
r0.yzw=(uint4((r2.wwww).x!=0u?(r0.yyzw).x:(r3.xxyz).x,(r2.wwww).y!=0u?(r0.yyzw).y:(r3.xxyz).y,(r2.wwww).z!=0u?(r0.yyzw).z:(r3.xxyz).z,(r2.wwww).w!=0u?(r0.yyzw).w:(r3.xxyz).w)).yzw;
// eq r2.w, cb0[164].w, l(0x3f800000)
r2.w=(uint4((float4(_UseInput,_UseInput,_UseInput,_UseInput))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// movc r2.w, r2.w, l(0x00000000), cb0[165].x
r2.w=(uint4((r2.wwww).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(asuint(float4(_Alpha,_Alpha,_Alpha,_Alpha))).x,(r2.wwww).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(asuint(float4(_Alpha,_Alpha,_Alpha,_Alpha))).y,(r2.wwww).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(asuint(float4(_Alpha,_Alpha,_Alpha,_Alpha))).z,(r2.wwww).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(asuint(float4(_Alpha,_Alpha,_Alpha,_Alpha))).w)).w;
// and r3.x, r2.w, r7.w
r3.x=((r2.wwww)&(r7.wwww)).x;
// movc r2.w, r8.y, r3.x, r2.w
r2.w=(uint4((r8.yyyy).x!=0u?(r3.xxxx).x:(r2.wwww).x,(r8.yyyy).y!=0u?(r3.xxxx).y:(r2.wwww).y,(r8.yyyy).z!=0u?(r3.xxxx).z:(r2.wwww).z,(r8.yyyy).w!=0u?(r3.xxxx).w:(r2.wwww).w)).w;
// lt r3.x, l(0x00000000), r2.w
r3.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(asfloat(r2.wwww)))*0xffffffffu).x;
// if_nz r3.x
if((r3.xxxx).x!=0u) {
// ne r3.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[140].z
r3.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EnableParallax,_EnableParallax,_EnableParallax,_EnableParallax)))*0xffffffffu).x;
// if_nz r3.x
if((r3.xxxx).x!=0u) {
// deriv_rtx_coarse r3.xyz, v9.yzxy
r3.xyz=(asuint(ddx_coarse(v9.yzxy))).xyz;
// deriv_rty_coarse r4.xyz, v9.zxyz
r4.xyz=(asuint(ddy_coarse(v9.zxyz))).xyz;
// deriv_rtx_coarse r5.xy, v10.xyxx
r5.xy=(asuint(ddx_coarse(v10.xyxx))).xy;
// deriv_rty_coarse r5.zw, v10.xxxy
r5.zw=(asuint(ddy_coarse(v10.xxxy))).zw;
// mul r6.yzw, r4.xxyz, v7.yyzx
r6.yzw=(asuint((asfloat(r4.xxyz))*(v7.yyzx))).yzw;
// mad r4.xyz, r4.zxyz, v7.zxyz, -r6.yzwy
r4.xyz=(asuint(mad(asfloat(r4.zxyz),v7.zxyz,-(asfloat(r6.yzwy))))).xyz;
// mul r6.yzw, r3.xxyz, v7.zzxy
r6.yzw=(asuint((asfloat(r3.xxyz))*(v7.zzxy))).yzw;
// mad r3.xyz, v7.yzxy, r3.yzxy, -r6.yzwy
r3.xyz=(asuint(mad(v7.yzxy,asfloat(r3.yzxy),-(asfloat(r6.yzwy))))).xyz;
// mul r6.yzw, r5.zzzz, r3.xxyz
r6.yzw=(asuint((asfloat(r5.zzzz))*(asfloat(r3.xxyz)))).yzw;
// mad r6.yzw, r4.xxyz, r5.xxxx, r6.yyzw
r6.yzw=(asuint(mad(asfloat(r4.xxyz),asfloat(r5.xxxx),asfloat(r6.yyzw)))).yzw;
// mul r3.xyz, r5.wwww, r3.xyzx
r3.xyz=(asuint((asfloat(r5.wwww))*(asfloat(r3.xyzx)))).xyz;
// mad r3.xyz, r4.xyzx, r5.yyyy, r3.xyzx
r3.xyz=(asuint(mad(asfloat(r4.xyzx),asfloat(r5.yyyy),asfloat(r3.xyzx)))).xyz;
// dp3 r4.x, r6.yzwy, r6.yzwy
r4.x=(asuint(dot((asfloat(r6.yzwy)).xyz,(asfloat(r6.yzwy)).xyz).xxxx)).x;
// dp3 r4.y, r3.xyzx, r3.xyzx
r4.y=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).y;
// max r4.x, r4.y, r4.x
r4.x=(asuint(max(asfloat(r4.yyyy),asfloat(r4.xxxx)))).x;
// sqrt r4.x, r4.x
r4.x=(asuint(sqrt(asfloat(r4.xxxx)))).x;
// div r4.x, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r4.x
r4.x=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r4.xxxx)))).x;
// mul r5.xyz, r4.xxxx, r6.yzwy
r5.xyz=(asuint((asfloat(r4.xxxx))*(asfloat(r6.yzwy)))).xyz;
// dp3 r4.y, r5.xyzx, r5.xyzx
r4.y=(asuint(dot((asfloat(r5.xyzx)).xyz,(asfloat(r5.xyzx)).xyz).xxxx)).y;
// max r4.y, r4.y, l(0x3a83126f)
r4.y=(asuint(max(asfloat(r4.yyyy),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).y;
// rsq r4.y, r4.y
r4.y=(asuint(rsqrt(asfloat(r4.yyyy)))).y;
// mul r5.xyz, r4.yyyy, r5.xyzx
r5.xyz=(asuint((asfloat(r4.yyyy))*(asfloat(r5.xyzx)))).xyz;
// mul r3.xyz, r3.xyzx, r4.xxxx
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r4.xxxx)))).xyz;
// dp3 r4.x, r3.xyzx, r3.xyzx
r4.x=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).x;
// max r4.x, r4.x, l(0x3a83126f)
r4.x=(asuint(max(asfloat(r4.xxxx),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).x;
// rsq r4.x, r4.x
r4.x=(asuint(rsqrt(asfloat(r4.xxxx)))).x;
// mul r3.xyz, r3.xyzx, r4.xxxx
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r4.xxxx)))).xyz;
// dp3 r4.x, v6.xyzx, v6.xyzx
r4.x=(asuint(dot((v6.xyzx).xyz,(v6.xyzx).xyz).xxxx)).x;
// rsq r4.x, r4.x
r4.x=(asuint(rsqrt(asfloat(r4.xxxx)))).x;
// mul r4.xyz, r4.xxxx, v6.xyzx
r4.xyz=(asuint((asfloat(r4.xxxx))*(v6.xyzx))).xyz;
// dp3 r5.x, r5.xyzx, r4.xyzx
r5.x=(asuint(dot((asfloat(r5.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).x;
// dp3 r5.y, r3.xyzx, r4.xyzx
r5.y=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).y;
// dp3 r3.x, v7.xyzx, r4.xyzx
r3.x=(asuint(dot((v7.xyzx).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).x;
// mul r3.yz, r5.xxyx, cb0[143].zzzz
r3.yz=(asuint((asfloat(r5.xxyx))*(float4(_ParallaxHeight,_ParallaxHeight,_ParallaxHeight,_ParallaxHeight)))).yz;
// div r3.yz, r3.yyzy, r3.xxxx
r3.yz=(asuint((asfloat(r3.yyzy))/(asfloat(r3.xxxx)))).yz;
// mad r4.xy, v2.xyxx, cb0[141].xyxx, cb0[141].zwzz
r4.xy=(asuint(mad(v2.xyxx,float4(_ParallaxTex_ST.x,_ParallaxTex_ST.y,_ParallaxTex_ST.x,_ParallaxTex_ST.x),float4(_ParallaxTex_ST.z,_ParallaxTex_ST.w,_ParallaxTex_ST.z,_ParallaxTex_ST.z)))).xy;
// add r3.yz, -r3.yyzy, r4.xxyx
r3.yz=(asuint((-(asfloat(r3.yyzy)))+(asfloat(r4.xxyx)))).yz;
// ne r4.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[144].x
r4.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ParallaxViewMask,_ParallaxViewMask,_ParallaxViewMask,_ParallaxViewMask)))*0xffffffffu).x;
// if_nz r4.x
if((r4.xxxx).x!=0u) {
// add r4.x, cb0[144].y, l(0xbf000000)
r4.x=(asuint((float4(_ParallaxViewAngle,_ParallaxViewAngle,_ParallaxViewAngle,_ParallaxViewAngle))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).x;
// mov_sat r3.x, r3.x
r3.x=(asuint(saturate(asfloat(r3.xxxx)))).x;
// add r4.y, -r4.x, cb0[144].y
r4.y=(asuint((-(asfloat(r4.xxxx)))+(float4(_ParallaxViewAngle,_ParallaxViewAngle,_ParallaxViewAngle,_ParallaxViewAngle)))).y;
// add r3.x, -r4.x, r3.x
r3.x=(asuint((-(asfloat(r4.xxxx)))+(asfloat(r3.xxxx)))).x;
// div r4.x, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r4.y
r4.x=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r4.yyyy)))).x;
// mul_sat r3.x, r3.x, r4.x
r3.x=(asuint(saturate((asfloat(r3.xxxx))*(asfloat(r4.xxxx))))).x;
// mad r4.x, r3.x, l(0xc0000000), l(0x40400000)
r4.x=(asuint(mad(asfloat(r3.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r3.x, r3.x, r3.x
r3.x=(asuint((asfloat(r3.xxxx))*(asfloat(r3.xxxx)))).x;
// mul r3.x, r3.x, r4.x
r3.x=(asuint((asfloat(r3.xxxx))*(asfloat(r4.xxxx)))).x;
// else
} else {
// mov r3.x, l(0x3f800000)
r3.x=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x;
// endif
}
// lt r4.x, cb0[143].w, l(0x3a83126f)
r4.x=(uint4((float4(_ParallaxDispersion,_ParallaxDispersion,_ParallaxDispersion,_ParallaxDispersion))<(asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))*0xffffffffu).x;
// if_nz r4.x
if((r4.xxxx).x!=0u) {
// sample_indexable(texture2d)(float,float,float,float) r5.xyzw, r3.yzyy, t7.xyzw, s0
r5.xyzw=(asuint((_ParallaxTex.Sample(sampler_ParallaxTex,(asfloat(r3.yzyy)).xy)).xyzw)).xyzw;
// else
} else {
// add r4.xy, r3.yzyy, cb0[143].wwww
r4.xy=(asuint((asfloat(r3.yzyy))+(float4(_ParallaxDispersion,_ParallaxDispersion,_ParallaxDispersion,_ParallaxDispersion)))).xy;
// sample_indexable(texture2d)(float,float,float,float) r5.x, r4.xyxx, t7.xyzw, s0
r5.x=(asuint((_ParallaxTex.Sample(sampler_ParallaxTex,(asfloat(r4.xyxx)).xy)).xyzw)).x;
// sample_indexable(texture2d)(float,float,float,float) r5.yw, r3.yzyy, t7.xyzw, s0
r5.yw=(asuint((_ParallaxTex.Sample(sampler_ParallaxTex,(asfloat(r3.yzyy)).xy)).xyzw)).yw;
// add r3.yz, r3.yyzy, -cb0[143].wwww
r3.yz=(asuint((asfloat(r3.yyzy))+(-(float4(_ParallaxDispersion,_ParallaxDispersion,_ParallaxDispersion,_ParallaxDispersion))))).yz;
// sample_indexable(texture2d)(float,float,float,float) r5.z, r3.yzyy, t7.xyzw, s0
r5.z=(asuint((_ParallaxTex.Sample(sampler_ParallaxTex,(asfloat(r3.yzyy)).xy)).xyzw)).z;
// endif
}
// eq r7.xyzw, cb0[143].yyyy, l(0x3f800000, 0x40000000, 0x40400000, 0x40800000)
r7.xyzw=(uint4((float4(_ParallaxTexColorChannelSwitch,_ParallaxTexColorChannelSwitch,_ParallaxTexColorChannelSwitch,_ParallaxTexColorChannelSwitch))==(asfloat(uint4(0x3f800000u,0x40000000u,0x40400000u,0x40800000u))))*0xffffffffu).xyzw;
// movc r4.xyz, r7.wwww, r5.wwww, r5.xyzx
r4.xyz=(uint4((r7.wwww).x!=0u?(r5.wwww).x:(r5.xyzx).x,(r7.wwww).y!=0u?(r5.wwww).y:(r5.xyzx).y,(r7.wwww).z!=0u?(r5.wwww).z:(r5.xyzx).z,(r7.wwww).w!=0u?(r5.wwww).w:(r5.xyzx).w)).xyz;
// movc r4.xyz, r7.zzzz, r5.zzzz, r4.xyzx
r4.xyz=(uint4((r7.zzzz).x!=0u?(r5.zzzz).x:(r4.xyzx).x,(r7.zzzz).y!=0u?(r5.zzzz).y:(r4.xyzx).y,(r7.zzzz).z!=0u?(r5.zzzz).z:(r4.xyzx).z,(r7.zzzz).w!=0u?(r5.zzzz).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r7.yyyy, r5.yyyy, r4.xyzx
r4.xyz=(uint4((r7.yyyy).x!=0u?(r5.yyyy).x:(r4.xyzx).x,(r7.yyyy).y!=0u?(r5.yyyy).y:(r4.xyzx).y,(r7.yyyy).z!=0u?(r5.yyyy).z:(r4.xyzx).z,(r7.yyyy).w!=0u?(r5.yyyy).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r7.xxxx, r5.xxxx, r4.xyzx
r4.xyz=(uint4((r7.xxxx).x!=0u?(r5.xxxx).x:(r4.xyzx).x,(r7.xxxx).y!=0u?(r5.xxxx).y:(r4.xyzx).y,(r7.xxxx).z!=0u?(r5.xxxx).z:(r4.xyzx).z,(r7.xxxx).w!=0u?(r5.xxxx).w:(r4.xyzx).w)).xyz;
// mul r4.xyz, r4.xyzx, cb0[145].xyzx
r4.xyz=(asuint((asfloat(r4.xyzx))*(float4(_ParallaxTint.x,_ParallaxTint.y,_ParallaxTint.z,_ParallaxTint.x)))).xyz;
// mul r3.x, r3.x, cb0[140].w
r3.x=(asuint((asfloat(r3.xxxx))*(float4(_ParallaxBlendAmount,_ParallaxBlendAmount,_ParallaxBlendAmount,_ParallaxBlendAmount)))).x;
// mul r3.xyz, r4.xyzx, r3.xxxx
r3.xyz=(asuint((asfloat(r4.xyzx))*(asfloat(r3.xxxx)))).xyz;
// else
} else {
// mov r3.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r3.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// endif
}
// ne r4.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[146].x
r4.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EnableFakeDiamondInternalLight,_EnableFakeDiamondInternalLight,_EnableFakeDiamondInternalLight,_EnableFakeDiamondInternalLight)))*0xffffffffu).x;
// if_nz r4.x
if((r4.xxxx).x!=0u) {
// dp3 r4.x, v6.xyzx, v6.xyzx
r4.x=(asuint(dot((v6.xyzx).xyz,(v6.xyzx).xyz).xxxx)).x;
// rsq r4.x, r4.x
r4.x=(asuint(rsqrt(asfloat(r4.xxxx)))).x;
// mul r4.xyz, r4.xxxx, v6.xyzx
r4.xyz=(asuint((asfloat(r4.xxxx))*(v6.xyzx))).xyz;
// rcp r5.x, cb0[146].y
r5.x=(asuint(rcp(float4(_RefractionIOR,_RefractionIOR,_RefractionIOR,_RefractionIOR)))).x;
// dp3 r5.y, -r4.xyzx, r8.xzwx
r5.y=(asuint(dot((-(asfloat(r4.xyzx))).xyz,(asfloat(r8.xzwx)).xyz).xxxx)).y;
// mul r5.z, r5.x, r5.x
r5.z=(asuint((asfloat(r5.xxxx))*(asfloat(r5.xxxx)))).z;
// mad r5.w, -r5.y, r5.y, l(0x3f800000)
r5.w=(asuint(mad(-(asfloat(r5.yyyy)),asfloat(r5.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r5.z, -r5.z, r5.w, l(0x3f800000)
r5.z=(asuint(mad(-(asfloat(r5.zzzz)),asfloat(r5.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// sqrt r5.w, r5.z
r5.w=(asuint(sqrt(asfloat(r5.zzzz)))).w;
// mad r5.y, r5.x, r5.y, r5.w
r5.y=(asuint(mad(asfloat(r5.xxxx),asfloat(r5.yyyy),asfloat(r5.wwww)))).y;
// ge r5.z, r5.z, l(0x00000000)
r5.z=(uint4((asfloat(r5.zzzz))>=(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).z;
// mul r6.yzw, r8.xxzw, r5.yyyy
r6.yzw=(asuint((asfloat(r8.xxzw))*(asfloat(r5.yyyy)))).yzw;
// mad r4.xyz, r5.xxxx, -r4.xyzx, -r6.yzwy
r4.xyz=(asuint(mad(asfloat(r5.xxxx),-(asfloat(r4.xyzx)),-(asfloat(r6.yzwy))))).xyz;
// and r4.xyz, r4.xyzx, r5.zzzz
r4.xyz=((r4.xyzx)&(r5.zzzz)).xyz;
// mul r5.xyz, cb0[151].xxxx, cb0[154].xyzx
r5.xyz=(asuint((float4(_VirtualCubeSize,_VirtualCubeSize,_VirtualCubeSize,_VirtualCubeSize))*(float4(_VirtualCubeScale.x,_VirtualCubeScale.y,_VirtualCubeScale.z,_VirtualCubeScale.x)))).xyz;
// mul r6.yzw, cb0[153].xxyz, l(0x00000000, 0x3c8efa35, 0x3c8efa35, 0x3c8efa35)
r6.yzw=(asuint((float4(_VirtualCubeRotation.x,_VirtualCubeRotation.x,_VirtualCubeRotation.y,_VirtualCubeRotation.z))*(asfloat(uint4(0x00000000u,0x3c8efa35u,0x3c8efa35u,0x3c8efa35u))))).yzw;
// sincos r7.xyz, r10.xyz, r6.yzwy
{ float4 sourceAngle=asfloat(r6.yzwy); float4 sourceSin,sourceCos; sincos(sourceAngle,sourceSin,sourceCos);
r7.xyz=asuint(sourceSin).xyz;
r10.xyz=asuint(sourceCos).xyz;
}
// mul r11.x, r7.z, -r10.y
r11.x=(asuint((asfloat(r7.zzzz))*(-(asfloat(r10.yyyy))))).x;
// mul r6.yzw, r7.zzyx, r10.xxxz
r6.yzw=(asuint((asfloat(r7.zzyx))*(asfloat(r10.xxxz)))).yzw;
// mul r9.yz, r7.yyzy, r7.xxxx
r9.yz=(asuint((asfloat(r7.yyzy))*(asfloat(r7.xxxx)))).yz;
// mad r14.y, r9.y, r10.z, r6.y
r14.y=(asuint(mad(asfloat(r9.yyyy),asfloat(r10.zzzz),asfloat(r6.yyyy)))).y;
// mul r12.yzw, r10.zzzy, r10.yyxx
r12.yzw=(asuint((asfloat(r10.zzzy))*(asfloat(r10.yyxx)))).yzw;
// mad r11.y, -r9.y, r7.z, r12.z
r11.y=(asuint(mad(-(asfloat(r9.yyyy)),asfloat(r7.zzzz),asfloat(r12.zzzz)))).y;
// mul r12.z, -r7.x, r10.y
r12.z=(asuint((-(asfloat(r7.xxxx)))*(asfloat(r10.yyyy)))).z;
// mad r14.z, -r6.z, r10.z, r9.z
r14.z=(asuint(mad(-(asfloat(r6.zzzz)),asfloat(r10.zzzz),asfloat(r9.zzzz)))).z;
// mad r11.z, r6.z, r7.z, r6.w
r11.z=(asuint(mad(asfloat(r6.zzzz),asfloat(r7.zzzz),asfloat(r6.wwww)))).z;
// add r6.yzw, r1.xxzw, v6.xxyz
r6.yzw=(asuint((asfloat(r1.xxzw))+(v6.xxyz))).yzw;
// dp3 r5.w, r6.yzwy, r6.yzwy
r5.w=(asuint(dot((asfloat(r6.yzwy)).xyz,(asfloat(r6.yzwy)).xyz).xxxx)).w;
// rsq r5.w, r5.w
r5.w=(asuint(rsqrt(asfloat(r5.wwww)))).w;
// mul r6.yzw, r5.wwww, r6.yyzw
r6.yzw=(asuint((asfloat(r5.wwww))*(asfloat(r6.yyzw)))).yzw;
// mul r7.xzw, v8.yyyy, cb3[5].xxyz
r7.xzw=(asuint((v8.yyyy)*(float4(unity_WorldToObject[0][1],unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])))).xzw;
// mad r7.xzw, cb3[4].xxyz, v8.xxxx, r7.xxzw
r7.xzw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0]),v8.xxxx,asfloat(r7.xxzw)))).xzw;
// mad r7.xzw, cb3[6].xxyz, v8.zzzz, r7.xxzw
r7.xzw=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2]),v8.zzzz,asfloat(r7.xxzw)))).xzw;
// add r7.xzw, r7.xxzw, cb3[7].xxyz
r7.xzw=(asuint((asfloat(r7.xxzw))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3])))).xzw;
// mul r9.yzw, r4.yyyy, cb3[5].xxyz
r9.yzw=(asuint((asfloat(r4.yyyy))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])))).yzw;
// mad r9.yzw, cb3[4].xxyz, r4.xxxx, r9.yyzw
r9.yzw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0]),asfloat(r4.xxxx),asfloat(r9.yyzw)))).yzw;
// mad r4.xyz, cb3[6].xyzx, r4.zzzz, r9.yzwy
r4.xyz=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2]),asfloat(r4.zzzz),asfloat(r9.yzwy)))).xyz;
// mul r9.yzw, r6.zzzz, cb3[5].xxyz
r9.yzw=(asuint((asfloat(r6.zzzz))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1])))).yzw;
// mad r9.yzw, cb3[4].xxyz, r6.yyyy, r9.yyzw
r9.yzw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0]),asfloat(r6.yyyy),asfloat(r9.yyzw)))).yzw;
// mad r9.yzw, cb3[6].xxyz, r6.wwww, r9.yyzw
r9.yzw=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2]),asfloat(r6.wwww),asfloat(r9.yyzw)))).yzw;
// add r7.xzw, r7.xxzw, -cb0[152].xxyz
r7.xzw=(asuint((asfloat(r7.xxzw))+(-(float4(_VirtualCubeOffset.x,_VirtualCubeOffset.x,_VirtualCubeOffset.y,_VirtualCubeOffset.z))))).xzw;
// mov r14.x, r12.y
r14.x=(r12.yyyy).x;
// dp3 r10.x, r7.xzwx, r14.xyzx
r10.x=(asuint(dot((asfloat(r7.xzwx)).xyz,(asfloat(r14.xyzx)).xyz).xxxx)).x;
// dp3 r10.y, r7.xzwx, r11.xyzx
r10.y=(asuint(dot((asfloat(r7.xzwx)).xyz,(asfloat(r11.xyzx)).xyz).xxxx)).y;
// mov r12.y, r7.y
r12.y=(r7.yyyy).y;
// dp3 r10.z, r7.xzwx, r12.yzwy
r10.z=(asuint(dot((asfloat(r7.xzwx)).xyz,(asfloat(r12.yzwy)).xyz).xxxx)).z;
// dp3 r7.x, r4.xyzx, r14.xyzx
r7.x=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r14.xyzx)).xyz).xxxx)).x;
// dp3 r7.y, r4.xyzx, r11.xyzx
r7.y=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r11.xyzx)).xyz).xxxx)).y;
// dp3 r7.z, r4.xyzx, r12.yzwy
r7.z=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r12.yzwy)).xyz).xxxx)).z;
// dp3 r4.x, r9.yzwy, r14.xyzx
r4.x=(asuint(dot((asfloat(r9.yzwy)).xyz,(asfloat(r14.xyzx)).xyz).xxxx)).x;
// dp3 r4.y, r9.yzwy, r11.xyzx
r4.y=(asuint(dot((asfloat(r9.yzwy)).xyz,(asfloat(r11.xyzx)).xyz).xxxx)).y;
// dp3 r4.z, r9.yzwy, r12.yzwy
r4.z=(asuint(dot((asfloat(r9.yzwy)).xyz,(asfloat(r12.yzwy)).xyz).xxxx)).z;
// dp3 r5.w, r4.xyzx, r4.xyzx
r5.w=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).w;
// rsq r5.w, r5.w
r5.w=(asuint(rsqrt(asfloat(r5.wwww)))).w;
// mul r4.xyz, r4.xyzx, r5.wwww
r4.xyz=(asuint((asfloat(r4.xyzx))*(asfloat(r5.wwww)))).xyz;
// add r9.yzw, r7.xxyz, l(0x00000000, 0x3727c5ac, 0x3727c5ac, 0x3727c5ac)
r9.yzw=(asuint((asfloat(r7.xxyz))+(asfloat(uint4(0x00000000u,0x3727c5acu,0x3727c5acu,0x3727c5acu))))).yzw;
// rcp r9.yzw, r9.yyzw
r9.yzw=(asuint(rcp(asfloat(r9.yyzw)))).yzw;
// mad r11.xyz, -cb0[154].xyzx, cb0[151].xxxx, -r10.xyzx
r11.xyz=(asuint(mad(-(float4(_VirtualCubeScale.x,_VirtualCubeScale.y,_VirtualCubeScale.z,_VirtualCubeScale.x)),float4(_VirtualCubeSize,_VirtualCubeSize,_VirtualCubeSize,_VirtualCubeSize),-(asfloat(r10.xyzx))))).xyz;
// mul r11.xyz, r9.yzwy, r11.xyzx
r11.xyz=(asuint((asfloat(r9.yzwy))*(asfloat(r11.xyzx)))).xyz;
// mad r12.yzw, cb0[154].xxyz, cb0[151].xxxx, -r10.xxyz
r12.yzw=(asuint(mad(float4(_VirtualCubeScale.x,_VirtualCubeScale.x,_VirtualCubeScale.y,_VirtualCubeScale.z),float4(_VirtualCubeSize,_VirtualCubeSize,_VirtualCubeSize,_VirtualCubeSize),-(asfloat(r10.xxyz))))).yzw;
// mul r9.yzw, r9.yyzw, r12.yyzw
r9.yzw=(asuint((asfloat(r9.yyzw))*(asfloat(r12.yyzw)))).yzw;
// max r12.yzw, r9.yyzw, r11.xxyz
r12.yzw=(asuint(max(asfloat(r9.yyzw),asfloat(r11.xxyz)))).yzw;
// min r9.yzw, r9.yyzw, r11.xxyz
r9.yzw=(asuint(min(asfloat(r9.yyzw),asfloat(r11.xxyz)))).yzw;
// max r5.w, r9.z, r9.y
r5.w=(asuint(max(asfloat(r9.zzzz),asfloat(r9.yyyy)))).w;
// max r5.w, r9.w, r5.w
r5.w=(asuint(max(asfloat(r9.wwww),asfloat(r5.wwww)))).w;
// min r7.w, r12.z, r12.y
r7.w=(asuint(min(asfloat(r12.zzzz),asfloat(r12.yyyy)))).w;
// min r7.w, r12.w, r7.w
r7.w=(asuint(min(asfloat(r12.wwww),asfloat(r7.wwww)))).w;
// ge r8.y, r5.w, l(0x00000000)
r8.y=(uint4((asfloat(r5.wwww))>=(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).y;
// and r8.y, r8.y, l(0x3f800000)
r8.y=((r8.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).y;
// add r5.w, r5.w, -r7.w
r5.w=(asuint((asfloat(r5.wwww))+(-(asfloat(r7.wwww))))).w;
// mad r5.w, r8.y, r5.w, r7.w
r5.w=(asuint(mad(asfloat(r8.yyyy),asfloat(r5.wwww),asfloat(r7.wwww)))).w;
// mad r7.xyz, r7.xyzx, r5.wwww, r10.xyzx
r7.xyz=(asuint(mad(asfloat(r7.xyzx),asfloat(r5.wwww),asfloat(r10.xyzx)))).xyz;
// div r9.yzw, r7.xxyz, r5.xxyz
r9.yzw=(asuint((asfloat(r7.xxyz))/(asfloat(r5.xxyz)))).yzw;
// max r5.w, |r9.w|, |r9.z|
r5.w=(asuint(max(abs(asfloat(r9.wwww)),abs(asfloat(r9.zzzz))))).w;
// ge r5.w, |r9.y|, r5.w
r5.w=(uint4((abs(asfloat(r9.yyyy)))>=(asfloat(r5.wwww)))*0xffffffffu).w;
// and r7.w, r5.w, l(0x3f800000)
r7.w=((r5.wwww)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).w;
// lt r8.y, |r9.y|, |r9.z|
r8.y=(uint4((abs(asfloat(r9.yyyy)))<(abs(asfloat(r9.zzzz))))*0xffffffffu).y;
// ge r10.x, |r9.z|, |r9.w|
r10.x=(uint4((abs(asfloat(r9.zzzz)))>=(abs(asfloat(r9.wwww))))*0xffffffffu).x;
// and r8.y, r8.y, r10.x
r8.y=((r8.yyyy)&(r10.xxxx)).y;
// and r10.x, r8.y, l(0x3f800000)
r10.x=((r8.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// movc r5.w, r5.w, l(0x00000000), l(0x3f800000)
r5.w=(uint4((r5.wwww).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r5.wwww).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r5.wwww).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r5.wwww).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// movc r8.y, r8.y, l(0xbf800000), l(0x80000000)
r8.y=(uint4((r8.yyyy).x!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).x:(uint4(0x80000000u,0x80000000u,0x80000000u,0x80000000u)).x,(r8.yyyy).y!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).y:(uint4(0x80000000u,0x80000000u,0x80000000u,0x80000000u)).y,(r8.yyyy).z!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).z:(uint4(0x80000000u,0x80000000u,0x80000000u,0x80000000u)).z,(r8.yyyy).w!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).w:(uint4(0x80000000u,0x80000000u,0x80000000u,0x80000000u)).w)).y;
// add r5.w, r5.w, r8.y
r5.w=(asuint((asfloat(r5.wwww))+(asfloat(r8.yyyy)))).w;
// lt r10.yzw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r9.yyzw
r10.yzw=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(asfloat(r9.yyzw)))*0xffffffffu).yzw;
// lt r9.yzw, r9.yyzw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000)
r9.yzw=(uint4((asfloat(r9.yyzw))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).yzw;
// iadd r9.yzw, -r10.yyzw, r9.yyzw
r9.yzw=(asuint(asint(asuint(-asint(r10.yyzw)))+asint(r9.yyzw))).yzw;
// itof r11.xyz, r9.yzwy
r11.xyz=(asuint(float4(asint(r9.yzwy)))).xyz;
// mov r11.w, l(0x3f800000)
r11.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mul r14.xyzw, r7.zyxz, r11.xwwy
r14.xyzw=(asuint((asfloat(r7.zyxz))*(asfloat(r11.xwwy)))).xyzw;
// mul r7.xy, r7.xyxx, r11.zwzz
r7.xy=(asuint((asfloat(r7.xyxx))*(asfloat(r11.zwzz)))).xy;
// mul r9.yz, r10.xxxx, r14.zzwz
r9.yz=(asuint((asfloat(r10.xxxx))*(asfloat(r14.zzwz)))).yz;
// mad r9.yz, r14.xxyx, r7.wwww, r9.yyzy
r9.yz=(asuint(mad(asfloat(r14.xxyx),asfloat(r7.wwww),asfloat(r9.yyzy)))).yz;
// mad r7.xy, r7.xyxx, r5.wwww, r9.yzyy
r7.xy=(asuint(mad(asfloat(r7.xyxx),asfloat(r5.wwww),asfloat(r9.yzyy)))).xy;
// mul r9.yz, r5.xxzx, r10.xxxx
r9.yz=(asuint((asfloat(r5.xxzx))*(asfloat(r10.xxxx)))).yz;
// mad r9.yz, r5.zzyz, r7.wwww, r9.yyzy
r9.yz=(asuint(mad(asfloat(r5.zzyz),asfloat(r7.wwww),asfloat(r9.yyzy)))).yz;
// mad r5.xy, r5.xyxx, r5.wwww, r9.yzyy
r5.xy=(asuint(mad(asfloat(r5.xyxx),asfloat(r5.wwww),asfloat(r9.yzyy)))).xy;
// add r5.xy, r5.xyxx, r5.xyxx
r5.xy=(asuint((asfloat(r5.xyxx))+(asfloat(r5.xyxx)))).xy;
// div r5.xy, r7.xyxx, r5.xyxx
r5.xy=(asuint((asfloat(r7.xyxx))/(asfloat(r5.xyxx)))).xy;
// add r5.xy, r5.xyxx, l(0x3f000000, 0x3f000000, 0x00000000, 0x00000000)
r5.xy=(asuint((asfloat(r5.xyxx))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x00000000u,0x00000000u))))).xy;
// round_ni r5.z, cb0[149].y
r5.z=(asuint(floor(float4(_TexScale,_TexScale,_TexScale,_TexScale)))).z;
// mul r5.xy, r5.zzzz, r5.xyxx
r5.xy=(asuint((asfloat(r5.zzzz))*(asfloat(r5.xyxx)))).xy;
// sample_l_indexable(texture2d)(float,float,float,float) r5.xyz, r5.xyxx, t8.xyzw, s1, l(0x00000000)
r5.xyz=(asuint((_NormalTex.SampleLevel(sampler_NormalTex,(asfloat(r5.xyxx)).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xyzw)).xyz;
// mad r5.xyz, r5.xyzx, l(0x40000000, 0x40000000, 0x40000000, 0x00000000), l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r5.xyz=(asuint(mad(asfloat(r5.xyzx),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x00000000u)),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mul r7.xyz, r11.xwxx, r5.zyxz
r7.xyz=(asuint((asfloat(r11.xwxx))*(asfloat(r5.zyxz)))).xyz;
// mul r9.yzw, r11.wwyy, r5.xxzy
r9.yzw=(asuint((asfloat(r11.wwyy))*(asfloat(r5.xxzy)))).yzw;
// mul r5.xyz, r11.zwzz, r5.xyzx
r5.xyz=(asuint((asfloat(r11.zwzz))*(asfloat(r5.xyzx)))).xyz;
// mul r9.yzw, r10.xxxx, r9.yyzw
r9.yzw=(asuint((asfloat(r10.xxxx))*(asfloat(r9.yyzw)))).yzw;
// mad r7.xyz, r7.xyzx, r7.wwww, r9.yzwy
r7.xyz=(asuint(mad(asfloat(r7.xyzx),asfloat(r7.wwww),asfloat(r9.yzwy)))).xyz;
// mad r5.xyz, r5.xyzx, r5.wwww, r7.xyzx
r5.xyz=(asuint(mad(asfloat(r5.xyzx),asfloat(r5.wwww),asfloat(r7.xyzx)))).xyz;
// dp3 r5.w, r5.xyzx, r5.xyzx
r5.w=(asuint(dot((asfloat(r5.xyzx)).xyz,(asfloat(r5.xyzx)).xyz).xxxx)).w;
// rsq r5.w, r5.w
r5.w=(asuint(rsqrt(asfloat(r5.wwww)))).w;
// mul r5.xyz, r5.wwww, r5.xyzx
r5.xyz=(asuint((asfloat(r5.wwww))*(asfloat(r5.xyzx)))).xyz;
// dp3 r4.x, r4.xyzx, r5.xyzx
r4.x=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r5.xyzx)).xyz).xxxx)).x;
// max r4.x, |r4.x|, l(0x3727c5ac)
r4.x=(asuint(max(abs(asfloat(r4.xxxx)),asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu))))).x;
// log r4.x, r4.x
r4.x=(asuint(log2(asfloat(r4.xxxx)))).x;
// mul r4.x, r4.x, cb0[149].z
r4.x=(asuint((asfloat(r4.xxxx))*(float4(_PowerExponent,_PowerExponent,_PowerExponent,_PowerExponent)))).x;
// exp r4.x, r4.x
r4.x=(asuint(exp2(asfloat(r4.xxxx)))).x;
// mul r4.xyz, r4.xxxx, cb0[150].xyzx
r4.xyz=(asuint((asfloat(r4.xxxx))*(float4(_InternalLightColor.x,_InternalLightColor.y,_InternalLightColor.z,_InternalLightColor.x)))).xyz;
// else
} else {
// mov r6.yzw, v6.xxyz
r6.yzw=(asuint(v6.xxyz)).yzw;
// mov r4.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r4.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// endif
}
// add r3.xyz, r3.xyzx, r4.xyzx
r3.xyz=(asuint((asfloat(r3.xyzx))+(asfloat(r4.xyzx)))).xyz;
// ne r4.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[155].x
r4.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EnablePBRLighting,_EnablePBRLighting,_EnablePBRLighting,_EnablePBRLighting)))*0xffffffffu).x;
// if_nz r4.x
if((r4.xxxx).x!=0u) {
// dp3 r4.x, r8.xzwx, r8.xzwx
r4.x=(asuint(dot((asfloat(r8.xzwx)).xyz,(asfloat(r8.xzwx)).xyz).xxxx)).x;
// rsq r4.x, r4.x
r4.x=(asuint(rsqrt(asfloat(r4.xxxx)))).x;
// mul r4.xyz, r4.xxxx, r8.xzwx
r4.xyz=(asuint((asfloat(r4.xxxx))*(asfloat(r8.xzwx)))).xyz;
// dp3 r5.x, r6.yzwy, r6.yzwy
r5.x=(asuint(dot((asfloat(r6.yzwy)).xyz,(asfloat(r6.yzwy)).xyz).xxxx)).x;
// rsq r5.x, r5.x
r5.x=(asuint(rsqrt(asfloat(r5.xxxx)))).x;
// mul r5.yzw, r1.xxzw, l(0x00000000, 0xbf800000, 0x3f000000, 0xbf800000)
r5.yzw=(asuint((asfloat(r1.xxzw))*(asfloat(uint4(0x00000000u,0xbf800000u,0x3f000000u,0xbf800000u))))).yzw;
// dp3 r7.x, r5.yzwy, r5.yzwy
r7.x=(asuint(dot((asfloat(r5.yzwy)).xyz,(asfloat(r5.yzwy)).xyz).xxxx)).x;
// rsq r7.x, r7.x
r7.x=(asuint(rsqrt(asfloat(r7.xxxx)))).x;
// mul r5.yzw, r5.yyzw, r7.xxxx
r5.yzw=(asuint((asfloat(r5.yyzw))*(asfloat(r7.xxxx)))).yzw;
// dp3 r7.x, r4.xyzx, r5.yzwy
r7.x=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r5.yzwy)).xyz).xxxx)).x;
// mad r7.y, cb0[155].y, -cb0[155].w, cb0[155].w
r7.y=(asuint(mad(float4(_Metallic,_Metallic,_Metallic,_Metallic),-(float4(_F0,_F0,_F0,_F0)),float4(_F0,_F0,_F0,_F0)))).y;
// mad r9.yzw, r6.yyzw, r5.xxxx, r5.yyzw
r9.yzw=(asuint(mad(asfloat(r6.yyzw),asfloat(r5.xxxx),asfloat(r5.yyzw)))).yzw;
// dp3 r5.x, r9.yzwy, r9.yzwy
r5.x=(asuint(dot((asfloat(r9.yzwy)).xyz,(asfloat(r9.yzwy)).xyz).xxxx)).x;
// rsq r5.x, r5.x
r5.x=(asuint(rsqrt(asfloat(r5.xxxx)))).x;
// mul r9.yzw, r5.xxxx, r9.yyzw
r9.yzw=(asuint((asfloat(r5.xxxx))*(asfloat(r9.yyzw)))).yzw;
// dp3_sat r4.x, r4.xyzx, r9.yzwy
r4.x=(asuint(saturate(dot((asfloat(r4.xyzx)).xyz,(asfloat(r9.yzwy)).xyz).xxxx))).x;
// dp3_sat r4.y, r5.yzwy, r9.yzwy
r4.y=(asuint(saturate(dot((asfloat(r5.yzwy)).xyz,(asfloat(r9.yzwy)).xyz).xxxx))).y;
// mul r4.z, cb0[155].z, cb0[155].z
r4.z=(asuint((float4(_Roughness,_Roughness,_Roughness,_Roughness))*(float4(_Roughness,_Roughness,_Roughness,_Roughness)))).z;
// mul r5.x, r4.z, r4.z
r5.x=(asuint((asfloat(r4.zzzz))*(asfloat(r4.zzzz)))).x;
// mad r5.y, r4.x, r5.x, -r4.x
r5.y=(asuint(mad(asfloat(r4.xxxx),asfloat(r5.xxxx),-(asfloat(r4.xxxx))))).y;
// mad r4.x, r5.y, r4.x, l(0x3f800000)
r4.x=(asuint(mad(asfloat(r5.yyyy),asfloat(r4.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mul r4.x, r4.x, r4.x
r4.x=(asuint((asfloat(r4.xxxx))*(asfloat(r4.xxxx)))).x;
// ne r5.y, r4.x, r5.x
r5.y=(uint4((asfloat(r4.xxxx))!=(asfloat(r5.xxxx)))*0xffffffffu).y;
// div r4.x, r5.x, r4.x
r4.x=(asuint((asfloat(r5.xxxx))/(asfloat(r4.xxxx)))).x;
// mul r4.x, r4.x, l(0x3ea2f983)
r4.x=(asuint((asfloat(r4.xxxx))*(asfloat(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u))))).x;
// min r4.x, r4.x, l(0x41400000)
r4.x=(asuint(min(asfloat(r4.xxxx),asfloat(uint4(0x41400000u,0x41400000u,0x41400000u,0x41400000u))))).x;
// movc r4.x, r5.y, r4.x, l(0x3ea2f983)
r4.x=(uint4((r5.yyyy).x!=0u?(r4.xxxx).x:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).x,(r5.yyyy).y!=0u?(r4.xxxx).y:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).y,(r5.yyyy).z!=0u?(r4.xxxx).z:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).z,(r5.yyyy).w!=0u?(r4.xxxx).w:(uint4(0x3ea2f983u,0x3ea2f983u,0x3ea2f983u,0x3ea2f983u)).w)).x;
// mad r4.z, -r4.z, r4.z, l(0x3f800000)
r4.z=(asuint(mad(-(asfloat(r4.zzzz)),asfloat(r4.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// add r4.z, r4.z, r4.z
r4.z=(asuint((asfloat(r4.zzzz))+(asfloat(r4.zzzz)))).z;
// add r5.x, -r7.y, l(0x3f800000)
r5.x=(asuint((-(asfloat(r7.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// add r4.y, -r4.y, l(0x3f800000)
r4.y=(asuint((-(asfloat(r4.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mul r5.y, r4.y, r4.y
r5.y=(asuint((asfloat(r4.yyyy))*(asfloat(r4.yyyy)))).y;
// mul r5.y, r5.y, r5.y
r5.y=(asuint((asfloat(r5.yyyy))*(asfloat(r5.yyyy)))).y;
// mul r4.y, r4.y, r5.y
r4.y=(asuint((asfloat(r4.yyyy))*(asfloat(r5.yyyy)))).y;
// mul r4.y, r4.y, r5.x
r4.y=(asuint((asfloat(r4.yyyy))*(asfloat(r5.xxxx)))).y;
// mad r4.y, r4.y, r4.z, r7.y
r4.y=(asuint(mad(asfloat(r4.yyyy),asfloat(r4.zzzz),asfloat(r7.yyyy)))).y;
// mul r4.x, r4.y, r4.x
r4.x=(asuint((asfloat(r4.yyyy))*(asfloat(r4.xxxx)))).x;
// mul r4.xyz, r4.xxxx, cb0[156].xyzx
r4.xyz=(asuint((asfloat(r4.xxxx))*(float4(_SpecCol.x,_SpecCol.y,_SpecCol.z,_SpecCol.x)))).xyz;
// mul r4.xyz, r7.xxxx, r4.xyzx
r4.xyz=(asuint((asfloat(r7.xxxx))*(asfloat(r4.xyzx)))).xyz;
// else
} else {
// mov r4.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r4.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// endif
}
// add r3.xyz, r3.xyzx, r4.xyzx
r3.xyz=(asuint((asfloat(r3.xyzx))+(asfloat(r4.xyzx)))).xyz;
// ne r4.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[157].x
r4.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EnableCubeMap,_EnableCubeMap,_EnableCubeMap,_EnableCubeMap)))*0xffffffffu).x;
// if_nz r4.x
if((r4.xxxx).x!=0u) {
// ne r4.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[160].w
r4.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CubeMapUseLightDir,_CubeMapUseLightDir,_CubeMapUseLightDir,_CubeMapUseLightDir)))*0xffffffffu).x;
// add r1.xzw, r1.xxzw, r8.xxwz
r1.xzw=(asuint((asfloat(r1.xxzw))+(asfloat(r8.xxwz)))).xzw;
// dp3 r4.y, r1.xzwx, r1.xzwx
r4.y=(asuint(dot((asfloat(r1.xzwx)).xyz,(asfloat(r1.xzwx)).xyz).xxxx)).y;
// rsq r4.y, r4.y
r4.y=(asuint(rsqrt(asfloat(r4.yyyy)))).y;
// mul r1.xzw, r1.xxzw, r4.yyyy
r1.xzw=(asuint((asfloat(r1.xxzw))*(asfloat(r4.yyyy)))).xzw;
// movc r1.xzw, r4.xxxx, r1.xxzw, r8.xxwz
r1.xzw=(uint4((r4.xxxx).x!=0u?(r1.xxzw).x:(r8.xxwz).x,(r4.xxxx).y!=0u?(r1.xxzw).y:(r8.xxwz).y,(r4.xxxx).z!=0u?(r1.xxzw).z:(r8.xxwz).z,(r4.xxxx).w!=0u?(r1.xxzw).w:(r8.xxwz).w)).xzw;
// dp3 r4.x, r6.yzwy, r1.xzwx
r4.x=(asuint(dot((asfloat(r6.yzwy)).xyz,(asfloat(r1.xzwx)).xyz).xxxx)).x;
// add r4.x, r4.x, r4.x
r4.x=(asuint((asfloat(r4.xxxx))+(asfloat(r4.xxxx)))).x;
// mad r1.xzw, r1.xxzw, -r4.xxxx, r6.yyzw
r1.xzw=(asuint(mad(asfloat(r1.xxzw),-(asfloat(r4.xxxx)),asfloat(r6.yyzw)))).xzw;
// sample_indexable(texturecube)(float,float,float,float) r1.xzw, r1.xzwx, t9.xwyz, s2
r1.xzw=(asuint((_CubeMap.Sample(sampler_CubeMap,(asfloat(r1.xzwx)).xyz)).xwyz)).xzw;
// eq r4.xyz, cb0[160].yyyy, l(0x3f800000, 0x40000000, 0x40400000, 0x00000000)
r4.xyz=(uint4((float4(_CubeChannelSwitch,_CubeChannelSwitch,_CubeChannelSwitch,_CubeChannelSwitch))==(asfloat(uint4(0x3f800000u,0x40000000u,0x40400000u,0x00000000u))))*0xffffffffu).xyz;
// movc r5.xy, r4.zzzz, r1.wwww, r1.xzxx
r5.xy=(uint4((r4.zzzz).x!=0u?(r1.wwww).x:(r1.xzxx).x,(r4.zzzz).y!=0u?(r1.wwww).y:(r1.xzxx).y,(r4.zzzz).z!=0u?(r1.wwww).z:(r1.xzxx).z,(r4.zzzz).w!=0u?(r1.wwww).w:(r1.xzxx).w)).xy;
// mov r5.z, r1.w
r5.z=(r1.wwww).z;
// movc r5.xyz, r4.yyyy, r1.zzzz, r5.xyzx
r5.xyz=(uint4((r4.yyyy).x!=0u?(r1.zzzz).x:(r5.xyzx).x,(r4.yyyy).y!=0u?(r1.zzzz).y:(r5.xyzx).y,(r4.yyyy).z!=0u?(r1.zzzz).z:(r5.xyzx).z,(r4.yyyy).w!=0u?(r1.zzzz).w:(r5.xyzx).w)).xyz;
// movc r1.xzw, r4.xxxx, r1.xxxx, r5.xxyz
r1.xzw=(uint4((r4.xxxx).x!=0u?(r1.xxxx).x:(r5.xxyz).x,(r4.xxxx).y!=0u?(r1.xxxx).y:(r5.xxyz).y,(r4.xxxx).z!=0u?(r1.xxxx).z:(r5.xxyz).z,(r4.xxxx).w!=0u?(r1.xxxx).w:(r5.xxyz).w)).xzw;
// mul r1.xzw, r1.xxzw, cb0[160].zzzz
r1.xzw=(asuint((asfloat(r1.xxzw))*(float4(_CubeMapBrightness,_CubeMapBrightness,_CubeMapBrightness,_CubeMapBrightness)))).xzw;
// lt r4.x, l(0x3f000000), cb0[161].x
r4.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(_UseHueTint,_UseHueTint,_UseHueTint,_UseHueTint)))*0xffffffffu).x;
// if_nz r4.x
if((r4.xxxx).x!=0u) {
// dp3 r5.z, r1.xzwx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r5.z=(asuint(dot((asfloat(r1.xzwx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).z;
// mul r4.x, cb0[161].y, l(0x40c00000)
r4.x=(asuint((float4(_TargetHue,_TargetHue,_TargetHue,_TargetHue))*(asfloat(uint4(0x40c00000u,0x40c00000u,0x40c00000u,0x40c00000u))))).x;
// round_ni r4.x, r4.x
r4.x=(asuint(floor(asfloat(r4.xxxx)))).x;
// add r4.y, -cb0[161].z, l(0x3f800000)
r4.y=(asuint((-(float4(_TargetSat,_TargetSat,_TargetSat,_TargetSat)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mul r5.x, r4.y, r5.z
r5.x=(asuint((asfloat(r4.yyyy))*(asfloat(r5.zzzz)))).x;
// mad r4.y, cb0[161].y, l(0x40c00000), -r4.x
r4.y=(asuint(mad(float4(_TargetHue,_TargetHue,_TargetHue,_TargetHue),asfloat(uint4(0x40c00000u,0x40c00000u,0x40c00000u,0x40c00000u)),-(asfloat(r4.xxxx))))).y;
// mad r4.z, -cb0[161].z, r4.y, l(0x3f800000)
r4.z=(asuint(mad(-(float4(_TargetSat,_TargetSat,_TargetSat,_TargetSat)),asfloat(r4.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// add r4.y, -r4.y, l(0x3f800000)
r4.y=(asuint((-(asfloat(r4.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r4.y, -cb0[161].z, r4.y, l(0x3f800000)
r4.y=(asuint(mad(-(float4(_TargetSat,_TargetSat,_TargetSat,_TargetSat)),asfloat(r4.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mul r5.yw, r4.yyyz, r5.zzzz
r5.yw=(asuint((asfloat(r4.yyyz))*(asfloat(r5.zzzz)))).yw;
// eq r7.xyzw, r4.xxxx, l(0x00000000, 0x3f800000, 0x40000000, 0x40400000)
r7.xyzw=(uint4((asfloat(r4.xxxx))==(asfloat(uint4(0x00000000u,0x3f800000u,0x40000000u,0x40400000u))))*0xffffffffu).xyzw;
// eq r4.x, r4.x, l(0x40800000)
r4.x=(uint4((asfloat(r4.xxxx))==(asfloat(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u))))*0xffffffffu).x;
// movc r4.xz, r4.xxxx, r5.yyzy, r5.zzwz
r4.xz=(uint4((r4.xxxx).x!=0u?(r5.yyzy).x:(r5.zzwz).x,(r4.xxxx).y!=0u?(r5.yyzy).y:(r5.zzwz).y,(r4.xxxx).z!=0u?(r5.yyzy).z:(r5.zzwz).z,(r4.xxxx).w!=0u?(r5.yyzy).w:(r5.zzwz).w)).xz;
// mov r4.y, r5.x
r4.y=(r5.xxxx).y;
// movc r4.xyz, r7.wwww, r5.xwzx, r4.xyzx
r4.xyz=(uint4((r7.wwww).x!=0u?(r5.xwzx).x:(r4.xyzx).x,(r7.wwww).y!=0u?(r5.xwzx).y:(r4.xyzx).y,(r7.wwww).z!=0u?(r5.xwzx).z:(r4.xyzx).z,(r7.wwww).w!=0u?(r5.xwzx).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r7.zzzz, r5.xzyx, r4.xyzx
r4.xyz=(uint4((r7.zzzz).x!=0u?(r5.xzyx).x:(r4.xyzx).x,(r7.zzzz).y!=0u?(r5.xzyx).y:(r4.xyzx).y,(r7.zzzz).z!=0u?(r5.xzyx).z:(r4.xyzx).z,(r7.zzzz).w!=0u?(r5.xzyx).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r7.yyyy, r5.wzxw, r4.xyzx
r4.xyz=(uint4((r7.yyyy).x!=0u?(r5.wzxw).x:(r4.xyzx).x,(r7.yyyy).y!=0u?(r5.wzxw).y:(r4.xyzx).y,(r7.yyyy).z!=0u?(r5.wzxw).z:(r4.xyzx).z,(r7.yyyy).w!=0u?(r5.wzxw).w:(r4.xyzx).w)).xyz;
// movc r1.xzw, r7.xxxx, r5.zzyx, r4.xxyz
r1.xzw=(uint4((r7.xxxx).x!=0u?(r5.zzyx).x:(r4.xxyz).x,(r7.xxxx).y!=0u?(r5.zzyx).y:(r4.xxyz).y,(r7.xxxx).z!=0u?(r5.zzyx).z:(r4.xxyz).z,(r7.xxxx).w!=0u?(r5.zzyx).w:(r4.xxyz).w)).xzw;
// endif
}
// add r3.xyz, r3.xyzx, r1.xzwx
r3.xyz=(asuint((asfloat(r3.xyzx))+(asfloat(r1.xzwx)))).xyz;
// endif
}
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[162].x
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EnableFresnel,_EnableFresnel,_EnableFresnel,_EnableFresnel)))*0xffffffffu).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// dp3 r1.x, r6.yzwy, r8.xzwx
r1.x=(asuint(dot((asfloat(r6.yzwy)).xyz,(asfloat(r8.xzwx)).xyz).xxxx)).x;
// min r1.x, |r1.x|, l(0x3f800000)
r1.x=(asuint(min(abs(asfloat(r1.xxxx)),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// add r1.x, -r1.x, l(0x3f800000)
r1.x=(asuint((-(asfloat(r1.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// max r1.x, r1.x, l(0x38d1b717)
r1.x=(asuint(max(asfloat(r1.xxxx),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).x;
// log r1.x, r1.x
r1.x=(asuint(log2(asfloat(r1.xxxx)))).x;
// mul r1.x, r1.x, cb0[162].y
r1.x=(asuint((asfloat(r1.xxxx))*(float4(_FresnelPower,_FresnelPower,_FresnelPower,_FresnelPower)))).x;
// exp r1.x, r1.x
r1.x=(asuint(exp2(asfloat(r1.xxxx)))).x;
// mul_sat r1.x, r1.x, cb0[162].z
r1.x=(asuint(saturate((asfloat(r1.xxxx))*(float4(_FresnelScale,_FresnelScale,_FresnelScale,_FresnelScale))))).x;
// ne r1.zw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[164].yyyx
r1.zw=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_FresnelInvert,_FresnelInvert,_FresnelInvert,_FresnelColorAdditive)))*0xffffffffu).zw;
// add r4.x, -r1.x, l(0x3f800000)
r4.x=(asuint((-(asfloat(r1.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r1.x, r1.z, r4.x, r1.x
r1.x=(uint4((r1.zzzz).x!=0u?(r4.xxxx).x:(r1.xxxx).x,(r1.zzzz).y!=0u?(r4.xxxx).y:(r1.xxxx).y,(r1.zzzz).z!=0u?(r4.xxxx).z:(r1.xxxx).z,(r1.zzzz).w!=0u?(r4.xxxx).w:(r1.xxxx).w)).x;
// add r4.xyz, r3.xyzx, cb0[163].xyzx
r4.xyz=(asuint((asfloat(r3.xyzx))+(float4(_FresnelColor.x,_FresnelColor.y,_FresnelColor.z,_FresnelColor.x)))).xyz;
// mul r5.xyz, r3.xyzx, cb0[163].xyzx
r5.xyz=(asuint((asfloat(r3.xyzx))*(float4(_FresnelColor.x,_FresnelColor.y,_FresnelColor.z,_FresnelColor.x)))).xyz;
// movc r4.xyz, r1.wwww, r4.xyzx, r5.xyzx
r4.xyz=(uint4((r1.wwww).x!=0u?(r4.xyzx).x:(r5.xyzx).x,(r1.wwww).y!=0u?(r4.xyzx).y:(r5.xyzx).y,(r1.wwww).z!=0u?(r4.xyzx).z:(r5.xyzx).z,(r1.wwww).w!=0u?(r4.xyzx).w:(r5.xyzx).w)).xyz;
// add r4.xyz, -r3.xyzx, r4.xyzx
r4.xyz=(asuint((-(asfloat(r3.xyzx)))+(asfloat(r4.xyzx)))).xyz;
// mad r3.xyz, r1.xxxx, r4.xyzx, r3.xyzx
r3.xyz=(asuint(mad(asfloat(r1.xxxx),asfloat(r4.xyzx),asfloat(r3.xyzx)))).xyz;
// endif
}
// lt r1.x, l(0x3f000000), cb0[165].y
r1.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(_ColorBlendHDRProtect,_ColorBlendHDRProtect,_ColorBlendHDRProtect,_ColorBlendHDRProtect)))*0xffffffffu).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// max r4.xyz, r3.xyzx, l(0x00000000, 0x00000000, 0x00000000, 0x00000000)
r4.xyz=(asuint(max(asfloat(r3.xyzx),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).xyz;
// max r1.z, r4.y, r4.x
r1.z=(asuint(max(asfloat(r4.yyyy),asfloat(r4.xxxx)))).z;
// max r1.z, r4.z, r1.z
r1.z=(asuint(max(asfloat(r4.zzzz),asfloat(r1.zzzz)))).z;
// max r1.z, r1.z, l(0x3f800000)
r1.z=(asuint(max(asfloat(r1.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// rcp r1.w, r1.z
r1.w=(asuint(rcp(asfloat(r1.zzzz)))).w;
// mul r3.xyz, r1.wwww, r4.xyzx
r3.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r4.xyzx)))).xyz;
// else
} else {
// mov r1.z, l(0x3f800000)
r1.z=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z;
// endif
}
// add r4.xyz, -r3.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r4.xyz=(asuint((-(asfloat(r3.xyzx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// max r0.yzw, r0.yyzw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000)
r0.yzw=(asuint(max(asfloat(r0.yyzw),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).yzw;
// max r1.w, r0.z, r0.y
r1.w=(asuint(max(asfloat(r0.zzzz),asfloat(r0.yyyy)))).w;
// max r1.w, r0.w, r1.w
r1.w=(asuint(max(asfloat(r0.wwww),asfloat(r1.wwww)))).w;
// max r1.w, r1.w, l(0x3f800000)
r1.w=(asuint(max(asfloat(r1.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// rcp r5.x, r1.w
r5.x=(asuint(rcp(asfloat(r1.wwww)))).x;
// mul r5.xyz, r0.yzwy, r5.xxxx
r5.xyz=(asuint((asfloat(r0.yzwy))*(asfloat(r5.xxxx)))).xyz;
// else
} else {
// mov r5.xyz, r0.yzwy
r5.xyz=(r0.yzwy).xyz;
// mov r1.w, l(0x3f800000)
r1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// endif
}
// add r6.yzw, -r5.xxyz, l(0x00000000, 0x3f800000, 0x3f800000, 0x3f800000)
r6.yzw=(asuint((-(asfloat(r5.xxyz)))+(asfloat(uint4(0x00000000u,0x3f800000u,0x3f800000u,0x3f800000u))))).yzw;
// mul r6.yzw, r4.xxyz, r6.yyzw
r6.yzw=(asuint((asfloat(r4.xxyz))*(asfloat(r6.yyzw)))).yzw;
// mad r6.yzw, -r6.yyzw, l(0x00000000, 0x40000000, 0x40000000, 0x40000000), l(0x00000000, 0x3f800000, 0x3f800000, 0x3f800000)
r6.yzw=(asuint(mad(-(asfloat(r6.yyzw)),asfloat(uint4(0x00000000u,0x40000000u,0x40000000u,0x40000000u)),asfloat(uint4(0x00000000u,0x3f800000u,0x3f800000u,0x3f800000u))))).yzw;
// mul r7.xyz, r3.xyzx, r5.xyzx
r7.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r5.xyzx)))).xyz;
// ge r5.xyz, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), r5.xyzx
r5.xyz=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)))>=(asfloat(r5.xyzx)))*0xffffffffu).xyz;
// and r5.xyz, r5.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r5.xyz=((r5.xyzx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))).xyz;
// mad r7.xyz, r7.xyzx, l(0x40000000, 0x40000000, 0x40000000, 0x00000000), -r6.yzwy
r7.xyz=(asuint(mad(asfloat(r7.xyzx),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x00000000u)),-(asfloat(r6.yzwy))))).xyz;
// mad r5.xyz, r5.xyzx, r7.xyzx, r6.yzwy
r5.xyz=(asuint(mad(asfloat(r5.xyzx),asfloat(r7.xyzx),asfloat(r6.yzwy)))).xyz;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// max r1.w, r1.w, r1.z
r1.w=(asuint(max(asfloat(r1.wwww),asfloat(r1.zzzz)))).w;
// mad r6.yzw, r5.xxyz, r1.wwww, -r0.yyzw
r6.yzw=(asuint(mad(asfloat(r5.xxyz),asfloat(r1.wwww),-(asfloat(r0.yyzw))))).yzw;
// mad r0.yzw, r2.wwww, r6.yyzw, r0.yyzw
r0.yzw=(asuint(mad(asfloat(r2.wwww),asfloat(r6.yyzw),asfloat(r0.yyzw)))).yzw;
// max r13.xyz, r13.xyzx, l(0x00000000, 0x00000000, 0x00000000, 0x00000000)
r13.xyz=(asuint(max(asfloat(r13.xyzx),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).xyz;
// max r1.w, r13.y, r13.x
r1.w=(asuint(max(asfloat(r13.yyyy),asfloat(r13.xxxx)))).w;
// max r1.w, r13.z, r1.w
r1.w=(asuint(max(asfloat(r13.zzzz),asfloat(r1.wwww)))).w;
// max r1.w, r1.w, l(0x3f800000)
r1.w=(asuint(max(asfloat(r1.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// rcp r5.w, r1.w
r5.w=(asuint(rcp(asfloat(r1.wwww)))).w;
// mul r6.yzw, r5.wwww, r13.xxyz
r6.yzw=(asuint((asfloat(r5.wwww))*(asfloat(r13.xxyz)))).yzw;
// else
} else {
// add r5.xyz, -r0.yzwy, r5.xyzx
r5.xyz=(asuint((-(asfloat(r0.yzwy)))+(asfloat(r5.xyzx)))).xyz;
// mad r0.yzw, r2.wwww, r5.xxyz, r0.yyzw
r0.yzw=(asuint(mad(asfloat(r2.wwww),asfloat(r5.xxyz),asfloat(r0.yyzw)))).yzw;
// mov r6.yzw, r13.xxyz
r6.yzw=(r13.xxyz).yzw;
// mov r1.w, l(0x3f800000)
r1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// endif
}
// add r5.xyz, -r6.yzwy, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r5.xyz=(asuint((-(asfloat(r6.yzwy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mul r4.xyz, r4.xyzx, r5.xyzx
r4.xyz=(asuint((asfloat(r4.xyzx))*(asfloat(r5.xyzx)))).xyz;
// mad r4.xyz, -r4.xyzx, l(0x40000000, 0x40000000, 0x40000000, 0x00000000), l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r4.xyz=(asuint(mad(-(asfloat(r4.xyzx)),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x00000000u)),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mul r3.xyz, r3.xyzx, r6.yzwy
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r6.yzwy)))).xyz;
// ge r5.xyz, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), r6.yzwy
r5.xyz=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)))>=(asfloat(r6.yzwy)))*0xffffffffu).xyz;
// and r5.xyz, r5.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r5.xyz=((r5.xyzx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))).xyz;
// mad r3.xyz, r3.xyzx, l(0x40000000, 0x40000000, 0x40000000, 0x00000000), -r4.xyzx
r3.xyz=(asuint(mad(asfloat(r3.xyzx),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x00000000u)),-(asfloat(r4.xyzx))))).xyz;
// mad r3.xyz, r5.xyzx, r3.xyzx, r4.xyzx
r3.xyz=(asuint(mad(asfloat(r5.xyzx),asfloat(r3.xyzx),asfloat(r4.xyzx)))).xyz;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// max r1.x, r1.w, r1.z
r1.x=(asuint(max(asfloat(r1.wwww),asfloat(r1.zzzz)))).x;
// mad r1.xzw, r3.xxyz, r1.xxxx, -r13.xxyz
r1.xzw=(asuint(mad(asfloat(r3.xxyz),asfloat(r1.xxxx),-(asfloat(r13.xxyz))))).xzw;
// mad r13.xyz, r2.wwww, r1.xzwx, r13.xyzx
r13.xyz=(asuint(mad(asfloat(r2.wwww),asfloat(r1.xzwx),asfloat(r13.xyzx)))).xyz;
// else
} else {
// add r1.xzw, -r13.xxyz, r3.xxyz
r1.xzw=(asuint((-(asfloat(r13.xxyz)))+(asfloat(r3.xxyz)))).xzw;
// mad r13.xyz, r2.wwww, r1.xzwx, r13.xyzx
r13.xyz=(asuint(mad(asfloat(r2.wwww),asfloat(r1.xzwx),asfloat(r13.xyzx)))).xyz;
// endif
}
// endif
}
// mul r0.x, r0.x, cb0[263].x
r0.x=(asuint((asfloat(r0.xxxx))*(float4(_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower)))).x;
// exp r0.x, r0.x
r0.x=(asuint(exp2(asfloat(r0.xxxx)))).x;
// max r1.xzw, cb0[261].xxyz, cb0[262].xxyz
r1.xzw=(asuint(max(float4(_ElementRimColor.x,_ElementRimColor.x,_ElementRimColor.y,_ElementRimColor.z),float4(_HitColor.x,_HitColor.x,_HitColor.y,_HitColor.z)))).xzw;
// mul r1.xzw, r0.xxxx, r1.xxzw
r1.xzw=(asuint((asfloat(r0.xxxx))*(asfloat(r1.xxzw)))).xzw;
// mad r0.xyz, r1.xzwx, cb0[263].yyyy, r0.yzwy
r0.xyz=(asuint(mad(asfloat(r1.xzwx),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r0.yzwy)))).xyz;
// add r2.w, -r4.w, l(0x3f800000)
r2.w=(asuint((-(asfloat(r4.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r2.w, cb0[263].z, r2.w, r4.w
r2.w=(asuint(mad(float4(_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp),asfloat(r2.wwww),asfloat(r4.wwww)))).w;
// mad r1.xzw, r1.xxzw, cb0[263].yyyy, r13.xxyz
r1.xzw=(asuint(mad(asfloat(r1.xxzw),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r13.xxyz)))).xzw;
// lt r2.w, l(0x3c23d70a), r2.w
r2.w=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r2.wwww)))*0xffffffffu).w;
// add r3.x, r9.x, l(0xba83126f)
r3.x=(asuint((asfloat(r9.xxxx))+(asfloat(uint4(0xba83126fu,0xba83126fu,0xba83126fu,0xba83126fu))))).x;
// lt r3.x, r3.x, l(0x00000000)
r3.x=(uint4((asfloat(r3.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// discard_nz r3.x
if((r3.xxxx).x!=0u) discard;
// ge r3.x, cb0[165].w, l(0x3a83126f)
r3.x=(uint4((float4(_WeaponBPDissolveValue,_WeaponBPDissolveValue,_WeaponBPDissolveValue,_WeaponBPDissolveValue))>=(asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))*0xffffffffu).x;
// if_nz r3.x
if((r3.xxxx).x!=0u) {
// div r3.xy, v5.xyxx, v5.wwww
r3.xy=(asuint((v5.xyxx)/(v5.wwww))).xy;
// dp3 r3.z, cb3[0].xyzx, cb3[0].xyzx
r3.z=(asuint(dot((float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0])).xyz,(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0])).xyz).xxxx)).z;
// sqrt r4.x, r3.z
r4.x=(asuint(sqrt(asfloat(r3.zzzz)))).x;
// dp3 r3.z, cb3[1].xyzx, cb3[1].xyzx
r3.z=(asuint(dot((float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])).xyz,(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])).xyz).xxxx)).z;
// sqrt r4.y, r3.z
r4.y=(asuint(sqrt(asfloat(r3.zzzz)))).y;
// dp3 r3.z, cb3[2].xyzx, cb3[2].xyzx
r3.z=(asuint(dot((float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2])).xyz,(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2])).xyz).xxxx)).z;
// sqrt r4.z, r3.z
r4.z=(asuint(sqrt(asfloat(r3.zzzz)))).z;
// dp3 r3.z, r4.xyzx, l(0x3eaaaaab, 0x3eaaaaab, 0x3eaaaaab, 0x00000000)
r3.z=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(uint4(0x3eaaaaabu,0x3eaaaaabu,0x3eaaaaabu,0x00000000u))).xyz).xxxx)).z;
// add r4.xyz, cb1[5].xyzx, -cb3[3].xyzx
r4.xyz=(asuint((float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))+(-(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3]))))).xyz;
// dp3 r4.x, r4.xyzx, r4.xyzx
r4.x=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).x;
// sqrt r4.x, r4.x
r4.x=(asuint(sqrt(asfloat(r4.xxxx)))).x;
// div r4.y, l(0x401a7efa), cb2[7].y
r4.y=(asuint((asfloat(uint4(0x401a7efau,0x401a7efau,0x401a7efau,0x401a7efau)))/(float4(unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1])))).y;
// mul r4.x, r4.y, r4.x
r4.x=(asuint((asfloat(r4.yyyy))*(asfloat(r4.xxxx)))).x;
// max r3.z, r3.z, l(0x3727c5ac)
r3.z=(asuint(max(asfloat(r3.zzzz),asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu))))).z;
// div r3.z, r4.x, r3.z
r3.z=(asuint((asfloat(r4.xxxx))/(asfloat(r3.zzzz)))).z;
// mul r4.xyz, cb3[3].yyyy, cb4[18].xywx
r4.xyz=(asuint((float4(unity_ObjectToWorld[1][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[1][3]))*(float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[3][1],unity_MatrixVP[0][1])))).xyz;
// mad r4.xyz, cb4[17].xywx, cb3[3].xxxx, r4.xyzx
r4.xyz=(asuint(mad(float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[3][0],unity_MatrixVP[0][0]),float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[0][3]),asfloat(r4.xyzx)))).xyz;
// mad r4.xyz, cb4[19].xywx, cb3[3].zzzz, r4.xyzx
r4.xyz=(asuint(mad(float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[3][2],unity_MatrixVP[0][2]),float4(unity_ObjectToWorld[2][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[2][3]),asfloat(r4.xyzx)))).xyz;
// add r4.xyz, r4.xyzx, cb4[20].xywx
r4.xyz=(asuint((asfloat(r4.xyzx))+(float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[3][3],unity_MatrixVP[0][3])))).xyz;
// div r4.xy, r4.xyxx, r4.zzzz
r4.xy=(asuint((asfloat(r4.xyxx))/(asfloat(r4.zzzz)))).xy;
// mad r4.xy, r4.xyxx, l(0x3f000000, 0xbf000000, 0x00000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x00000000, 0x00000000)
r4.xy=(asuint(mad(asfloat(r4.xyxx),asfloat(uint4(0x3f000000u,0xbf000000u,0x00000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x00000000u,0x00000000u))))).xy;
// add r4.yz, r3.xxyx, -r4.xxyx
r4.yz=(asuint((asfloat(r3.xxyx))+(-(asfloat(r4.xxyx))))).yz;
// div r3.x, cb1[7].x, cb1[7].y
r3.x=(asuint((float4(_ScreenParams.x,_ScreenParams.x,_ScreenParams.x,_ScreenParams.x))/(float4(_ScreenParams.y,_ScreenParams.y,_ScreenParams.y,_ScreenParams.y)))).x;
// mul r4.x, r3.x, r4.y
r4.x=(asuint((asfloat(r3.xxxx))*(asfloat(r4.yyyy)))).x;
// mul r3.xy, r3.zzzz, r4.xzxx
r3.xy=(asuint((asfloat(r3.zzzz))*(asfloat(r4.xzxx)))).xy;
// mul r3.z, cb0[166].y, cb0[166].x
r3.z=(asuint((float4(_WeaponBPDissolveDensity,_WeaponBPDissolveDensity,_WeaponBPDissolveDensity,_WeaponBPDissolveDensity))*(float4(_WeaponBPDissolveTriGridScale,_WeaponBPDissolveTriGridScale,_WeaponBPDissolveTriGridScale,_WeaponBPDissolveTriGridScale)))).z;
// mul r3.xy, r3.zzzz, r3.xyxx
r3.xy=(asuint((asfloat(r3.zzzz))*(asfloat(r3.xyxx)))).xy;
// mul r4.xy, cb0[168].xyxx, cb1[0].yyyy
r4.xy=(asuint((float4(_WeaponBPDissolveTriGridUVSpeed.x,_WeaponBPDissolveTriGridUVSpeed.y,_WeaponBPDissolveTriGridUVSpeed.x,_WeaponBPDissolveTriGridUVSpeed.x))*(float4(_Time.y,_Time.y,_Time.y,_Time.y)))).xy;
// mad r3.xy, r3.xyxx, cb0[167].xyxx, r4.xyxx
r3.xy=(asuint(mad(asfloat(r3.xyxx),float4(_WeaponBPDissolveTriGridUVScale.x,_WeaponBPDissolveTriGridUVScale.y,_WeaponBPDissolveTriGridUVScale.x,_WeaponBPDissolveTriGridUVScale.x),asfloat(r4.xyxx)))).xy;
// mul r3.z, r3.y, l(0x3f93cd36)
r3.z=(asuint((asfloat(r3.yyyy))*(asfloat(uint4(0x3f93cd36u,0x3f93cd36u,0x3f93cd36u,0x3f93cd36u))))).z;
// mad r3.x, -r3.y, l(0x3f13cd36), r3.x
r3.x=(asuint(mad(-(asfloat(r3.yyyy)),asfloat(uint4(0x3f13cd36u,0x3f13cd36u,0x3f13cd36u,0x3f13cd36u)),asfloat(r3.xxxx)))).x;
// round_ni r4.xy, r3.xzxx
r4.xy=(asuint(floor(asfloat(r3.xzxx)))).xy;
// frc r3.xy, r3.xzxx
r3.xy=(asuint(frac(asfloat(r3.xzxx)))).xy;
// add r3.x, r3.y, r3.x
r3.x=(asuint((asfloat(r3.yyyy))+(asfloat(r3.xxxx)))).x;
// ge r3.x, r3.x, l(0x3f800000)
r3.x=(uint4((asfloat(r3.xxxx))>=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// and r3.x, r3.x, l(0x3f000000)
r3.x=((r3.xxxx)&(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))).x;
// mov r3.y, l(0x00000000)
r3.y=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y;
// add r3.xy, r3.xyxx, r4.xyxx
r3.xy=(asuint((asfloat(r3.xyxx))+(asfloat(r4.xyxx)))).xy;
// mul r4.xy, r3.xyxx, l(0x3c800000, 0x3c800000, 0x00000000, 0x00000000)
r4.xy=(asuint((asfloat(r3.xyxx))*(asfloat(uint4(0x3c800000u,0x3c800000u,0x00000000u,0x00000000u))))).xy;
// round_ni r4.xy, r4.xyxx
r4.xy=(asuint(floor(asfloat(r4.xyxx)))).xy;
// mad r4.xy, -r4.xyxx, l(0x42800000, 0x42800000, 0x00000000, 0x00000000), r3.xyxx
r4.xy=(asuint(mad(-(asfloat(r4.xyxx)),asfloat(uint4(0x42800000u,0x42800000u,0x00000000u,0x00000000u)),asfloat(r3.xyxx)))).xy;
// mul r5.xyzw, r4.xxyy, l(0x3e19999a, 0x3fc00000, 0x3e19999a, 0x3fc00000)
r5.xyzw=(asuint((asfloat(r4.xxyy))*(asfloat(uint4(0x3e19999au,0x3fc00000u,0x3e19999au,0x3fc00000u))))).xyzw;
// round_ni r5.xyzw, r5.zwxy
r5.xyzw=(asuint(floor(asfloat(r5.zwxy)))).xyzw;
// mov r4.zw, r5.zzzw
r4.zw=(r5.zzzw).zw;
// mov r5.z, r4.y
r5.z=(r4.yyyy).z;
// mul r3.xyz, r5.xyzx, l(0x439bd99a, 0x439bd99a, 0x439bd99a, 0x00000000)
r3.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(uint4(0x439bd99au,0x439bd99au,0x439bd99au,0x00000000u))))).xyz;
// mad r3.xyz, r4.zwxz, l(0x42fe3333, 0x42fe3333, 0x42fe3333, 0x00000000), r3.xyzx
r3.xyz=(asuint(mad(asfloat(r4.zwxz),asfloat(uint4(0x42fe3333u,0x42fe3333u,0x42fe3333u,0x00000000u)),asfloat(r3.xyzx)))).xyz;
// add r4.xyz, r4.zwxz, l(0x41bb999a, 0x41bb999a, 0x41bb999a, 0x00000000)
r4.xyz=(asuint((asfloat(r4.zwxz))+(asfloat(uint4(0x41bb999au,0x41bb999au,0x41bb999au,0x00000000u))))).xyz;
// add r5.xyz, r5.xyzx, l(0x41bb999a, 0x41bb999a, 0x41bb999a, 0x00000000)
r5.xyz=(asuint((asfloat(r5.xyzx))+(asfloat(uint4(0x41bb999au,0x41bb999au,0x41bb999au,0x00000000u))))).xyz;
// mul r5.xyz, r5.xyzx, l(0x43374ccd, 0x43374ccd, 0x43374ccd, 0x00000000)
r5.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(uint4(0x43374ccdu,0x43374ccdu,0x43374ccdu,0x00000000u))))).xyz;
// mad r4.xyz, r4.xyzx, l(0x4386c000, 0x4386c000, 0x4386c000, 0x00000000), r5.xyzx
r4.xyz=(asuint(mad(asfloat(r4.xyzx),asfloat(uint4(0x4386c000u,0x4386c000u,0x4386c000u,0x00000000u)),asfloat(r5.xyzx)))).xyz;
// mul r3.xyz, r3.xyzx, r4.xyzx
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r4.xyzx)))).xyz;
// mul r3.xyz, r3.xyzx, l(0x38991794, 0x38991794, 0x38991794, 0x00000000)
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(uint4(0x38991794u,0x38991794u,0x38991794u,0x00000000u))))).xyz;
// frc r3.xyz, r3.xyzx
r3.xyz=(asuint(frac(asfloat(r3.xyzx)))).xyz;
// dp3 r3.x, r3.xyzx, l(0x3e99999a, 0x3e99999a, 0x3ecccccd, 0x00000000)
r3.x=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(uint4(0x3e99999au,0x3e99999au,0x3ecccccdu,0x00000000u))).xyz).xxxx)).x;
// mul r3.y, cb0[169].x, cb1[0].y
r3.y=(asuint((float4(_WeaponBPDissolveFillSpeed,_WeaponBPDissolveFillSpeed,_WeaponBPDissolveFillSpeed,_WeaponBPDissolveFillSpeed))*(float4(_Time.y,_Time.y,_Time.y,_Time.y)))).y;
// frc r3.y, r3.y
r3.y=(asuint(frac(asfloat(r3.yyyy)))).y;
// add r3.x, r3.y, r3.x
r3.x=(asuint((asfloat(r3.yyyy))+(asfloat(r3.xxxx)))).x;
// mul r3.x, r3.x, cb0[169].y
r3.x=(asuint((asfloat(r3.xxxx))*(float4(_WeaponBPDissolveFillFrequency,_WeaponBPDissolveFillFrequency,_WeaponBPDissolveFillFrequency,_WeaponBPDissolveFillFrequency)))).x;
// frc r3.x, r3.x
r3.x=(asuint(frac(asfloat(r3.xxxx)))).x;
// mad r3.x, r3.x, l(0x40000000), l(0xbf800000)
r3.x=(asuint(mad(asfloat(r3.xxxx),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).x;
// mul r3.y, |r3.x|, |r3.x|
r3.y=(asuint((abs(asfloat(r3.xxxx)))*(abs(asfloat(r3.xxxx))))).y;
// mad r3.x, -|r3.x|, l(0x40000000), l(0x40400000)
r3.x=(asuint(mad(-(abs(asfloat(r3.xxxx))),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r3.z, cb0[165].w, l(0x3f8020c5)
r3.z=(asuint((float4(_WeaponBPDissolveValue,_WeaponBPDissolveValue,_WeaponBPDissolveValue,_WeaponBPDissolveValue))*(asfloat(uint4(0x3f8020c5u,0x3f8020c5u,0x3f8020c5u,0x3f8020c5u))))).z;
// mad r3.x, r3.y, r3.x, -r3.z
r3.x=(asuint(mad(asfloat(r3.yyyy),asfloat(r3.xxxx),-(asfloat(r3.zzzz))))).x;
// lt r3.y, r3.x, l(0x00000000)
r3.y=(uint4((asfloat(r3.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).y;
// discard_nz r3.y
if((r3.yyyy).x!=0u) discard;
// max r3.y, cb0[169].z, l(0x3a83126f)
r3.y=(asuint(max(float4(_WeaponBPDissolveEdgeWidth,_WeaponBPDissolveEdgeWidth,_WeaponBPDissolveEdgeWidth,_WeaponBPDissolveEdgeWidth),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).y;
// div_sat r3.x, r3.x, r3.y
r3.x=(asuint(saturate((asfloat(r3.xxxx))/(asfloat(r3.yyyy))))).x;
// add r3.x, -r3.x, l(0x3f800000)
r3.x=(asuint((-(asfloat(r3.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r0.xyz, r3.xxxx, cb0[170].xyzx, r0.xyzx
r0.xyz=(asuint(mad(asfloat(r3.xxxx),float4(_WeaponBPDissolveEdgeColor.x,_WeaponBPDissolveEdgeColor.y,_WeaponBPDissolveEdgeColor.z,_WeaponBPDissolveEdgeColor.x),asfloat(r0.xyzx)))).xyz;
// endif
}
// max r3.x, r0.z, r0.y
r3.x=(asuint(max(asfloat(r0.zzzz),asfloat(r0.yyyy)))).x;
// max r4.w, r0.x, r3.x
r4.w=(asuint(max(asfloat(r0.xxxx),asfloat(r3.xxxx)))).w;
// lt r3.x, l(0x3f800000), r4.w
r3.x=(uint4((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))<(asfloat(r4.wwww)))*0xffffffffu).x;
// div r4.xyz, r0.xyzx, r4.wwww
r4.xyz=(asuint((asfloat(r0.xyzx))/(asfloat(r4.wwww)))).xyz;
// mov r0.w, l(0x3f800000)
r0.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r0.xyzw, r3.xxxx, r4.xyzw, r0.xyzw
r0.xyzw=(uint4((r3.xxxx).x!=0u?(r4.xyzw).x:(r0.xyzw).x,(r3.xxxx).y!=0u?(r4.xyzw).y:(r0.xyzw).y,(r3.xxxx).z!=0u?(r4.xyzw).z:(r0.xyzw).z,(r3.xxxx).w!=0u?(r4.xyzw).w:(r0.xyzw).w)).xyzw;
// mad r1.xzw, cb0[189].zzzz, r2.xxyz, r1.xxzw
r1.xzw=(asuint(mad(float4(_SpecualrInShaow,_SpecualrInShaow,_SpecualrInShaow,_SpecualrInShaow),asfloat(r2.xxyz),asfloat(r1.xxzw)))).xzw;
// ne r2.x, cb0[253].y, l(0x3f800000)
r2.x=(uint4((float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// if_nz r2.x
if((r2.xxxx).x!=0u) {
// mov_sat r2.x, cb0[253].y
r2.x=(asuint(saturate(asfloat(asuint(float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha)))))).x;
// mov r4.xyz, v8.xyzx
r4.xyz=(asuint(v8.xyzx)).xyz;
// mov r4.w, l(0x3f800000)
r4.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov r2.yz, l(0x00000000,0x3f800000,0x00000000,0x00000000)
r2.yz=(uint4(0x00000000u,0x3f800000u,0x00000000u,0x00000000u)).yz;
// loop
while(true) {
// uge r3.x, r2.z, cb0[253].x
r3.x=(uint4((r2.zzzz)>=(asuint(float4(asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount)))))*0xffffffffu).x;
// breakc_nz r3.x
if((r3.xxxx).x!=0u) break;
// dp4_sat r3.x, cb0[r2.z + 245].xyzw, r4.xyzw
r3.x=(asuint(saturate(dot((mhy_CharacterMainLocalLightClipPlanes[asint(r2.z)+0].xyzw).xyzw,(asfloat(r4.xyzw)).xyzw).xxxx))).x;
// mad r3.y, r3.x, l(0xc0000000), l(0x40400000)
r3.y=(asuint(mad(asfloat(r3.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).y;
// mul r3.x, r3.x, r3.x
r3.x=(asuint((asfloat(r3.xxxx))*(asfloat(r3.xxxx)))).x;
// mul r3.z, r3.x, r3.y
r3.z=(asuint((asfloat(r3.xxxx))*(asfloat(r3.yyyy)))).z;
// mad r3.x, -r3.y, r3.x, l(0x3f800000)
r3.x=(asuint(mad(-(asfloat(r3.yyyy)),asfloat(r3.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r3.x, r2.x, r3.x, r3.z
r3.x=(asuint(mad(asfloat(r2.xxxx),asfloat(r3.xxxx),asfloat(r3.zzzz)))).x;
// mul r2.y, r2.y, r3.x
r2.y=(asuint((asfloat(r2.yyyy))*(asfloat(r3.xxxx)))).y;
// iadd r2.z, r2.z, l(0x00000001)
r2.z=(asuint(asint(r2.zzzz)+asint(uint4(0x00000001u,0x00000001u,0x00000001u,0x00000001u)))).z;
// endloop
}
// else
} else {
// mov r2.y, l(0x3f800000)
r2.y=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y;
// endif
}
// movc r2.x, r2.w, l(0x3f800000), r2.y
r2.x=(uint4((r2.wwww).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r2.yyyy).x,(r2.wwww).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r2.yyyy).y,(r2.wwww).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r2.yyyy).z,(r2.wwww).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r2.yyyy).w)).x;
// add r0.xyz, r0.xyzx, -r1.xzwx
r0.xyz=(asuint((asfloat(r0.xyzx))+(-(asfloat(r1.xzwx))))).xyz;
// mad r0.xyz, r2.xxxx, r0.xyzx, r1.xzwx
r0.xyz=(asuint(mad(asfloat(r2.xxxx),asfloat(r0.xyzx),asfloat(r1.xzwx)))).xyz;
// add r2.xyz, -r0.xyzx, r1.xzwx
r2.xyz=(asuint((-(asfloat(r0.xyzx)))+(asfloat(r1.xzwx)))).xyz;
// mad r2.xyz, cb0[244].xxxx, r2.xyzx, r0.xyzx
r2.xyz=(asuint(mad(float4(mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight),asfloat(r2.xyzx),asfloat(r0.xyzx)))).xyz;
// movc r1.xyz, r1.yyyy, r2.xyzx, r1.xzwx
r1.xyz=(uint4((r1.yyyy).x!=0u?(r2.xyzx).x:(r1.xzwx).x,(r1.yyyy).y!=0u?(r2.xyzx).y:(r1.xzwx).y,(r1.yyyy).z!=0u?(r2.xyzx).z:(r1.xzwx).z,(r1.yyyy).w!=0u?(r2.xyzx).w:(r1.xzwx).w)).xyz;
// mul r0.w, r0.w, l(0x3d4ccccd)
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))).w;
// min r0.w, r0.w, l(0x3f800000)
r0.w=(asuint(min(asfloat(r0.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// sqrt o1.w, r0.w
o1.w=(asuint(sqrt(asfloat(r0.wwww)))).w;
// add_sat r0.w, r3.w, r12.x
r0.w=(asuint(saturate((asfloat(r3.wwww))+(asfloat(r12.xxxx))))).w;
// dp3 r1.w, r0.xyzx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r1.w=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).w;
// add r2.xyz, -r0.xyzx, r1.wwww
r2.xyz=(asuint((-(asfloat(r0.xyzx)))+(asfloat(r1.wwww)))).xyz;
// mad o1.xyz, cb0[299].zzzz, r2.xyzx, r0.xyzx
o1.xyz=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r2.xyzx),asfloat(r0.xyzx)))).xyz;
// dp3 r0.x, r1.xyzx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r0.x=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).x;
// add r0.xyz, -r1.xyzx, r0.xxxx
r0.xyz=(asuint((-(asfloat(r1.xyzx)))+(asfloat(r0.xxxx)))).xyz;
// mad r0.xyz, cb0[299].zzzz, r0.xyzx, r1.xyzx
r0.xyz=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r0.xyzx),asfloat(r1.xyzx)))).xyz;
// ftou r1.x, cb0[227].x
r1.x=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).x;
// mad o0.xyz, v7.xyzx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(v7.xyzx,asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// and r1.x, r1.x, l(0x0000000f)
r1.x=((r1.xxxx)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// utof r1.x, r1.x
r1.x=(asuint(float4(r1.xxxx))).x;
// mul o5.x, r1.x, l(0x3b808081)
o5.x=(asuint((asfloat(r1.xxxx))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[172].x
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).x;
// mul r1.y, cb0[172].y, l(0x3b808081)
r1.y=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).y;
// movc o2.z, r1.x, r1.y, r0.z
o2.z=(uint4((r1.xxxx).x!=0u?(r1.yyyy).x:(r0.zzzz).x,(r1.xxxx).y!=0u?(r1.yyyy).y:(r0.zzzz).y,(r1.xxxx).z!=0u?(r1.yyyy).z:(r0.zzzz).z,(r1.xxxx).w!=0u?(r1.yyyy).w:(r0.zzzz).w)).z;
// and o0.w, r6.x, l(0x3eaa7efa)
o0.w=((r6.xxxx)&(uint4(0x3eaa7efau,0x3eaa7efau,0x3eaa7efau,0x3eaa7efau))).w;
// mov o2.xy, r0.xyxx
o2.xy=(r0.xyxx).xy;
// mov o2.w, r0.w
o2.w=(r0.wwww).w;
// mov o3.x, l(0x3c808081)
o3.x=(uint4(0x3c808081u,0x3c808081u,0x3c808081u,0x3c808081u)).x;
// mov o4.x, r0.w
o4.x=(r0.wwww).x;
// ret
SourceGBuffer result;
result.value0=asfloat(o0);
result.value1=asfloat(o1);
result.value2=asfloat(o2);
result.value3=asfloat(o3);
result.value4=asfloat(o4);
result.value5=asfloat(o5);
return result;
}
float4 SourceDeferred(SourceGBuffer g,float4 v1,float3 ray,float sourceDeviceDepth) {
float4 v2=float4(ray,0);
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,r8=0,r9=0,r10=0,r11=0,r12=0,r13=0,r14=0,r15=0,r16=0,r17=0,r18=0,r19=0,r20=0,r21=0,r22=0,r23=0,r24=0,r25=0,r26=0,r27=0,o0=0;
// ftoi r0.xy, v1.zwzz
r0.xy=(asuint(int4(v1.zwzz))).xy;
// round_ne r0.z, cb0[159].w
r0.z=(asuint(round(float4(_IsRenderingHalfResShell,_IsRenderingHalfResShell,_IsRenderingHalfResShell,_IsRenderingHalfResShell)))).z;
// ftoi r0.z, r0.z
r0.z=(asuint(int4(asfloat(r0.zzzz)))).z;
// ishr r0.xy, r0.xyxx, r0.zzzz
r0.xy=(asuint(asint(r0.xyxx)>>(r0.zzzz&31u))).xy;
// mov r0.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
r0.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// ld_indexable(texture2d)(float,float,float,float) r1.xyz, r0.xyww, t1.xyzw
r1.xyz=asuint((g.value0).xyzw).xyz;
// ld_indexable(texture2d)(float,float,float,float) r2.xyzw, r0.xyww, t2.xyzw
r2.xyzw=asuint((g.value1).xyzw).xyzw;
// ld_indexable(texture2d)(float,float,float,float) r3.xyz, r0.xyww, t3.xyzw
r3.xyz=asuint((g.value2).xyzw).xyz;
// mad r1.xyz, r1.xyzx, l(0x40000000, 0x40000000, 0x40000000, 0x00000000), l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r1.xyz=(asuint(mad(asfloat(r1.xyzx),asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x00000000u)),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// dp3 r1.w, r1.xyzx, r1.xyzx
r1.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r1.xyz, r1.wwww, r1.xyzx
r1.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r1.xyzx)))).xyz;
// ld_indexable(texture2d)(float,float,float,float) r1.w, r0.xyww, t5.yzwx
r1.w=asuint((g.value4).yzwx).w;
// ld_indexable(texture2d)(float,float,float,float) r3.w, r0.xyww, t4.yzwx
r3.w=asuint((g.value3).yzwx).w;
// mad r3.w, r3.w, l(0x437f0000), l(0x3f000000)
r3.w=(asuint(mad(asfloat(r3.wwww),asfloat(uint4(0x437f0000u,0x437f0000u,0x437f0000u,0x437f0000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// ftou r3.w, r3.w
r3.w=(uint4(asfloat(r3.wwww))).w;
// and r3.w, r3.w, l(0xffffff3f)
r3.w=((r3.wwww)&(uint4(0xffffff3fu,0xffffff3fu,0xffffff3fu,0xffffff3fu))).w;
// ld_indexable(texture2d)(float,float,float,float) r0.x, r0.xyzw, t6.xyzw
r0.x=asuint((g.value5).xyzw).x;
// mad r0.x, r0.x, l(0x437f0000), l(0x3f000000)
r0.x=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0x437f0000u,0x437f0000u,0x437f0000u,0x437f0000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// ftou r0.x, r0.x
r0.x=(uint4(asfloat(r0.xxxx))).x;
// and r0.x, r0.x, l(0x0000000f)
r0.x=((r0.xxxx)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// sample_indexable(texture2d)(float,float,float,float) r0.y, v1.xyxx, t0.yxzw, s2
r0.y=asuint((sourceDeviceDepth.xxxx).yxzw).y;
// mad r0.y, cb1[8].x, r0.y, cb1[8].y
r0.y=(asuint(mad(float4(_ZBufferParams.x,_ZBufferParams.x,_ZBufferParams.x,_ZBufferParams.x),asfloat(r0.yyyy),float4(_ZBufferParams.y,_ZBufferParams.y,_ZBufferParams.y,_ZBufferParams.y)))).y;
// div r0.y, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r0.y
r0.y=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r0.yyyy)))).y;
// mul r0.z, r2.w, l(0x41a00000)
r0.z=(asuint((asfloat(r2.wwww))*(asfloat(uint4(0x41a00000u,0x41a00000u,0x41a00000u,0x41a00000u))))).z;
// mul r0.z, r2.w, r0.z
r0.z=(asuint((asfloat(r2.wwww))*(asfloat(r0.zzzz)))).z;
// ieq r0.x, r0.x, l(0x0000000f)
r0.x=(uint4(asint(r0.xxxx)==asint(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu)))*0xffffffffu).x;
// lt r0.w, l(0x00000000), r1.w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(asfloat(r1.wwww)))*0xffffffffu).w;
// mul r4.x, r1.w, l(0x41a00000)
r4.x=(asuint((asfloat(r1.wwww))*(asfloat(uint4(0x41a00000u,0x41a00000u,0x41a00000u,0x41a00000u))))).x;
// mul r4.x, r1.w, r4.x
r4.x=(asuint((asfloat(r1.wwww))*(asfloat(r4.xxxx)))).x;
// max r4.x, r4.x, l(0x3f800000)
r4.x=(asuint(max(asfloat(r4.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r4.x, r0.x, r4.x, r0.z
r4.x=(uint4((r0.xxxx).x!=0u?(r4.xxxx).x:(r0.zzzz).x,(r0.xxxx).y!=0u?(r4.xxxx).y:(r0.zzzz).y,(r0.xxxx).z!=0u?(r4.xxxx).z:(r0.zzzz).z,(r0.xxxx).w!=0u?(r4.xxxx).w:(r0.zzzz).w)).x;
// mad r5.xyz, v2.xyzx, r0.yyyy, cb1[5].xyzx
r5.xyz=(asuint(mad(v2.xyzx,asfloat(r0.yyyy),float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// lt r4.y, cb3[0].w, l(0x3f000000)
r4.y=(uint4((float4(_WorldSpaceLightPos0.w,_WorldSpaceLightPos0.w,_WorldSpaceLightPos0.w,_WorldSpaceLightPos0.w))<(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))*0xffffffffu).y;
// mad r6.xyz, -r5.xyzx, cb3[0].wwww, cb3[0].xyzx
r6.xyz=(asuint(mad(-(asfloat(r5.xyzx)),float4(_WorldSpaceLightPos0.w,_WorldSpaceLightPos0.w,_WorldSpaceLightPos0.w,_WorldSpaceLightPos0.w),float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.x)))).xyz;
// dp3 r4.z, r6.xyzx, r6.xyzx
r4.z=(asuint(dot((asfloat(r6.xyzx)).xyz,(asfloat(r6.xyzx)).xyz).xxxx)).z;
// rsq r4.z, r4.z
r4.z=(asuint(rsqrt(asfloat(r4.zzzz)))).z;
// mul r6.xyz, r4.zzzz, r6.xyzx
r6.xyz=(asuint((asfloat(r4.zzzz))*(asfloat(r6.xyzx)))).xyz;
// movc r4.yzw, r4.yyyy, cb3[0].xxyz, r6.xxyz
r4.yzw=(uint4((r4.yyyy).x!=0u?(asuint(float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z))).x:(r6.xxyz).x,(r4.yyyy).y!=0u?(asuint(float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z))).y:(r6.xxyz).y,(r4.yyyy).z!=0u?(asuint(float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z))).z:(r6.xxyz).z,(r4.yyyy).w!=0u?(asuint(float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z))).w:(r6.xxyz).w)).yzw;
// dp3 r6.x, v2.xyzx, v2.xyzx
r6.x=(asuint(dot((v2.xyzx).xyz,(v2.xyzx).xyz).xxxx)).x;
// rsq r6.x, r6.x
r6.x=(asuint(rsqrt(asfloat(r6.xxxx)))).x;
// mul r6.yzw, r6.xxxx, v2.xxyz
r6.yzw=(asuint((asfloat(r6.xxxx))*(v2.xxyz))).yzw;
// mov r7.xyz, l(0x00000000, 0x00000000, 0x00000000, 0x00000000)
r7.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// ieq r7.w, r3.w, l(0x00000014)
r7.w=(uint4(asint(r3.wwww)==asint(uint4(0x00000014u,0x00000014u,0x00000014u,0x00000014u)))*0xffffffffu).w;
// add r8.x, -r1.w, l(0x3f800000)
r8.x=(asuint((-(asfloat(r1.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mul r8.x, r8.x, r8.x
r8.x=(asuint((asfloat(r8.xxxx))*(asfloat(r8.xxxx)))).x;
// mul r8.y, r8.x, r8.x
r8.y=(asuint((asfloat(r8.xxxx))*(asfloat(r8.xxxx)))).y;
// mad r8.x, -r8.x, r8.x, l(0x3f800000)
r8.x=(asuint(mad(-(asfloat(r8.xxxx)),asfloat(r8.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// add r8.x, r8.x, r8.x
r8.x=(asuint((asfloat(r8.xxxx))+(asfloat(r8.xxxx)))).x;
// add r9.xyz, -r3.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r9.xyz=(asuint((-(asfloat(r3.xyzx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mul r10.xyz, r3.xyzx, l(0x40d51eb8, 0x40d51eb8, 0x40d51eb8, 0x00000000)
r10.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(uint4(0x40d51eb8u,0x40d51eb8u,0x40d51eb8u,0x00000000u))))).xyz;
// mad r8.z, r1.w, r2.w, l(0x3f804189)
r8.z=(asuint(mad(asfloat(r1.wwww),asfloat(r2.wwww),asfloat(uint4(0x3f804189u,0x3f804189u,0x3f804189u,0x3f804189u))))).z;
// mad r2.w, -r2.w, l(0x3f8ccccd), r8.z
r2.w=(asuint(mad(-(asfloat(r2.wwww)),asfloat(uint4(0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu)),asfloat(r8.zzzz)))).w;
// mov r11.w, l(0x3e2aaaab)
r11.w=(uint4(0x3e2aaaabu,0x3e2aaaabu,0x3e2aaaabu,0x3e2aaaabu)).w;
// mov r12.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r12.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// mov r13.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r13.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// mov r8.z, r7.z
r8.z=(r7.zzzz).z;
// uge r8.w, r8.z, r7.x
r8.w=(uint4((r8.zzzz)>=(r7.xxxx))*0xffffffffu).w;
// mov r11.xyz, r12.xyzx
r11.xyz=(r12.xyzx).xyz;
// mov r14.xyz, r13.xyzx
r14.xyz=(r13.xyzx).xyz;
// mov r6.x, r8.z
r6.x=(r8.zzzz).x;
// uge r7.x, r6.x, r7.y
r7.x=(uint4((r6.xxxx)>=(r7.yyyy))*0xffffffffu).x;
// ftou r5.xy, v1.zwzz
r5.xy=(uint4(v1.zwzz)).xy;
// mov r5.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
r5.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// ld_indexable(texture2d)(float,float,float,float) r5.xyz, r5.xyzw, t7.xyzw
r5.xyz=asuint((_SourceCharacterAmbientSHW).xyzw).xyz;
// ine r7.xyz, r3.wwww, l(0x00000014, 0x0000000c, 0x00000005, 0x00000000)
r7.xyz=(uint4(asint(r3.wwww)!=asint(uint4(0x00000014u,0x0000000cu,0x00000005u,0x00000000u)))*0xffffffffu).xyz;
// mul r8.xyz, r2.xyzx, r4.xxxx
r8.xyz=(asuint((asfloat(r2.xyzx))*(asfloat(r4.xxxx)))).xyz;
// movc r2.xyz, r7.xxxx, r8.xyzx, r2.xyzx
r2.xyz=(uint4((r7.xxxx).x!=0u?(r8.xyzx).x:(r2.xyzx).x,(r7.xxxx).y!=0u?(r8.xyzx).y:(r2.xyzx).y,(r7.xxxx).z!=0u?(r8.xyzx).z:(r2.xyzx).z,(r7.xxxx).w!=0u?(r8.xyzx).w:(r2.xyzx).w)).xyz;
// movc r0.z, r0.w, r0.z, l(0x3f800000)
r0.z=(uint4((r0.wwww).x!=0u?(r0.zzzz).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.wwww).y!=0u?(r0.zzzz).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.wwww).z!=0u?(r0.zzzz).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.wwww).w!=0u?(r0.zzzz).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).z;
// mul r8.xyz, r0.zzzz, r3.xyzx
r8.xyz=(asuint((asfloat(r0.zzzz))*(asfloat(r3.xyzx)))).xyz;
// movc r3.xyz, r0.xxxx, r8.xyzx, r3.xyzx
r3.xyz=(uint4((r0.xxxx).x!=0u?(r8.xyzx).x:(r3.xyzx).x,(r0.xxxx).y!=0u?(r8.xyzx).y:(r3.xyzx).y,(r0.xxxx).z!=0u?(r8.xyzx).z:(r3.xyzx).z,(r0.xxxx).w!=0u?(r8.xyzx).w:(r3.xyzx).w)).xyz;
// ne r0.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[156].z
r0.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ES_CharacterAmbientLightOn,_ES_CharacterAmbientLightOn,_ES_CharacterAmbientLightOn,_ES_CharacterAmbientLightOn)))*0xffffffffu).z;
// mul r8.xyz, r2.xyzx, cb0[156].wwww
r8.xyz=(asuint((asfloat(r2.xyzx))*(float4(_ES_CharacterAmbientBrightness,_ES_CharacterAmbientBrightness,_ES_CharacterAmbientBrightness,_ES_CharacterAmbientBrightness)))).xyz;
// add r9.xyz, cb0[159].xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r9.xyz=(asuint((float4(_ES_CharacterMainLightColor.x,_ES_CharacterMainLightColor.y,_ES_CharacterMainLightColor.z,_ES_CharacterMainLightColor.x))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r9.xyz, cb0[157].zzzz, r9.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r9.xyz=(asuint(mad(float4(_ES_CharacterMainLightRatio,_ES_CharacterMainLightRatio,_ES_CharacterMainLightRatio,_ES_CharacterMainLightRatio),asfloat(r9.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mad r10.xyz, r11.xyzx, cb0[157].xxxx, r9.xyzx
r10.xyz=(asuint(mad(asfloat(r11.xyzx),float4(_ES_CharacterPointLightWholeIntensity,_ES_CharacterPointLightWholeIntensity,_ES_CharacterPointLightWholeIntensity,_ES_CharacterPointLightWholeIntensity),asfloat(r9.xyzx)))).xyz;
// movc r10.xyz, r7.xxxx, r10.xyzx, r9.xyzx
r10.xyz=(uint4((r7.xxxx).x!=0u?(r10.xyzx).x:(r9.xyzx).x,(r7.xxxx).y!=0u?(r10.xyzx).y:(r9.xyzx).y,(r7.xxxx).z!=0u?(r10.xyzx).z:(r9.xyzx).z,(r7.xxxx).w!=0u?(r10.xyzx).w:(r9.xyzx).w)).xyz;
// dp3 r0.w, r9.xzyx, l(0x3eaa7efa, 0x3eaa7efa, 0x3eab020c, 0x00000000)
r0.w=(asuint(dot((asfloat(r9.xzyx)).xyz,(asfloat(uint4(0x3eaa7efau,0x3eaa7efau,0x3eab020cu,0x00000000u))).xyz).xxxx)).w;
// dp3 r2.w, r10.xzyx, l(0x3eaa7efa, 0x3eaa7efa, 0x3eab020c, 0x00000000)
r2.w=(asuint(dot((asfloat(r10.xzyx)).xyz,(asfloat(uint4(0x3eaa7efau,0x3eaa7efau,0x3eab020cu,0x00000000u))).xyz).xxxx)).w;
// mul r0.w, r0.w, cb0[157].y
r0.w=(asuint((asfloat(r0.wwww))*(float4(_ES_CharacterLocalLightLuminanceLimit,_ES_CharacterLocalLightLuminanceLimit,_ES_CharacterLocalLightLuminanceLimit,_ES_CharacterLocalLightLuminanceLimit)))).w;
// min r0.w, r2.w, r0.w
r0.w=(asuint(min(asfloat(r2.wwww),asfloat(r0.wwww)))).w;
// mul r9.xyz, r0.wwww, r10.xyzx
r9.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r10.xyzx)))).xyz;
// add r0.w, r2.w, l(0x3a83126f)
r0.w=(asuint((asfloat(r2.wwww))+(asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).w;
// div r9.xyz, r9.xyzx, r0.wwww
r9.xyz=(asuint((asfloat(r9.xyzx))/(asfloat(r0.wwww)))).xyz;
// mul r8.xyz, r8.xyzx, r9.xyzx
r8.xyz=(asuint((asfloat(r8.xyzx))*(asfloat(r9.xyzx)))).xyz;
// movc r8.xyz, r0.zzzz, r8.xyzx, r2.xyzx
r8.xyz=(uint4((r0.zzzz).x!=0u?(r8.xyzx).x:(r2.xyzx).x,(r0.zzzz).y!=0u?(r8.xyzx).y:(r2.xyzx).y,(r0.zzzz).z!=0u?(r8.xyzx).z:(r2.xyzx).z,(r0.zzzz).w!=0u?(r8.xyzx).w:(r2.xyzx).w)).xyz;
// mul r3.xyz, r3.xyzx, r5.xyzx
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r5.xyzx)))).xyz;
// mad r5.xyz, r3.xyzx, cb0[158].xxxx, r8.xyzx
r5.xyz=(asuint(mad(asfloat(r3.xyzx),float4(_ES_CharacterEnvLightIntensity,_ES_CharacterEnvLightIntensity,_ES_CharacterEnvLightIntensity,_ES_CharacterEnvLightIntensity),asfloat(r8.xyzx)))).xyz;
// and r0.z, r7.x, r7.y
r0.z=((r7.xxxx)&(r7.yyyy)).z;
// ieq r0.x, r0.x, l(0x00000000)
r0.x=(uint4(asint(r0.xxxx)==asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))*0xffffffffu).x;
// and r0.x, r0.x, r0.z
r0.x=((r0.xxxx)&(r0.zzzz)).x;
// add r2.xyz, r2.xyzx, -r5.xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(-(asfloat(r5.xyzx))))).xyz;
// mad r2.xyz, r1.wwww, r2.xyzx, r5.xyzx
r2.xyz=(asuint(mad(asfloat(r1.wwww),asfloat(r2.xyzx),asfloat(r5.xyzx)))).xyz;
// max r0.z, r2.z, r2.y
r0.z=(asuint(max(asfloat(r2.zzzz),asfloat(r2.yyyy)))).z;
// max r8.w, r0.z, r2.x
r8.w=(asuint(max(asfloat(r0.zzzz),asfloat(r2.xxxx)))).w;
// lt r0.z, l(0x3f800000), r8.w
r0.z=(uint4((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))<(asfloat(r8.wwww)))*0xffffffffu).z;
// div r8.xyz, r2.xyzx, r8.wwww
r8.xyz=(asuint((asfloat(r2.xyzx))/(asfloat(r8.wwww)))).xyz;
// mov r2.w, l(0x3f800000)
r2.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r2.xyzw, r0.zzzz, r8.xyzw, r2.xyzw
r2.xyzw=(uint4((r0.zzzz).x!=0u?(r8.xyzw).x:(r2.xyzw).x,(r0.zzzz).y!=0u?(r8.xyzw).y:(r2.xyzw).y,(r0.zzzz).z!=0u?(r8.xyzw).z:(r2.xyzw).z,(r0.zzzz).w!=0u?(r8.xyzw).w:(r2.xyzw).w)).xyzw;
// min r0.z, r2.w, l(0x3f8ccccd)
r0.z=(asuint(min(asfloat(r2.wwww),asfloat(uint4(0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu))))).z;
// add r0.w, -r0.z, r2.w
r0.w=(asuint((-(asfloat(r0.zzzz)))+(asfloat(r2.wwww)))).w;
// mad r2.w, r1.w, r0.w, r0.z
r2.w=(asuint(mad(asfloat(r1.wwww),asfloat(r0.wwww),asfloat(r0.zzzz)))).w;
// mov r5.w, l(0x3f800000)
r5.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r2.xyzw, r0.xxxx, r2.xyzw, r5.xyzw
r2.xyzw=(uint4((r0.xxxx).x!=0u?(r2.xyzw).x:(r5.xyzw).x,(r0.xxxx).y!=0u?(r2.xyzw).y:(r5.xyzw).y,(r0.xxxx).z!=0u?(r2.xyzw).z:(r5.xyzw).z,(r0.xxxx).w!=0u?(r2.xyzw).w:(r5.xyzw).w)).xyzw;
// mul r0.x, r1.z, -r6.y
r0.x=(asuint((asfloat(r1.zzzz))*(-(asfloat(r6.yyyy))))).x;
// mad r0.x, -r6.w, r1.x, -r0.x
r0.x=(asuint(mad(-(asfloat(r6.wwww)),asfloat(r1.xxxx),-(asfloat(r0.xxxx))))).x;
// lt r0.x, l(0x00000000), r0.x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(asfloat(r0.xxxx)))*0xffffffffu).x;
// movc r0.x, r0.x, l(0xbf800000), l(0x3f800000)
r0.x=(uint4((r0.xxxx).x!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.xxxx).y!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.xxxx).z!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.xxxx).w!=0u?(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).x;
// mul r0.z, cb0[156].y, cb0[156].x
r0.z=(asuint((float4(_ES_AvatarRimWidthScale,_ES_AvatarRimWidthScale,_ES_AvatarRimWidthScale,_ES_AvatarRimWidthScale))*(float4(_ES_AvatarRimWidth,_ES_AvatarRimWidth,_ES_AvatarRimWidth,_ES_AvatarRimWidth)))).z;
// mul r0.w, cb1[7].y, l(0x3c0028c7)
r0.w=(asuint((float4(_ScreenParams.y,_ScreenParams.y,_ScreenParams.y,_ScreenParams.y))*(asfloat(uint4(0x3c0028c7u,0x3c0028c7u,0x3c0028c7u,0x3c0028c7u))))).w;
// div r0.w, r0.w, cb1[7].x
r0.w=(asuint((asfloat(r0.wwww))/(float4(_ScreenParams.x,_ScreenParams.x,_ScreenParams.x,_ScreenParams.x)))).w;
// mul r0.x, r0.x, r0.w
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r0.wwww)))).x;
// mul r0.x, r0.z, r0.x
r0.x=(asuint((asfloat(r0.zzzz))*(asfloat(r0.xxxx)))).x;
// mad r0.z, r0.y, cb1[6].z, l(0x40400000)
r0.z=(asuint(mad(asfloat(r0.yyyy),float4(_ProjectionParams.z,_ProjectionParams.z,_ProjectionParams.z,_ProjectionParams.z),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// div r0.x, r0.x, r0.z
r0.x=(asuint((asfloat(r0.xxxx))/(asfloat(r0.zzzz)))).x;
// add r3.x, r0.x, v1.x
r3.x=(asuint((asfloat(r0.xxxx))+(v1.xxxx))).x;
// mov r3.y, v1.y
r3.y=(asuint(v1.yyyy)).y;
// sample_indexable(texture2d)(float,float,float,float) r0.x, r3.xyxx, t0.xyzw, s2
r0.x=(asuint((_CameraDepthTexture.Sample(sampler_CameraDepthTexture,(asfloat(r3.xyxx)).xy)).xyzw)).x;
// mad r0.x, cb1[8].x, r0.x, cb1[8].y
r0.x=(asuint(mad(float4(_ZBufferParams.x,_ZBufferParams.x,_ZBufferParams.x,_ZBufferParams.x),asfloat(r0.xxxx),float4(_ZBufferParams.y,_ZBufferParams.y,_ZBufferParams.y,_ZBufferParams.y)))).x;
// div r0.x, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r0.x
r0.x=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r0.xxxx)))).x;
// add r0.x, -r0.y, r0.x
r0.x=(asuint((-(asfloat(r0.yyyy)))+(asfloat(r0.xxxx)))).x;
// max r0.x, r0.x, l(0x358637bd)
r0.x=(asuint(max(asfloat(r0.xxxx),asfloat(uint4(0x358637bdu,0x358637bdu,0x358637bdu,0x358637bdu))))).x;
// log r0.x, r0.x
r0.x=(asuint(log2(asfloat(r0.xxxx)))).x;
// mul r0.x, r0.x, l(0x3c75c28f)
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(uint4(0x3c75c28fu,0x3c75c28fu,0x3c75c28fu,0x3c75c28fu))))).x;
// exp r0.x, r0.x
r0.x=(asuint(exp2(asfloat(r0.xxxx)))).x;
// add r0.x, r0.x, l(0xbf51eb85)
r0.x=(asuint((asfloat(r0.xxxx))+(asfloat(uint4(0xbf51eb85u,0xbf51eb85u,0xbf51eb85u,0xbf51eb85u))))).x;
// mul_sat r0.x, r0.x, l(0x41480003)
r0.x=(asuint(saturate((asfloat(r0.xxxx))*(asfloat(uint4(0x41480003u,0x41480003u,0x41480003u,0x41480003u)))))).x;
// mad r0.y, r0.x, l(0xc0000000), l(0x40400000)
r0.y=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).y;
// mul r0.x, r0.x, r0.x
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r0.xxxx)))).x;
// mul r0.x, r0.x, r0.y
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r0.yyyy)))).x;
// dp3 r0.y, r1.xyzx, r4.yzwy
r0.y=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r4.yzwy)).xyz).xxxx)).y;
// mov_sat r0.z, r0.y
r0.z=(asuint(saturate(asfloat(r0.yyyy)))).z;
// mov_sat r0.y, -r0.y
r0.y=(asuint(saturate(asfloat((r0.yyyy^0x80000000u))))).y;
// mad_sat r1.xyz, r2.xyzx, l(0x40a00000, 0x40a00000, 0x40a00000, 0x00000000), l(0x3e99999a, 0x3e99999a, 0x3e99999a, 0x00000000)
r1.xyz=(asuint(saturate(mad(asfloat(r2.xyzx),asfloat(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x00000000u)),asfloat(uint4(0x3e99999au,0x3e99999au,0x3e99999au,0x00000000u)))))).xyz;
// mul r3.xyz, cb0[154].wwww, cb0[154].xyzx
r3.xyz=(asuint((float4(_ES_AvatarFrontRimIntensity,_ES_AvatarFrontRimIntensity,_ES_AvatarFrontRimIntensity,_ES_AvatarFrontRimIntensity))*(float4(_ES_AvatarFrontRimColor.x,_ES_AvatarFrontRimColor.y,_ES_AvatarFrontRimColor.z,_ES_AvatarFrontRimColor.x)))).xyz;
// mul r5.xyz, cb0[155].wwww, cb0[155].xyzx
r5.xyz=(asuint((float4(_ES_AvatarBackRimIntensity,_ES_AvatarBackRimIntensity,_ES_AvatarBackRimIntensity,_ES_AvatarBackRimIntensity))*(float4(_ES_AvatarBackRimColor.x,_ES_AvatarBackRimColor.y,_ES_AvatarBackRimColor.z,_ES_AvatarBackRimColor.x)))).xyz;
// mul r5.xyz, r0.yyyy, r5.xyzx
r5.xyz=(asuint((asfloat(r0.yyyy))*(asfloat(r5.xyzx)))).xyz;
// mad r0.yzw, r3.xxyz, r0.zzzz, r5.xxyz
r0.yzw=(asuint(mad(asfloat(r3.xxyz),asfloat(r0.zzzz),asfloat(r5.xxyz)))).yzw;
// mul r0.yzw, r1.xxyz, r0.yyzw
r0.yzw=(asuint((asfloat(r1.xxyz))*(asfloat(r0.yyzw)))).yzw;
// mul r0.xyz, r0.xxxx, r0.yzwy
r0.xyz=(asuint((asfloat(r0.xxxx))*(asfloat(r0.yzwy)))).xyz;
// dp2 r0.w, r4.ywyy, r6.ywyy
r0.w=(asuint(dot((asfloat(r4.ywyy)).xy,(asfloat(r6.ywyy)).xy).xxxx)).w;
// mad r0.w, r0.w, l(0x3f000000), l(0x3f000000)
r0.w=(asuint(mad(asfloat(r0.wwww),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mul r1.xyz, r2.wwww, r2.xyzx
r1.xyz=(asuint((asfloat(r2.wwww))*(asfloat(r2.xyzx)))).xyz;
// movc r1.xyz, r7.xxxx, r1.xyzx, r2.xyzx
r1.xyz=(uint4((r7.xxxx).x!=0u?(r1.xyzx).x:(r2.xyzx).x,(r7.xxxx).y!=0u?(r1.xyzx).y:(r2.xyzx).y,(r7.xxxx).z!=0u?(r1.xyzx).z:(r2.xyzx).z,(r7.xxxx).w!=0u?(r1.xyzx).w:(r2.xyzx).w)).xyz;
// mad r0.xyz, r0.xyzx, r0.wwww, r1.xyzx
r0.xyz=(asuint(mad(asfloat(r0.xyzx),asfloat(r0.wwww),asfloat(r1.xyzx)))).xyz;
// movc r0.xyz, r7.zzzz, r0.xyzx, r1.xyzx
r0.xyz=(uint4((r7.zzzz).x!=0u?(r0.xyzx).x:(r1.xyzx).x,(r7.zzzz).y!=0u?(r0.xyzx).y:(r1.xyzx).y,(r7.zzzz).z!=0u?(r0.xyzx).z:(r1.xyzx).z,(r7.zzzz).w!=0u?(r0.xyzx).w:(r1.xyzx).w)).xyz;
// add r1.xyz, r14.xyzx, r0.xyzx
r1.xyz=(asuint((asfloat(r14.xyzx))+(asfloat(r0.xyzx)))).xyz;
// movc r0.xyz, r7.wwww, r1.xyzx, r0.xyzx
r0.xyz=(uint4((r7.wwww).x!=0u?(r1.xyzx).x:(r0.xyzx).x,(r7.wwww).y!=0u?(r1.xyzx).y:(r0.xyzx).y,(r7.wwww).z!=0u?(r1.xyzx).z:(r0.xyzx).z,(r7.wwww).w!=0u?(r1.xyzx).w:(r0.xyzx).w)).xyz;
// utof r0.w, r3.w
r0.w=(asuint(float4(r3.wwww))).w;
// lt r1.x, l(0x00000000), cb0[160].x
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_AutoExposureScale,_AutoExposureScale,_AutoExposureScale,_AutoExposureScale)))*0xffffffffu).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// ld_indexable(texture2d)(float,float,float,float) r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), t20.yxzw
r1.x=(asuint((_PrevExposureTex.Load(asint(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).xyz)).yxzw)).x;
// add r1.x, r1.x, l(0xbf800000)
r1.x=(asuint((asfloat(r1.xxxx))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).x;
// mad r1.x, cb0[160].x, r1.x, l(0x3f800000)
r1.x=(asuint(mad(float4(_AutoExposureScale,_AutoExposureScale,_AutoExposureScale,_AutoExposureScale),asfloat(r1.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mul o0.xyzw, r0.xyzw, r1.xxxx
o0.xyzw=(asuint((asfloat(r0.xyzw))*(asfloat(r1.xxxx)))).xyzw;
// else
} else {
// mov o0.xyzw, r0.xyzw
o0.xyzw=(r0.xyzw).xyzw;
// endif
}
// ret
return asfloat(o0);
}
float4 frag(Output input):SV_Target {
    SourceCameraDither(input.o0.xy,_HostCameraFade);
    SourceGBuffer g=SourceBody(input);
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o5.xy/input.o5.w,input.o0.xy);
    float3 sourceRay=(input.o8.xyz-_WorldSpaceCameraPos)/linear01;
    return SourceDeferred(g,sourceScreen,sourceRay,depth);
}
float4 depthFrag(Output input):SV_Target { SourceBody(input); return 0; }
SourceGBuffer bodyProbe(Output input) { return SourceBody(input); }

ENDCG

Pass {
Name "SOURCE_BODY_DEFERRED"
Tags {"LightMode"="ForwardBase"}
CGPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment frag
#pragma shader_feature_local ENABLE_CHARACTER_CRYSTAL_ON
#pragma shader_feature_local ENABLE_CHARACTER_NBRBASE_ON
#pragma shader_feature_local ENABLE_CHARACTER_WEAPON_EFFECTS_ON
#pragma shader_feature_local ENABLE_WEAPON_BLUEPRINT_DISSOLVE_ON
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local TOON_LIGHTMAP_ON
ENDCG
}

Pass {
Name "SOURCE_DEPTH"
Tags {"LightMode"="ShadowCaster"}
CGPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment depthFrag
#pragma shader_feature_local ENABLE_CHARACTER_CRYSTAL_ON
#pragma shader_feature_local ENABLE_CHARACTER_NBRBASE_ON
#pragma shader_feature_local ENABLE_CHARACTER_WEAPON_EFFECTS_ON
#pragma shader_feature_local ENABLE_WEAPON_BLUEPRINT_DISSOLVE_ON
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local TOON_LIGHTMAP_ON
ENDCG
}
}
}
