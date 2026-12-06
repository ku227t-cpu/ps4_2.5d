// Source BODY + original Deferred0321. Candidate environment limits: Research/PartyActors/WeaponShaders/port-manifest.json.
Shader "PSIV/SourcePartyWeapon_70_140" {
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
float4 _AmbientSensorUVs;
float _AutoExposureScale;
float _CharacterAmbientSensorForceShadowOn;
float _CharacterAmbientSensorShadowOn;
float4 _Color;
float3 _Color2;
float3 _Color3;
float3 _Color4;
float3 _Color5;
float3 _CoolShadowMultColor;
float3 _CoolShadowMultColor2;
float3 _CoolShadowMultColor3;
float3 _CoolShadowMultColor4;
float3 _CoolShadowMultColor5;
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
float3 _FirstShadowMultColor;
float3 _FirstShadowMultColor2;
float3 _FirstShadowMultColor3;
float3 _FirstShadowMultColor4;
float3 _FirstShadowMultColor5;
float _FlareType;
float4 _HitColor;
float _HitColorFresnelPower;
float _HitColorScaler;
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
float _Pattern_Speed;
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
float _UseLightMapColorAO;
float _UseMaterial2;
float _UseMaterial3;
float _UseMaterial4;
float _UseMaterial5;
float _UseShadowTransition;
float _UseVertexColorAO;
float _UsingDitherAlpha;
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
Texture2D<float4> _CameraDepthTexture;
Texture3D<float4> _LightListMaskLookupTexture;
Texture2D<float4> _PrevExposureTex;
SamplerState sampler_CameraDepthTexture;
SamplerState sampler_CharacterAmbientSensorTex;
SamplerState sampler_LightMapTex;
SamplerState sampler_MTMap;
SamplerState sampler_MTSpecularRamp;
SamplerState sampler_MainTex;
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
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[164].w
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// sample_l_indexable(texture2d)(float,float,float,float) r0.x, cb0[166].xyxx, t0.xyzw, s0, l(0x00000000)
r0.x=(asuint((_CharacterAmbientSensorTex.SampleLevel(sampler_CharacterAmbientSensorTex,(float4(_AmbientSensorUVs.x,_AmbientSensorUVs.y,_AmbientSensorUVs.x,_AmbientSensorUVs.x)).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xyzw)).x;
// lt r0.x, l(0x3f000000), r0.x
r0.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(asfloat(r0.xxxx)))*0xffffffffu).x;
// and r0.x, r0.x, l(0x3f800000)
r0.x=((r0.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// else
} else {
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[165].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn)))*0xffffffffu).y;
// and r0.x, r0.y, l(0x3f800000)
r0.x=((r0.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// endif
}
// lt r0.y, l(0x3f000000), cb0[212].w
r0.y=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w)))*0xffffffffu).y;
// movc r0.x, r0.y, l(0x3f800000), r0.x
r0.x=(uint4((r0.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.xxxx).w)).x;
// lt r0.yz, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[211].wwww
r0.yz=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).yz;
// lt r0.w, l(0x3f000000), cb0[154].w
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
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[193].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).y;
// lt r0.w, cb0[193].y, l(0x3f733333)
r0.w=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).w;
// and r0.y, r0.w, r0.y
r0.y=((r0.wwww)&(r0.yyyy)).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// mul r0.y, cb0[223].w, cb1[6].x
r0.y=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).y;
// mul r6.x, r1.w, cb0[223].z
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
// mad o10.xy, v3.xyxx, cb0[143].xyxx, cb0[143].zwzz
o10.xy=(asuint(mad(v3.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mad o10.zw, v4.xxxy, cb0[143].xxxy, cb0[143].zzzw
o10.zw=(asuint(mad(v4.xxxy,float4(_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.y),float4(_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.w)))).zw;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[29].w
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal)))*0xffffffffu).y;
// add r5.xyw, -r2.xyxz, cb2[3].xyxz
r5.xyw=(asuint((-(asfloat(r2.xyxz)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// movc o9.xyz, r0.yyyy, r5.xywx, r3.xyzx
o9.xyz=(uint4((r0.yyyy).x!=0u?(r5.xywx).x:(r3.xyzx).x,(r0.yyyy).y!=0u?(r5.xywx).y:(r3.xyzx).y,(r0.yyyy).z!=0u?(r5.xywx).z:(r3.xyzx).z,(r0.yyyy).w!=0u?(r5.xywx).w:(r3.xyzx).w)).xyz;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r0.x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r0.xxxx)))*0xffffffffu).x;
// movc r0.xyw, r0.xxxx, cb0[212].xyxz, cb0[211].xyxz
r0.xyw=(uint4((r0.xxxx).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).x,(r0.xxxx).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).y,(r0.xxxx).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).z,(r0.xxxx).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).w)).xyw;
// movc r0.xyz, r0.zzzz, r0.xywx, cb0[207].xyzx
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
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,r8=0,r9=0,r10=0,r11=0,r12=0,r13=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[193].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// lt r0.x, cb0[193].y, l(0x3f733333)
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
// mad r0.x, cb0[193].y, l(0x41880000), -r0.x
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
// lt r1.xy, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[211].wwww
r1.xy=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).xy;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v7.w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v7.wwww))*0xffffffffu).w;
// movc r2.xyz, r0.wwww, cb0[212].xyzx, cb0[211].xyzx
r2.xyz=(uint4((r0.wwww).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).x,(r0.wwww).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).y,(r0.wwww).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).z,(r0.wwww).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).w)).xyz;
// movc r1.xzw, r1.xxxx, r2.xxyz, cb0[207].xxyz
r1.xzw=(uint4((r1.xxxx).x!=0u?(r2.xxyz).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).x,(r1.xxxx).y!=0u?(r2.xxyz).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).y,(r1.xxxx).z!=0u?(r2.xxyz).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).z,(r1.xxxx).w!=0u?(r2.xxyz).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).w)).xzw;
// add r2.xyz, r0.xyzx, r1.xzwx
r2.xyz=(asuint((asfloat(r0.xyzx))+(asfloat(r1.xzwx)))).xyz;
// dp3 r0.w, r2.xyzx, r2.xyzx
r0.w=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).w;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul r2.xyz, r0.wwww, r2.xyzx
r2.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r2.xyzx)))).xyz;
// add r0.w, cb0[193].z, l(0xbf800000)
r0.w=(asuint((float4(_TextureBiasWhenDithering,_TextureBiasWhenDithering,_TextureBiasWhenDithering,_TextureBiasWhenDithering))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// sample_b_indexable(texture2d)(float,float,float,float) r3.xyzw, v10.xyxx, t0.xyzw, s0, r0.w
r3.xyzw=(asuint((_MainTex.SampleBias(sampler_MainTex,(v10.xyxx).xy,(asfloat(r0.wwww)).x)).xyzw)).xyzw;
// sample_b_indexable(texture2d)(float,float,float,float) r4.xyzw, v10.xyxx, t1.xyzw, s1, r0.w
r4.xyzw=(asuint((_LightMapTex.SampleBias(sampler_LightMapTex,(v10.xyxx).xy,(asfloat(r0.wwww)).x)).xyzw)).xyzw;
// ge r0.w, l(0x3a83126f), cb0[152].x
r0.w=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))>=(float4(_UseLightMapColorAO,_UseLightMapColorAO,_UseLightMapColorAO,_UseLightMapColorAO)))*0xffffffffu).w;
// and r0.w, r0.w, l(0x3f800000)
r0.w=((r0.wwww)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).w;
// add r2.w, -r4.y, l(0x3f000000)
r2.w=(asuint((-(asfloat(r4.yyyy)))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mad r0.w, r0.w, r2.w, r4.y
r0.w=(asuint(mad(asfloat(r0.wwww),asfloat(r2.wwww),asfloat(r4.yyyy)))).w;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[169].x
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2)))*0xffffffffu).w;
// ge r5.xyzw, r4.wwww, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r5.xyzw=(uint4((asfloat(r4.wwww))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r2.w, r2.w, r5.x
r2.w=((r2.wwww)&(r5.xxxx)).w;
// movc r2.w, r2.w, l(0x40000000), l(0x3f800000)
r2.w=(uint4((r2.wwww).x!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r2.wwww).y!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r2.wwww).z!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r2.wwww).w!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// ne r4.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[174].w
r4.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)))*0xffffffffu).y;
// and r4.y, r5.y, r4.y
r4.y=((r5.yyyy)&(r4.yyyy)).y;
// lt r6.xyz, r4.wwww, l(0x3f19999a, 0x3ecccccd, 0x3f4ccccd, 0x00000000)
r6.xyz=(uint4((asfloat(r4.wwww))<(asfloat(uint4(0x3f19999au,0x3ecccccdu,0x3f4ccccdu,0x00000000u))))*0xffffffffu).xyz;
// and r4.y, r4.y, r6.x
r4.y=((r4.yyyy)&(r6.xxxx)).y;
// movc r2.w, r4.y, l(0x40400000), r2.w
r2.w=(uint4((r4.yyyy).x!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).x:(r2.wwww).x,(r4.yyyy).y!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).y:(r2.wwww).y,(r4.yyyy).z!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).z:(r2.wwww).z,(r4.yyyy).w!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).w:(r2.wwww).w)).w;
// ne r4.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[180].w
r4.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))*0xffffffffu).y;
// and r4.y, r5.z, r4.y
r4.y=((r5.zzzz)&(r4.yyyy)).y;
// and r4.y, r6.y, r4.y
r4.y=((r6.yyyy)&(r4.yyyy)).y;
// movc r2.w, r4.y, l(0x40800000), r2.w
r2.w=(uint4((r4.yyyy).x!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).x:(r2.wwww).x,(r4.yyyy).y!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).y:(r2.wwww).y,(r4.yyyy).z!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).z:(r2.wwww).z,(r4.yyyy).w!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).w:(r2.wwww).w)).w;
// ne r4.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[186].w
r4.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))*0xffffffffu).y;
// and r4.y, r5.w, r4.y
r4.y=((r5.wwww)&(r4.yyyy)).y;
// and r4.y, r6.z, r4.y
r4.y=((r6.zzzz)&(r4.yyyy)).y;
// movc r2.w, r4.y, l(0x40a00000), r2.w
r2.w=(uint4((r4.yyyy).x!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).x:(r2.wwww).x,(r4.yyyy).y!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).y:(r2.wwww).y,(r4.yyyy).z!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).z:(r2.wwww).z,(r4.yyyy).w!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).w:(r2.wwww).w)).w;
// eq r6.xyzw, r2.wwww, l(0x40000000, 0x40400000, 0x40800000, 0x40a00000)
r6.xyzw=(uint4((asfloat(r2.wwww))==(asfloat(uint4(0x40000000u,0x40400000u,0x40800000u,0x40a00000u))))*0xffffffffu).xyzw;
// movc r5.yzw, r6.xxxx, cb0[169].yyzw, cb0[142].xxyz
r5.yzw=(uint4((r6.xxxx).x!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).x:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).x,(r6.xxxx).y!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).y:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).y,(r6.xxxx).z!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).z:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).z,(r6.xxxx).w!=0u?(asuint(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))).w:(asuint(float4(_Color.x,_Color.x,_Color.y,_Color.z))).w)).yzw;
// movc r5.yzw, r6.yyyy, cb0[175].xxyz, r5.yyzw
r5.yzw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).x:(r5.yyzw).x,(r6.yyyy).y!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).y:(r5.yyzw).y,(r6.yyyy).z!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).z:(r5.yyzw).z,(r6.yyyy).w!=0u?(asuint(float4(_Color3.x,_Color3.x,_Color3.y,_Color3.z))).w:(r5.yyzw).w)).yzw;
// movc r5.yzw, r6.zzzz, cb0[181].xxyz, r5.yyzw
r5.yzw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).x:(r5.yyzw).x,(r6.zzzz).y!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).y:(r5.yyzw).y,(r6.zzzz).z!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).z:(r5.yyzw).z,(r6.zzzz).w!=0u?(asuint(float4(_Color4.x,_Color4.x,_Color4.y,_Color4.z))).w:(r5.yyzw).w)).yzw;
// movc r5.yzw, r6.wwww, cb0[187].xxyz, r5.yyzw
r5.yzw=(uint4((r6.wwww).x!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).x:(r5.yyzw).x,(r6.wwww).y!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).y:(r5.yyzw).y,(r6.wwww).z!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).z:(r5.yyzw).z,(r6.wwww).w!=0u?(asuint(float4(_Color5.x,_Color5.x,_Color5.y,_Color5.z))).w:(r5.yyzw).w)).yzw;
// mul r7.xyz, r3.xyzx, r5.yzwy
r7.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r5.yzwy)))).xyz;
// eq r4.y, cb0[145].x, l(0x3f800000)
r4.y=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// lt r4.w, l(0x3c23d70a), r3.w
r4.w=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r3.wwww)))*0xffffffffu).w;
// and r4.y, r4.w, r4.y
r4.y=((r4.wwww)&(r4.yyyy)).y;
// and r4.w, r3.w, r4.y
r4.w=((r3.wwww)&(r4.yyyy)).w;
// add r0.w, r0.w, l(0xbf000000)
r0.w=(asuint((asfloat(r0.wwww))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).w;
// dp2 r0.w, r0.wwww, |r0.wwww|
r0.w=(asuint(dot((asfloat(r0.wwww)).xy,(abs(asfloat(r0.wwww))).xy).xxxx)).w;
// add r0.w, r0.w, l(0x3f000000)
r0.w=(asuint((asfloat(r0.wwww))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// ne r7.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[152].y
r7.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseVertexColorAO,_UseVertexColorAO,_UseVertexColorAO,_UseVertexColorAO)))*0xffffffffu).w;
// mul r8.x, r0.w, v1.x
r8.x=(asuint((asfloat(r0.wwww))*(v1.xxxx))).x;
// movc r0.w, r7.w, r8.x, r0.w
r0.w=(uint4((r7.wwww).x!=0u?(r8.xxxx).x:(r0.wwww).x,(r7.wwww).y!=0u?(r8.xxxx).y:(r0.wwww).y,(r7.wwww).z!=0u?(r8.xxxx).z:(r0.wwww).z,(r7.wwww).w!=0u?(r8.xxxx).w:(r0.wwww).w)).w;
// lt r7.w, r0.w, l(0x3d4ccccd)
r7.w=(uint4((asfloat(r0.wwww))<(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))*0xffffffffu).w;
// lt r8.x, l(0x3f733333), r0.w
r8.x=(uint4((asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u)))<(asfloat(r0.wwww)))*0xffffffffu).x;
// add r0.w, r0.w, v9.w
r0.w=(asuint((asfloat(r0.wwww))+(v9.wwww))).w;
// mul r0.w, r0.w, l(0x3f000000)
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// movc r0.w, r8.x, l(0x3f800000), r0.w
r0.w=(uint4((r8.xxxx).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.wwww).x,(r8.xxxx).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.wwww).y,(r8.xxxx).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.wwww).z,(r8.xxxx).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.wwww).w)).w;
// movc r0.w, r7.w, l(0x00000000), r0.w
r0.w=(uint4((r7.wwww).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r0.wwww).x,(r7.wwww).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r0.wwww).y,(r7.wwww).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r0.wwww).z,(r7.wwww).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r0.wwww).w)).w;
// lt r7.w, r0.w, cb0[152].z
r7.w=(uint4((asfloat(r0.wwww))<(float4(_LightArea,_LightArea,_LightArea,_LightArea)))*0xffffffffu).w;
// if_nz r7.w
if((r7.wwww).x!=0u) {
// ne r7.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[155].z
r7.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).w;
// movc r8.x, r6.x, cb0[174].y, cb0[155].w
r8.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).x:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).x,(r6.xxxx).y!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).y:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).y,(r6.xxxx).z!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).z:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).z,(r6.xxxx).w!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).w:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).w)).x;
// movc r8.y, r6.x, cb0[174].z, cb0[156].x
r8.y=(uint4((r6.xxxx).x!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).x:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).x,(r6.xxxx).y!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).y:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).y,(r6.xxxx).z!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).z:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).z,(r6.xxxx).w!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).w:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).w)).y;
// movc r8.xy, r6.yyyy, cb0[180].yzyy, r8.xyxx
r8.xy=(uint4((r6.yyyy).x!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionSoftness3,_ShadowTransitionRange3,_ShadowTransitionRange3))).x:(r8.xyxx).x,(r6.yyyy).y!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionSoftness3,_ShadowTransitionRange3,_ShadowTransitionRange3))).y:(r8.xyxx).y,(r6.yyyy).z!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionSoftness3,_ShadowTransitionRange3,_ShadowTransitionRange3))).z:(r8.xyxx).z,(r6.yyyy).w!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionSoftness3,_ShadowTransitionRange3,_ShadowTransitionRange3))).w:(r8.xyxx).w)).xy;
// movc r8.xy, r6.zzzz, cb0[186].yzyy, r8.xyxx
r8.xy=(uint4((r6.zzzz).x!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionSoftness4,_ShadowTransitionRange4,_ShadowTransitionRange4))).x:(r8.xyxx).x,(r6.zzzz).y!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionSoftness4,_ShadowTransitionRange4,_ShadowTransitionRange4))).y:(r8.xyxx).y,(r6.zzzz).z!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionSoftness4,_ShadowTransitionRange4,_ShadowTransitionRange4))).z:(r8.xyxx).z,(r6.zzzz).w!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionSoftness4,_ShadowTransitionRange4,_ShadowTransitionRange4))).w:(r8.xyxx).w)).xy;
// movc r8.xy, r6.wwww, cb0[192].yzyy, r8.xyxx
r8.xy=(uint4((r6.wwww).x!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionSoftness5,_ShadowTransitionRange5,_ShadowTransitionRange5))).x:(r8.xyxx).x,(r6.wwww).y!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionSoftness5,_ShadowTransitionRange5,_ShadowTransitionRange5))).y:(r8.xyxx).y,(r6.wwww).z!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionSoftness5,_ShadowTransitionRange5,_ShadowTransitionRange5))).z:(r8.xyxx).z,(r6.wwww).w!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionSoftness5,_ShadowTransitionRange5,_ShadowTransitionRange5))).w:(r8.xyxx).w)).xy;
// add r0.w, -r0.w, cb0[152].z
r0.w=(asuint((-(asfloat(r0.wwww)))+(float4(_LightArea,_LightArea,_LightArea,_LightArea)))).w;
// div r0.w, r0.w, r8.x
r0.w=(asuint((asfloat(r0.wwww))/(asfloat(r8.xxxx)))).w;
// ge r8.x, r0.w, l(0x3f800000)
r8.x=(uint4((asfloat(r0.wwww))>=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// add r0.w, r0.w, l(0x3c23d70a)
r0.w=(asuint((asfloat(r0.wwww))+(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).w;
// log r0.w, r0.w
r0.w=(asuint(log2(asfloat(r0.wwww)))).w;
// mul r0.w, r0.w, r8.y
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r8.yyyy)))).w;
// exp r0.w, r0.w
r0.w=(asuint(exp2(asfloat(r0.wwww)))).w;
// min r0.w, r0.w, l(0x3f800000)
r0.w=(asuint(min(asfloat(r0.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// movc r0.w, r8.x, l(0x3f800000), r0.w
r0.w=(uint4((r8.xxxx).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.wwww).x,(r8.xxxx).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.wwww).y,(r8.xxxx).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.wwww).z,(r8.xxxx).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.wwww).w)).w;
// movc r0.w, r7.w, r0.w, l(0x3f800000)
r0.w=(uint4((r7.wwww).x!=0u?(r0.wwww).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r7.wwww).y!=0u?(r0.wwww).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r7.wwww).z!=0u?(r0.wwww).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r7.wwww).w!=0u?(r0.wwww).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// mov r7.w, l(0x00000000)
r7.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// else
} else {
// mov r0.w, l(0x00000000)
r0.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov r7.w, l(0x3f800000)
r7.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// endif
}
// add r7.w, -r7.w, l(0x3f800000)
r7.w=(asuint((-(asfloat(r7.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// lt r8.x, l(0x3727c5ac), v8.w
r8.x=(uint4((asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu)))<(v8.wwww))*0xffffffffu).x;
// movc r7.w, r8.x, l(0x3f800000), r7.w
r7.w=(uint4((r8.xxxx).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r7.wwww).x,(r8.xxxx).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r7.wwww).y,(r8.xxxx).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r7.wwww).z,(r8.xxxx).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r7.wwww).w)).w;
// lt r8.x, l(0x3f000000), cb0[207].w
r8.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w)))*0xffffffffu).x;
// add r8.y, cb0[2].w, cb0[2].w
r8.y=(asuint((float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w))+(float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w)))).y;
// min r8.y, r8.y, l(0x3f800000)
r8.y=(asuint(min(asfloat(r8.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// movc r8.x, r8.x, r8.y, l(0x3f800000)
r8.x=(uint4((r8.xxxx).x!=0u?(r8.yyyy).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r8.xxxx).y!=0u?(r8.yyyy).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r8.xxxx).z!=0u?(r8.yyyy).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r8.xxxx).w!=0u?(r8.yyyy).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).x;
// lt r8.y, l(0x3f666666), r4.x
r8.y=(uint4((asfloat(uint4(0x3f666666u,0x3f666666u,0x3f666666u,0x3f666666u)))<(asfloat(r4.xxxx)))*0xffffffffu).y;
// if_nz r8.y
if((r8.yyyy).x!=0u) {
// mul r8.yzw, v7.yyyy, cb2[15].xxyz
r8.yzw=(asuint((v7.yyyy)*(float4(unity_WorldToCamera[0][1],unity_WorldToCamera[0][1],unity_WorldToCamera[1][1],unity_WorldToCamera[2][1])))).yzw;
// mad r8.yzw, cb2[14].xxyz, v7.xxxx, r8.yyzw
r8.yzw=(asuint(mad(float4(unity_WorldToCamera[0][0],unity_WorldToCamera[0][0],unity_WorldToCamera[1][0],unity_WorldToCamera[2][0]),v7.xxxx,asfloat(r8.yyzw)))).yzw;
// mad r9.xyz, cb2[16].xyzx, v7.zzzz, r8.yzwy
r9.xyz=(asuint(mad(float4(unity_WorldToCamera[0][2],unity_WorldToCamera[1][2],unity_WorldToCamera[2][2],unity_WorldToCamera[0][2]),v7.zzzz,asfloat(r8.yzwy)))).xyz;
// add r9.w, r9.y, cb0[245].z
r9.w=(asuint((asfloat(r9.yyyy))+(float4(_MTSpecularOffset,_MTSpecularOffset,_MTSpecularOffset,_MTSpecularOffset)))).w;
// dp3 r8.y, r9.xzwx, r9.xzwx
r8.y=(asuint(dot((asfloat(r9.xzwx)).xyz,(asfloat(r9.xzwx)).xyz).xxxx)).y;
// rsq r8.y, r8.y
r8.y=(asuint(rsqrt(asfloat(r8.yyyy)))).y;
// mul r9.yz, r8.yyyy, r9.xxwx
r9.yz=(asuint((asfloat(r8.yyyy))*(asfloat(r9.xxwx)))).yz;
// mul r9.x, r9.y, cb0[196].z
r9.x=(asuint((asfloat(r9.yyyy))*(float4(_MTMapTileScale,_MTMapTileScale,_MTMapTileScale,_MTMapTileScale)))).x;
// mad r8.yz, r9.xxzx, l(0x00000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x00000000, 0x3f000000, 0x3f000000, 0x00000000)
r8.yz=(asuint(mad(asfloat(r9.xxzx),asfloat(uint4(0x00000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x00000000u,0x3f000000u,0x3f000000u,0x00000000u))))).yz;
// sample_indexable(texture2d)(float,float,float,float) r8.y, r8.yzyy, t2.yxzw, s2
r8.y=(asuint((_MTMap.Sample(sampler_MTMap,(asfloat(r8.yzyy)).xy)).yxzw)).y;
// mul_sat r8.y, r8.y, cb0[196].y
r8.y=(asuint(saturate((asfloat(r8.yyyy))*(float4(_MTMapBrightness,_MTMapBrightness,_MTMapBrightness,_MTMapBrightness))))).y;
// add r9.xyz, cb0[197].xyzx, -cb0[198].xyzx
r9.xyz=(asuint((float4(_MTMapLightColor.x,_MTMapLightColor.y,_MTMapLightColor.z,_MTMapLightColor.x))+(-(float4(_MTMapDarkColor.x,_MTMapDarkColor.y,_MTMapDarkColor.z,_MTMapDarkColor.x))))).xyz;
// mad r8.yzw, r8.yyyy, r9.xxyz, cb0[198].xxyz
r8.yzw=(asuint(mad(asfloat(r8.yyyy),asfloat(r9.xxyz),float4(_MTMapDarkColor.x,_MTMapDarkColor.x,_MTMapDarkColor.y,_MTMapDarkColor.z)))).yzw;
// mul r8.yzw, r7.xxyz, r8.yyzw
r8.yzw=(asuint((asfloat(r7.xxyz))*(asfloat(r8.yyzw)))).yzw;
// dp3 r9.x, v7.xyzx, r2.xyzx
r9.x=(asuint(dot((v7.xyzx).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).x;
// max r9.x, r9.x, l(0x3a83126f)
r9.x=(asuint(max(asfloat(r9.xxxx),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).x;
// log r9.x, r9.x
r9.x=(asuint(log2(asfloat(r9.xxxx)))).x;
// mul r9.x, r9.x, cb0[199].w
r9.x=(asuint((asfloat(r9.xxxx))*(float4(_MTShininess,_MTShininess,_MTShininess,_MTShininess)))).x;
// exp r9.x, r9.x
r9.x=(asuint(exp2(asfloat(r9.xxxx)))).x;
// mul_sat r9.x, r9.x, cb0[200].w
r9.x=(asuint(saturate((asfloat(r9.xxxx))*(float4(_MTSpecularScale,_MTSpecularScale,_MTSpecularScale,_MTSpecularScale))))).x;
// mad r1.xzw, r1.xxzw, l(0xbf800000, 0x00000000, 0x3f800000, 0xbf800000), r0.xxyz
r1.xzw=(asuint(mad(asfloat(r1.xxzw),asfloat(uint4(0xbf800000u,0x00000000u,0x3f800000u,0xbf800000u)),asfloat(r0.xxyz)))).xzw;
// dp3 r9.z, r1.xzwx, r1.xzwx
r9.z=(asuint(dot((asfloat(r1.xzwx)).xyz,(asfloat(r1.xzwx)).xyz).xxxx)).z;
// rsq r9.z, r9.z
r9.z=(asuint(rsqrt(asfloat(r9.zzzz)))).z;
// mul r1.xzw, r1.xxzw, r9.zzzz
r1.xzw=(asuint((asfloat(r1.xxzw))*(asfloat(r9.zzzz)))).xzw;
// dp3 r1.x, v7.xyzx, r1.xzwx
r1.x=(asuint(dot((v7.xyzx).xyz,(asfloat(r1.xzwx)).xyz).xxxx)).x;
// max r1.x, r1.x, l(0x3a83126f)
r1.x=(asuint(max(asfloat(r1.xxxx),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).x;
// lt r1.z, cb0[201].z, r9.x
r1.z=(uint4((float4(_MTSharpLayerOffset,_MTSharpLayerOffset,_MTSharpLayerOffset,_MTSharpLayerOffset))<(asfloat(r9.xxxx)))*0xffffffffu).z;
// ne r1.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[201].y
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_MTUseSpecularRamp,_MTUseSpecularRamp,_MTUseSpecularRamp,_MTUseSpecularRamp)))*0xffffffffu).w;
// mov r9.y, l(0x3f000000)
r9.y=(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).y;
// sample_indexable(texture2d)(float,float,float,float) r9.yzw, r9.xyxx, t3.wxyz, s3
r9.yzw=(asuint((_MTSpecularRamp.Sample(sampler_MTSpecularRamp,(asfloat(r9.xyxx)).xy)).wxyz)).yzw;
// mul r9.yzw, r4.zzzz, r9.yyzw
r9.yzw=(asuint((asfloat(r4.zzzz))*(asfloat(r9.yyzw)))).yzw;
// mul r10.xyz, r9.xxxx, cb0[200].xyzx
r10.xyz=(asuint((asfloat(r9.xxxx))*(float4(_MTSpecularColor.x,_MTSpecularColor.y,_MTSpecularColor.z,_MTSpecularColor.x)))).xyz;
// mul r10.xyz, r4.zzzz, r10.xyzx
r10.xyz=(asuint((asfloat(r4.zzzz))*(asfloat(r10.xyzx)))).xyz;
// movc r9.xyz, r1.wwww, r9.yzwy, r10.xyzx
r9.xyz=(uint4((r1.wwww).x!=0u?(r9.yzwy).x:(r10.xyzx).x,(r1.wwww).y!=0u?(r9.yzwy).y:(r10.xyzx).y,(r1.wwww).z!=0u?(r9.yzwy).z:(r10.xyzx).z,(r1.wwww).w!=0u?(r9.yzwy).w:(r10.xyzx).w)).xyz;
// movc r9.xyz, r1.zzzz, cb0[202].xyzx, r9.xyzx
r9.xyz=(uint4((r1.zzzz).x!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).x:(r9.xyzx).x,(r1.zzzz).y!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).y:(r9.xyzx).y,(r1.zzzz).z!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).z:(r9.xyzx).z,(r1.zzzz).w!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z,_MTSharpLayerColor.x))).w:(r9.xyzx).w)).xyz;
// mul r1.z, cb0[199].w, l(0x41200000)
r1.z=(asuint((float4(_MTShininess,_MTShininess,_MTShininess,_MTShininess))*(asfloat(uint4(0x41200000u,0x41200000u,0x41200000u,0x41200000u))))).z;
// log r1.x, r1.x
r1.x=(asuint(log2(asfloat(r1.xxxx)))).x;
// mul r1.x, r1.x, r1.z
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(r1.zzzz)))).x;
// exp r1.x, r1.x
r1.x=(asuint(exp2(asfloat(r1.xxxx)))).x;
// min r1.x, r1.x, l(0x3f800000)
r1.x=(asuint(min(asfloat(r1.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mul r1.x, r1.x, cb0[245].w
r1.x=(asuint((asfloat(r1.xxxx))*(float4(_MTSpecularShadowScale,_MTSpecularShadowScale,_MTSpecularShadowScale,_MTSpecularShadowScale)))).x;
// mad r1.xzw, r1.xxxx, r4.zzzz, r9.xxyz
r1.xzw=(asuint(mad(asfloat(r1.xxxx),asfloat(r4.zzzz),asfloat(r9.xxyz)))).xzw;
// add r9.x, cb0[201].x, l(0xbf800000)
r9.x=(asuint((float4(_MTSpecularAttenInShadow,_MTSpecularAttenInShadow,_MTSpecularAttenInShadow,_MTSpecularAttenInShadow))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).x;
// mad r9.x, v8.w, r9.x, l(0x3f800000)
r9.x=(asuint(mad(v8.wwww,asfloat(r9.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mul r1.xzw, r1.xxzw, r9.xxxx
r1.xzw=(asuint((asfloat(r1.xxzw))*(asfloat(r9.xxxx)))).xzw;
// ne r9.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[155].z
r9.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).x;
// add r9.yzw, cb0[199].xxyz, l(0x00000000, 0xbf800000, 0xbf800000, 0xbf800000)
r9.yzw=(asuint((float4(_MTShadowMultiColor.x,_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z))+(asfloat(uint4(0x00000000u,0xbf800000u,0xbf800000u,0xbf800000u))))).yzw;
// mad r9.yzw, r0.wwww, r9.yyzw, l(0x00000000, 0x3f800000, 0x3f800000, 0x3f800000)
r9.yzw=(asuint(mad(asfloat(r0.wwww),asfloat(r9.yyzw),asfloat(uint4(0x00000000u,0x3f800000u,0x3f800000u,0x3f800000u))))).yzw;
// movc r9.xyz, r9.xxxx, r9.yzwy, cb0[199].xyzx
r9.xyz=(uint4((r9.xxxx).x!=0u?(r9.yzwy).x:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).x,(r9.xxxx).y!=0u?(r9.yzwy).y:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).y,(r9.xxxx).z!=0u?(r9.yzwy).z:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).z,(r9.xxxx).w!=0u?(r9.yzwy).w:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).w)).xyz;
// mul r10.xyz, r8.yzwy, r9.xyzx
r10.xyz=(asuint((asfloat(r8.yzwy))*(asfloat(r9.xyzx)))).xyz;
// ne r9.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r7.w
r9.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r7.wwww)))*0xffffffffu).w;
// movc r9.xyz, r9.wwww, r9.xyzx, cb0[204].xxxx
r9.xyz=(uint4((r9.wwww).x!=0u?(r9.xyzx).x:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).x,(r9.wwww).y!=0u?(r9.xyzx).y:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).y,(r9.wwww).z!=0u?(r9.xyzx).z:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).z,(r9.wwww).w!=0u?(r9.xyzx).w:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).w)).xyz;
// mul r11.xyz, r8.yzwy, r9.xyzx
r11.xyz=(asuint((asfloat(r8.yzwy))*(asfloat(r9.xyzx)))).xyz;
// lt r9.w, r8.x, l(0x3f800000)
r9.w=(uint4((asfloat(r8.xxxx))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// mad r8.yzw, r8.yyzw, r9.xxyz, -r10.xxyz
r8.yzw=(asuint(mad(asfloat(r8.yyzw),asfloat(r9.xxyz),-(asfloat(r10.xxyz))))).yzw;
// mad r8.yzw, r8.xxxx, r8.yyzw, r10.xxyz
r8.yzw=(asuint(mad(asfloat(r8.xxxx),asfloat(r8.yyzw),asfloat(r10.xxyz)))).yzw;
// movc r8.yzw, r9.wwww, r8.yyzw, r11.xxyz
r8.yzw=(uint4((r9.wwww).x!=0u?(r8.yyzw).x:(r11.xxyz).x,(r9.wwww).y!=0u?(r8.yyzw).y:(r11.xxyz).y,(r9.wwww).z!=0u?(r8.yyzw).z:(r11.xxyz).z,(r9.wwww).w!=0u?(r8.yyzw).w:(r11.xxyz).w)).yzw;
// mul r1.xzw, r1.xxzw, cb0[204].xxxx
r1.xzw=(asuint((asfloat(r1.xxzw))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xzw;
// else
} else {
// eq r9.x, r2.w, l(0x3f800000)
r9.x=(uint4((asfloat(r2.wwww))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// if_nz r9.x
if((r9.xxxx).x!=0u) {
// ne r9.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[153].w
r9.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).y;
// add r11.xyz, cb0[153].xyzx, -cb0[154].xyzx
r11.xyz=(asuint((float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))+(-(float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x))))).xyz;
// mad r11.xyz, cb0[205].wwww, r11.xyzx, cb0[154].xyzx
r11.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r11.xyzx),float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x)))).xyz;
// movc r9.yzw, r9.yyyy, r11.xxyz, cb0[153].xxyz
r9.yzw=(uint4((r9.yyyy).x!=0u?(r11.xxyz).x:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z))).x,(r9.yyyy).y!=0u?(r11.xxyz).y:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z))).y,(r9.yyyy).z!=0u?(r11.xxyz).z:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z))).z,(r9.yyyy).w!=0u?(r11.xxyz).w:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z))).w)).yzw;
// else
} else {
// if_nz r6.x
if((r6.xxxx).x!=0u) {
// ne r10.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[153].w
r10.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).w;
// add r11.xyz, cb0[171].xyzx, -cb0[172].xyzx
r11.xyz=(asuint((float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))+(-(float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x))))).xyz;
// mad r11.xyz, cb0[205].wwww, r11.xyzx, cb0[172].xyzx
r11.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r11.xyzx),float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x)))).xyz;
// movc r9.yzw, r10.wwww, r11.xxyz, cb0[171].xxyz
r9.yzw=(uint4((r10.wwww).x!=0u?(r11.xxyz).x:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z))).x,(r10.wwww).y!=0u?(r11.xxyz).y:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z))).y,(r10.wwww).z!=0u?(r11.xxyz).z:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z))).z,(r10.wwww).w!=0u?(r11.xxyz).w:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z))).w)).yzw;
// else
} else {
// ne r10.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[153].w
r10.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).w;
// add r11.xyz, cb0[177].xyzx, -cb0[178].xyzx
r11.xyz=(asuint((float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))+(-(float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x))))).xyz;
// mad r11.xyz, cb0[205].wwww, r11.xyzx, cb0[178].xyzx
r11.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r11.xyzx),float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x)))).xyz;
// movc r11.xyz, r10.wwww, r11.xyzx, cb0[177].xyzx
r11.xyz=(uint4((r10.wwww).x!=0u?(r11.xyzx).x:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).x,(r10.wwww).y!=0u?(r11.xyzx).y:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).y,(r10.wwww).z!=0u?(r11.xyzx).z:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).z,(r10.wwww).w!=0u?(r11.xyzx).w:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).w)).xyz;
// add r12.xyz, cb0[183].xyzx, -cb0[184].xyzx
r12.xyz=(asuint((float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))+(-(float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x))))).xyz;
// mad r12.xyz, cb0[205].wwww, r12.xyzx, cb0[184].xyzx
r12.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r12.xyzx),float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x)))).xyz;
// movc r12.xyz, r10.wwww, r12.xyzx, cb0[183].xyzx
r12.xyz=(uint4((r10.wwww).x!=0u?(r12.xyzx).x:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).x,(r10.wwww).y!=0u?(r12.xyzx).y:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).y,(r10.wwww).z!=0u?(r12.xyzx).z:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).z,(r10.wwww).w!=0u?(r12.xyzx).w:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).w)).xyz;
// add r13.xyz, cb0[189].xyzx, -cb0[190].xyzx
r13.xyz=(asuint((float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))+(-(float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x))))).xyz;
// mad r13.xyz, cb0[205].wwww, r13.xyzx, cb0[190].xyzx
r13.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r13.xyzx),float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x)))).xyz;
// movc r13.xyz, r10.wwww, r13.xyzx, cb0[189].xyzx
r13.xyz=(uint4((r10.wwww).x!=0u?(r13.xyzx).x:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).x,(r10.wwww).y!=0u?(r13.xyzx).y:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).y,(r10.wwww).z!=0u?(r13.xyzx).z:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).z,(r10.wwww).w!=0u?(r13.xyzx).w:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).w)).xyz;
// movc r12.xyz, r6.zzzz, r12.xyzx, r13.xyzx
r12.xyz=(uint4((r6.zzzz).x!=0u?(r12.xyzx).x:(r13.xyzx).x,(r6.zzzz).y!=0u?(r12.xyzx).y:(r13.xyzx).y,(r6.zzzz).z!=0u?(r12.xyzx).z:(r13.xyzx).z,(r6.zzzz).w!=0u?(r12.xyzx).w:(r13.xyzx).w)).xyz;
// movc r9.yzw, r6.yyyy, r11.xxyz, r12.xxyz
r9.yzw=(uint4((r6.yyyy).x!=0u?(r11.xxyz).x:(r12.xxyz).x,(r6.yyyy).y!=0u?(r11.xxyz).y:(r12.xxyz).y,(r6.yyyy).z!=0u?(r11.xxyz).z:(r12.xxyz).z,(r6.yyyy).w!=0u?(r11.xxyz).w:(r12.xxyz).w)).yzw;
// endif
}
// endif
}
// lt r10.w, r8.x, l(0x3f800000)
r10.w=(uint4((asfloat(r8.xxxx))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// and r11.xyz, r9.yzwy, r10.wwww
r11.xyz=((r9.yzwy)&(r10.wwww)).xyz;
// ne r11.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[155].z
r11.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).w;
// ne r12.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v8.w
r12.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v8.wwww))*0xffffffffu).x;
// not r12.x, r12.x
r12.x=(~(r12.xxxx)).x;
// and r11.w, r11.w, r12.x
r11.w=((r11.wwww)&(r12.xxxx)).w;
// add r12.xyz, r9.yzwy, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r12.xyz=(asuint((asfloat(r9.yzwy))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r12.xyz, r0.wwww, r12.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r12.xyz=(asuint(mad(asfloat(r0.wwww),asfloat(r12.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r12.xyz, r11.wwww, r12.xyzx, r9.yzwy
r12.xyz=(uint4((r11.wwww).x!=0u?(r12.xyzx).x:(r9.yzwy).x,(r11.wwww).y!=0u?(r12.xyzx).y:(r9.yzwy).y,(r11.wwww).z!=0u?(r12.xyzx).z:(r9.yzwy).z,(r11.wwww).w!=0u?(r12.xyzx).w:(r9.yzwy).w)).xyz;
// mul r10.xyz, r7.xyzx, r9.yzwy
r10.xyz=(asuint((asfloat(r7.xyzx))*(asfloat(r9.yzwy)))).xyz;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r7.w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r7.wwww)))*0xffffffffu).w;
// mul r9.yzw, r7.xxyz, r12.xxyz
r9.yzw=(asuint((asfloat(r7.xxyz))*(asfloat(r12.xxyz)))).yzw;
// mul r12.xyz, r7.xyzx, cb0[204].xxxx
r12.xyz=(asuint((asfloat(r7.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// movc r9.yzw, r0.wwww, r9.yyzw, r12.xxyz
r9.yzw=(uint4((r0.wwww).x!=0u?(r9.yyzw).x:(r12.xxyz).x,(r0.wwww).y!=0u?(r9.yyzw).y:(r12.xxyz).y,(r0.wwww).z!=0u?(r9.yyzw).z:(r12.xxyz).z,(r0.wwww).w!=0u?(r9.yyzw).w:(r12.xxyz).w)).yzw;
// mul r12.xyz, r7.xyzx, r11.xyzx
r12.xyz=(asuint((asfloat(r7.xyzx))*(asfloat(r11.xyzx)))).xyz;
// mad r11.xyz, -r7.xyzx, r11.xyzx, r9.yzwy
r11.xyz=(asuint(mad(-(asfloat(r7.xyzx)),asfloat(r11.xyzx),asfloat(r9.yzwy)))).xyz;
// mad r11.xyz, r8.xxxx, r11.xyzx, r12.xyzx
r11.xyz=(asuint(mad(asfloat(r8.xxxx),asfloat(r11.xyzx),asfloat(r12.xyzx)))).xyz;
// movc r8.yzw, r10.wwww, r11.xxyz, r9.yyzw
r8.yzw=(uint4((r10.wwww).x!=0u?(r11.xxyz).x:(r9.yyzw).x,(r10.wwww).y!=0u?(r11.xxyz).y:(r9.yyzw).y,(r10.wwww).z!=0u?(r11.xxyz).z:(r9.yyzw).z,(r10.wwww).w!=0u?(r11.xxyz).w:(r9.yyzw).w)).yzw;
// movc r0.w, r6.z, cb0[184].w, cb0[190].w
r0.w=(uint4((r6.zzzz).x!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).x:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).x,(r6.zzzz).y!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).y:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).y,(r6.zzzz).z!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).z:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).z,(r6.zzzz).w!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).w:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).w)).w;
// movc r7.w, r6.z, cb0[186].x, cb0[192].x
r7.w=(uint4((r6.zzzz).x!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).x:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).x,(r6.zzzz).y!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).y:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).y,(r6.zzzz).z!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).z:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).z,(r6.zzzz).w!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).w:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).w)).w;
// movc r11.xyzw, r6.zzzz, cb0[185].xyzw, cb0[191].xyzw
r11.xyzw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).x:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).x,(r6.zzzz).y!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).y:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).y,(r6.zzzz).z!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).z:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).z,(r6.zzzz).w!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).w:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).w)).xyzw;
// movc r0.w, r6.y, cb0[178].w, r0.w
r0.w=(uint4((r6.yyyy).x!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).x:(r0.wwww).x,(r6.yyyy).y!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).y:(r0.wwww).y,(r6.yyyy).z!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).z:(r0.wwww).z,(r6.yyyy).w!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).w:(r0.wwww).w)).w;
// movc r7.w, r6.y, cb0[180].x, r7.w
r7.w=(uint4((r6.yyyy).x!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).x:(r7.wwww).x,(r6.yyyy).y!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).y:(r7.wwww).y,(r6.yyyy).z!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).z:(r7.wwww).z,(r6.yyyy).w!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).w:(r7.wwww).w)).w;
// movc r11.xyzw, r6.yyyy, cb0[179].xyzw, r11.xyzw
r11.xyzw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).x:(r11.xyzw).x,(r6.yyyy).y!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).y:(r11.xyzw).y,(r6.yyyy).z!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).z:(r11.xyzw).z,(r6.yyyy).w!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).w:(r11.xyzw).w)).xyzw;
// movc r12.x, r6.x, cb0[172].w, r0.w
r12.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).x:(r0.wwww).x,(r6.xxxx).y!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).y:(r0.wwww).y,(r6.xxxx).z!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).z:(r0.wwww).z,(r6.xxxx).w!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).w:(r0.wwww).w)).x;
// movc r12.y, r6.x, cb0[173].x, r11.x
r12.y=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).x:(r11.xxxx).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).y:(r11.xxxx).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).z:(r11.xxxx).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).w:(r11.xxxx).w)).y;
// movc r0.w, r6.x, cb0[174].x, r7.w
r0.w=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).x:(r7.wwww).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).y:(r7.wwww).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).z:(r7.wwww).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).w:(r7.wwww).w)).w;
// movc r9.yzw, r6.xxxx, cb0[173].yyzw, r11.yyzw
r9.yzw=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z))).x:(r11.yyzw).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z))).y:(r11.yyzw).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z))).z:(r11.yyzw).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z))).w:(r11.yyzw).w)).yzw;
// movc r9.yzw, r9.xxxx, cb0[156].yyzw, r9.yyzw
r9.yzw=(uint4((r9.xxxx).x!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.x,_SpecularColor.y,_SpecularColor.z))).x:(r9.yyzw).x,(r9.xxxx).y!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.x,_SpecularColor.y,_SpecularColor.z))).y:(r9.yyzw).y,(r9.xxxx).z!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.x,_SpecularColor.y,_SpecularColor.z))).z:(r9.yyzw).z,(r9.xxxx).w!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.x,_SpecularColor.y,_SpecularColor.z))).w:(r9.yyzw).w)).yzw;
// movc r11.xy, r9.xxxx, cb0[158].xyxx, r12.xyxx
r11.xy=(uint4((r9.xxxx).x!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).x:(r12.xyxx).x,(r9.xxxx).y!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).y:(r12.xyxx).y,(r9.xxxx).z!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).z:(r12.xyxx).z,(r9.xxxx).w!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).w:(r12.xyxx).w)).xy;
// movc r0.w, r9.x, cb0[157].w, r0.w
r0.w=(uint4((r9.xxxx).x!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).x:(r0.wwww).x,(r9.xxxx).y!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).y:(r0.wwww).y,(r9.xxxx).z!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).z:(r0.wwww).z,(r9.xxxx).w!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).w:(r0.wwww).w)).w;
// dp3 r2.x, v7.xyzx, r2.xyzx
r2.x=(asuint(dot((v7.xyzx).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).x;
// max r2.x, r2.x, l(0x38d1b717)
r2.x=(asuint(max(asfloat(r2.xxxx),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).x;
// log r2.x, r2.x
r2.x=(asuint(log2(asfloat(r2.xxxx)))).x;
// mul r2.x, r2.x, r11.x
r2.x=(asuint((asfloat(r2.xxxx))*(asfloat(r11.xxxx)))).x;
// exp r2.x, r2.x
r2.x=(asuint(exp2(asfloat(r2.xxxx)))).x;
// add r2.y, -r4.z, l(0x3f800000)
r2.y=(asuint((-(asfloat(r4.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// lt r2.x, r2.y, r2.x
r2.x=(uint4((asfloat(r2.yyyy))<(asfloat(r2.xxxx)))*0xffffffffu).x;
// mul r9.xyz, r9.yzwy, r11.yyyy
r9.xyz=(asuint((asfloat(r9.yzwy))*(asfloat(r11.yyyy)))).xyz;
// mul r9.xyz, r4.xxxx, r9.xyzx
r9.xyz=(asuint((asfloat(r4.xxxx))*(asfloat(r9.xyzx)))).xyz;
// mad r3.xyz, r3.xyzx, r5.yzwy, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r3.xyz=(asuint(mad(asfloat(r3.xyzx),asfloat(r5.yzwy),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r3.xyz, r0.wwww, r3.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r3.xyz=(asuint(mad(asfloat(r0.wwww),asfloat(r3.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mul r9.xyz, r3.xyzx, r9.xyzx
r9.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r9.xyzx)))).xyz;
// mov r9.w, l(0x3f800000)
r9.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// and r9.xyzw, r2.xxxx, r9.xyzw
r9.xyzw=((r2.xxxx)&(r9.xyzw)).xyzw;
// mul r2.xyz, r9.xyzx, cb0[204].xxxx
r2.xyz=(asuint((asfloat(r9.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// mul r1.xzw, r9.wwww, r2.xxyz
r1.xzw=(asuint((asfloat(r9.wwww))*(asfloat(r2.xxyz)))).xzw;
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
// mad r0.zw, v10.zzzw, cb0[234].xxxy, cb0[234].zzzw
r0.zw=(asuint(mad(v10.zzzw,float4(_WeaponPatternTex_ST.x,_WeaponPatternTex_ST.x,_WeaponPatternTex_ST.x,_WeaponPatternTex_ST.y),float4(_WeaponPatternTex_ST.z,_WeaponPatternTex_ST.z,_WeaponPatternTex_ST.z,_WeaponPatternTex_ST.w)))).zw;
// mul r2.x, cb0[235].x, cb1[0].y
r2.x=(asuint((float4(_Pattern_Speed,_Pattern_Speed,_Pattern_Speed,_Pattern_Speed))*(float4(_Time.y,_Time.y,_Time.y,_Time.y)))).x;
// frc r2.x, r2.x
r2.x=(asuint(frac(asfloat(r2.xxxx)))).x;
// add r0.zw, r0.zzzw, r2.xxxx
r0.zw=(asuint((asfloat(r0.zzzw))+(asfloat(r2.xxxx)))).zw;
// sample_indexable(texture2d)(float,float,float,float) r0.z, r0.zwzz, t4.yzxw, s4
r0.z=(asuint((_WeaponPatternTex.Sample(sampler_WeaponPatternTex,(asfloat(r0.zwzz)).xy)).yzxw)).z;
// add r0.w, cb0[235].y, l(0xbe800000)
r0.w=(asuint((float4(_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue))+(asfloat(uint4(0xbe800000u,0xbe800000u,0xbe800000u,0xbe800000u))))).w;
// mul r0.w, r0.w, l(0x40c8f5c3)
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x40c8f5c3u,0x40c8f5c3u,0x40c8f5c3u,0x40c8f5c3u))))).w;
// sincos r0.w, null, r0.w
{ float4 sourceAngle=asfloat(r0.wwww); float4 sourceSin,sourceCos; sincos(sourceAngle,sourceSin,sourceCos);
r0.w=asuint(sourceSin).w;
}
// add r0.w, r0.w, l(0x3f800000)
r0.w=(asuint((asfloat(r0.wwww))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mul r0.w, r0.w, l(0x3f000000)
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mad r0.y, r0.y, l(0x3f8ccccd), r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(uint4(0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu,0x3f8ccccdu)),asfloat(r0.zzzz)))).y;
// ne r0.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[235].z
r0.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DissolveDirection_Toggle,_DissolveDirection_Toggle,_DissolveDirection_Toggle,_DissolveDirection_Toggle)))*0xffffffffu).z;
// add r2.x, -v10.w, l(0x3f800000)
r2.x=(asuint((-(v10.wwww))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r0.z, r0.z, r2.x, v10.w
r0.z=(uint4((r0.zzzz).x!=0u?(r2.xxxx).x:(asuint(v10.wwww)).x,(r0.zzzz).y!=0u?(r2.xxxx).y:(asuint(v10.wwww)).y,(r0.zzzz).z!=0u?(r2.xxxx).z:(asuint(v10.wwww)).z,(r0.zzzz).w!=0u?(r2.xxxx).w:(asuint(v10.wwww)).w)).z;
// mad r0.z, cb0[235].y, l(0x40066666), r0.z
r0.z=(asuint(mad(float4(_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue,_WeaponDissolveValue),asfloat(uint4(0x40066666u,0x40066666u,0x40066666u,0x40066666u)),asfloat(r0.zzzz)))).z;
// add r2.y, r0.z, l(0xbf800000)
r2.y=(asuint((asfloat(r0.zzzz))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).y;
// mov r2.x, v10.z
r2.x=(asuint(v10.zzzz)).x;
// sample_indexable(texture2d)(float,float,float,float) r2.xy, r2.xyxx, t5.xyzw, s5
r2.xy=(asuint((_WeaponDissolveTex.Sample(sampler_WeaponDissolveTex,(asfloat(r2.xyxx)).xy)).xyzw)).xy;
// mul r0.z, r2.y, l(0x40400000)
r0.z=(asuint((asfloat(r2.yyyy))*(asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mad r0.y, r0.y, r0.w, r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r0.wwww),asfloat(r0.zzzz)))).y;
// and r0.z, r5.x, l(0x3f800000)
r0.z=((r5.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).z;
// mov_sat r0.x, r0.x
r0.x=(asuint(saturate(asfloat(r0.xxxx)))).x;
// add r0.x, -r0.x, l(0x3f800000)
r0.x=(asuint((-(asfloat(r0.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// max r0.x, r0.x, l(0x38d1b717)
r0.x=(asuint(max(asfloat(r0.xxxx),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).x;
// log r0.x, r0.x
r0.x=(asuint(log2(asfloat(r0.xxxx)))).x;
// mul r0.w, r0.x, cb0[243].y
r0.w=(asuint((asfloat(r0.xxxx))*(float4(_SkillEmisssionPower,_SkillEmisssionPower,_SkillEmisssionPower,_SkillEmisssionPower)))).w;
// exp r0.w, r0.w
r0.w=(asuint(exp2(asfloat(r0.wwww)))).w;
// mul r3.xyz, r0.wwww, cb0[244].xyzx
r3.xyz=(asuint((asfloat(r0.wwww))*(float4(_SkillEmisssionColor.x,_SkillEmisssionColor.y,_SkillEmisssionColor.z,_SkillEmisssionColor.x)))).xyz;
// mul r3.xyz, r3.xyzx, cb0[245].xxxx
r3.xyz=(asuint((asfloat(r3.xyzx))*(float4(_SkillEmissionScaler,_SkillEmissionScaler,_SkillEmissionScaler,_SkillEmissionScaler)))).xyz;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[243].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_EmissionMaskID2,_EmissionMaskID2,_EmissionMaskID2,_EmissionMaskID2)))*0xffffffffu).w;
// mul r5.xyz, r0.zzzz, r3.xyzx
r5.xyz=(asuint((asfloat(r0.zzzz))*(asfloat(r3.xyzx)))).xyz;
// movc r3.xyz, r0.wwww, r5.xyzx, r3.xyzx
r3.xyz=(uint4((r0.wwww).x!=0u?(r5.xyzx).x:(r3.xyzx).x,(r0.wwww).y!=0u?(r5.xyzx).y:(r3.xyzx).y,(r0.wwww).z!=0u?(r5.xyzx).z:(r3.xyzx).z,(r0.wwww).w!=0u?(r5.xyzx).w:(r3.xyzx).w)).xyz;
// mad r0.yzw, r0.yyyy, cb0[233].xxyz, r3.xxyz
r0.yzw=(asuint(mad(asfloat(r0.yyyy),float4(_WeaponPatternColor.x,_WeaponPatternColor.x,_WeaponPatternColor.y,_WeaponPatternColor.z),asfloat(r3.xxyz)))).yzw;
// add r3.xyz, r0.yzwy, r8.yzwy
r3.xyz=(asuint((asfloat(r0.yzwy))+(asfloat(r8.yzwy)))).xyz;
// mul r5.xyz, r7.xyzx, cb0[163].xyzx
r5.xyz=(asuint((asfloat(r7.xyzx))*(float4(_EmissionColor_MHY.x,_EmissionColor_MHY.y,_EmissionColor_MHY.z,_EmissionColor_MHY.x)))).xyz;
// mul r5.xyz, r5.xyzx, cb0[162].zzzz
r5.xyz=(asuint((asfloat(r5.xyzx))*(float4(_EmissionScaler,_EmissionScaler,_EmissionScaler,_EmissionScaler)))).xyz;
// mul r7.xyz, cb0[170].yzwy, cb0[170].xxxx
r7.xyz=(asuint((float4(_EmissionColor_MHY2.x,_EmissionColor_MHY2.y,_EmissionColor_MHY2.z,_EmissionColor_MHY2.x))*(float4(_EmissionScaler2,_EmissionScaler2,_EmissionScaler2,_EmissionScaler2)))).xyz;
// mul r8.yzw, cb0[175].wwww, cb0[176].xxyz
r8.yzw=(asuint((float4(_EmissionScaler3,_EmissionScaler3,_EmissionScaler3,_EmissionScaler3))*(float4(_EmissionColor_MHY3.x,_EmissionColor_MHY3.x,_EmissionColor_MHY3.y,_EmissionColor_MHY3.z)))).yzw;
// mul r9.xyz, cb0[181].wwww, cb0[182].xyzx
r9.xyz=(asuint((float4(_EmissionScaler4,_EmissionScaler4,_EmissionScaler4,_EmissionScaler4))*(float4(_EmissionColor_MHY4.x,_EmissionColor_MHY4.y,_EmissionColor_MHY4.z,_EmissionColor_MHY4.x)))).xyz;
// mul r11.xyz, cb0[187].wwww, cb0[188].xyzx
r11.xyz=(asuint((float4(_EmissionScaler5,_EmissionScaler5,_EmissionScaler5,_EmissionScaler5))*(float4(_EmissionColor_MHY5.x,_EmissionColor_MHY5.y,_EmissionColor_MHY5.z,_EmissionColor_MHY5.x)))).xyz;
// eq r2.y, r2.w, l(0x3f800000)
r2.y=(uint4((asfloat(r2.wwww))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// mul r12.xyz, cb0[162].wwww, cb0[164].xyzx
r12.xyz=(asuint((float4(_EmissionScaler1,_EmissionScaler1,_EmissionScaler1,_EmissionScaler1))*(float4(_EmissionColor_MHY1.x,_EmissionColor_MHY1.y,_EmissionColor_MHY1.z,_EmissionColor_MHY1.x)))).xyz;
// mul r12.xyz, r5.xyzx, r12.xyzx
r12.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(r12.xyzx)))).xyz;
// mul r7.xyz, r5.xyzx, r7.xyzx
r7.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(r7.xyzx)))).xyz;
// mul r8.yzw, r5.xxyz, r8.yyzw
r8.yzw=(asuint((asfloat(r5.xxyz))*(asfloat(r8.yyzw)))).yzw;
// mul r9.xyz, r5.xyzx, r9.xyzx
r9.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(r9.xyzx)))).xyz;
// mul r11.xyz, r5.xyzx, r11.xyzx
r11.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(r11.xyzx)))).xyz;
// movc r5.xyz, r6.wwww, r11.xyzx, r5.xyzx
r5.xyz=(uint4((r6.wwww).x!=0u?(r11.xyzx).x:(r5.xyzx).x,(r6.wwww).y!=0u?(r11.xyzx).y:(r5.xyzx).y,(r6.wwww).z!=0u?(r11.xyzx).z:(r5.xyzx).z,(r6.wwww).w!=0u?(r11.xyzx).w:(r5.xyzx).w)).xyz;
// movc r5.xyz, r6.zzzz, r9.xyzx, r5.xyzx
r5.xyz=(uint4((r6.zzzz).x!=0u?(r9.xyzx).x:(r5.xyzx).x,(r6.zzzz).y!=0u?(r9.xyzx).y:(r5.xyzx).y,(r6.zzzz).z!=0u?(r9.xyzx).z:(r5.xyzx).z,(r6.zzzz).w!=0u?(r9.xyzx).w:(r5.xyzx).w)).xyz;
// movc r5.xyz, r6.yyyy, r8.yzwy, r5.xyzx
r5.xyz=(uint4((r6.yyyy).x!=0u?(r8.yzwy).x:(r5.xyzx).x,(r6.yyyy).y!=0u?(r8.yzwy).y:(r5.xyzx).y,(r6.yyyy).z!=0u?(r8.yzwy).z:(r5.xyzx).z,(r6.yyyy).w!=0u?(r8.yzwy).w:(r5.xyzx).w)).xyz;
// movc r5.xyz, r6.xxxx, r7.xyzx, r5.xyzx
r5.xyz=(uint4((r6.xxxx).x!=0u?(r7.xyzx).x:(r5.xyzx).x,(r6.xxxx).y!=0u?(r7.xyzx).y:(r5.xyzx).y,(r6.xxxx).z!=0u?(r7.xyzx).z:(r5.xyzx).z,(r6.xxxx).w!=0u?(r7.xyzx).w:(r5.xyzx).w)).xyz;
// movc r2.yzw, r2.yyyy, r12.xxyz, r5.xxyz
r2.yzw=(uint4((r2.yyyy).x!=0u?(r12.xxyz).x:(r5.xxyz).x,(r2.yyyy).y!=0u?(r12.xxyz).y:(r5.xxyz).y,(r2.yyyy).z!=0u?(r12.xxyz).z:(r5.xxyz).z,(r2.yyyy).w!=0u?(r12.xxyz).w:(r5.xxyz).w)).yzw;
// lt r4.x, r8.x, l(0x3f800000)
r4.x=(uint4((asfloat(r8.xxxx))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// mul r5.xyz, r8.xxxx, r1.xzwx
r5.xyz=(asuint((asfloat(r8.xxxx))*(asfloat(r1.xzwx)))).xyz;
// movc r1.xzw, r4.xxxx, r5.xxyz, r1.xxzw
r1.xzw=(uint4((r4.xxxx).x!=0u?(r5.xxyz).x:(r1.xxzw).x,(r4.xxxx).y!=0u?(r5.xxyz).y:(r1.xxzw).y,(r4.xxxx).z!=0u?(r5.xxyz).z:(r1.xxzw).z,(r4.xxxx).w!=0u?(r5.xxyz).w:(r1.xxzw).w)).xzw;
// add r3.xyz, r1.xzwx, r3.xyzx
r3.xyz=(asuint((asfloat(r1.xzwx))+(asfloat(r3.xyzx)))).xyz;
// add r2.yzw, r2.yyzw, -r3.xxyz
r2.yzw=(asuint((asfloat(r2.yyzw))+(-(asfloat(r3.xxyz))))).yzw;
// mad r2.yzw, r4.wwww, r2.yyzw, r3.xxyz
r2.yzw=(asuint(mad(asfloat(r4.wwww),asfloat(r2.yyzw),asfloat(r3.xxyz)))).yzw;
// lt r4.x, l(0x3f000000), cb0[29].x
r4.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(_KeepWeaponEffectsOverEmission,_KeepWeaponEffectsOverEmission,_KeepWeaponEffectsOverEmission,_KeepWeaponEffectsOverEmission)))*0xffffffffu).x;
// mad r5.xyz, r0.yzwy, r4.wwww, r2.yzwy
r5.xyz=(asuint(mad(asfloat(r0.yzwy),asfloat(r4.wwww),asfloat(r2.yzwy)))).xyz;
// movc r2.yzw, r4.xxxx, r5.xxyz, r2.yyzw
r2.yzw=(uint4((r4.xxxx).x!=0u?(r5.xxyz).x:(r2.yyzw).x,(r4.xxxx).y!=0u?(r5.xxyz).y:(r2.yyzw).y,(r4.xxxx).z!=0u?(r5.xxyz).z:(r2.yyzw).z,(r4.xxxx).w!=0u?(r5.xxyz).w:(r2.yyzw).w)).yzw;
// movc r2.yzw, r4.yyyy, r2.yyzw, r3.xxyz
r2.yzw=(uint4((r4.yyyy).x!=0u?(r2.yyzw).x:(r3.xxyz).x,(r4.yyyy).y!=0u?(r2.yyzw).y:(r3.xxyz).y,(r4.yyyy).z!=0u?(r2.yyzw).z:(r3.xxyz).z,(r4.yyyy).w!=0u?(r2.yyzw).w:(r3.xxyz).w)).yzw;
// mul r0.x, r0.x, cb0[232].x
r0.x=(asuint((asfloat(r0.xxxx))*(float4(_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower)))).x;
// exp r0.x, r0.x
r0.x=(asuint(exp2(asfloat(r0.xxxx)))).x;
// max r3.xyz, cb0[230].xyzx, cb0[231].xyzx
r3.xyz=(asuint(max(float4(_ElementRimColor.x,_ElementRimColor.y,_ElementRimColor.z,_ElementRimColor.x),float4(_HitColor.x,_HitColor.y,_HitColor.z,_HitColor.x)))).xyz;
// mul r0.xzw, r0.xxxx, r3.xxyz
r0.xzw=(asuint((asfloat(r0.xxxx))*(asfloat(r3.xxyz)))).xzw;
// mad r5.xyz, r0.xzwx, cb0[232].yyyy, r2.yzwy
r5.xyz=(asuint(mad(asfloat(r0.xzwx),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r2.yzwy)))).xyz;
// add r2.y, -r4.w, l(0x3f800000)
r2.y=(asuint((-(asfloat(r4.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r2.y, cb0[232].z, r2.y, r4.w
r2.y=(asuint(mad(float4(_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp),asfloat(r2.yyyy),asfloat(r4.wwww)))).y;
// mad r0.xzw, r0.xxzw, cb0[232].yyyy, r10.xxyz
r0.xzw=(asuint(mad(asfloat(r0.xxzw),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r10.xxyz)))).xzw;
// lt r2.y, l(0x3c23d70a), r2.y
r2.y=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r2.yyyy)))*0xffffffffu).y;
// add r2.x, r2.x, l(0xba83126f)
r2.x=(asuint((asfloat(r2.xxxx))+(asfloat(uint4(0xba83126fu,0xba83126fu,0xba83126fu,0xba83126fu))))).x;
// lt r2.x, r2.x, l(0x00000000)
r2.x=(uint4((asfloat(r2.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// discard_nz r2.x
if((r2.xxxx).x!=0u) discard;
// max r2.x, r5.z, r5.y
r2.x=(asuint(max(asfloat(r5.zzzz),asfloat(r5.yyyy)))).x;
// max r4.w, r2.x, r5.x
r4.w=(asuint(max(asfloat(r2.xxxx),asfloat(r5.xxxx)))).w;
// lt r2.x, l(0x3f800000), r4.w
r2.x=(uint4((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))<(asfloat(r4.wwww)))*0xffffffffu).x;
// div r4.xyz, r5.xyzx, r4.wwww
r4.xyz=(asuint((asfloat(r5.xyzx))/(asfloat(r4.wwww)))).xyz;
// mov r5.w, l(0x3f800000)
r5.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r4.xyzw, r2.xxxx, r4.xyzw, r5.xyzw
r4.xyzw=(uint4((r2.xxxx).x!=0u?(r4.xyzw).x:(r5.xyzw).x,(r2.xxxx).y!=0u?(r4.xyzw).y:(r5.xyzw).y,(r2.xxxx).z!=0u?(r4.xyzw).z:(r5.xyzw).z,(r2.xxxx).w!=0u?(r4.xyzw).w:(r5.xyzw).w)).xyzw;
// mad r0.xzw, cb0[158].zzzz, r1.xxzw, r0.xxzw
r0.xzw=(asuint(mad(float4(_SpecualrInShaow,_SpecualrInShaow,_SpecualrInShaow,_SpecualrInShaow),asfloat(r1.xxzw),asfloat(r0.xxzw)))).xzw;
// ne r1.x, cb0[222].y, l(0x3f800000)
r1.x=(uint4((float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// mov_sat r1.x, cb0[222].y
r1.x=(asuint(saturate(asfloat(asuint(float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha)))))).x;
// mov r5.xyz, v8.xyzx
r5.xyz=(asuint(v8.xyzx)).xyz;
// mov r5.w, l(0x3f800000)
r5.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov r1.zw, l(0x00000000,0x00000000,0x3f800000,0x00000000)
r1.zw=(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).zw;
// loop
while(true) {
// uge r2.x, r1.w, cb0[222].x
r2.x=(uint4((r1.wwww)>=(asuint(float4(asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount)))))*0xffffffffu).x;
// breakc_nz r2.x
if((r2.xxxx).x!=0u) break;
// dp4_sat r2.x, cb0[r1.w + 214].xyzw, r5.xyzw
r2.x=(asuint(saturate(dot((mhy_CharacterMainLocalLightClipPlanes[asint(r1.w)+0].xyzw).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx))).x;
// mad r2.z, r2.x, l(0xc0000000), l(0x40400000)
r2.z=(asuint(mad(asfloat(r2.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r2.x, r2.x, r2.x
r2.x=(asuint((asfloat(r2.xxxx))*(asfloat(r2.xxxx)))).x;
// mul r2.w, r2.x, r2.z
r2.w=(asuint((asfloat(r2.xxxx))*(asfloat(r2.zzzz)))).w;
// mad r2.x, -r2.z, r2.x, l(0x3f800000)
r2.x=(asuint(mad(-(asfloat(r2.zzzz)),asfloat(r2.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r2.x, r1.x, r2.x, r2.w
r2.x=(asuint(mad(asfloat(r1.xxxx),asfloat(r2.xxxx),asfloat(r2.wwww)))).x;
// mul r1.z, r1.z, r2.x
r1.z=(asuint((asfloat(r1.zzzz))*(asfloat(r2.xxxx)))).z;
// iadd r1.w, r1.w, l(0x00000001)
r1.w=(asuint(asint(r1.wwww)+asint(uint4(0x00000001u,0x00000001u,0x00000001u,0x00000001u)))).w;
// endloop
}
// else
} else {
// mov r1.z, l(0x3f800000)
r1.z=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z;
// endif
}
// movc r1.x, r2.y, l(0x3f800000), r1.z
r1.x=(uint4((r2.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r1.zzzz).x,(r2.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r1.zzzz).y,(r2.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r1.zzzz).z,(r2.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r1.zzzz).w)).x;
// add r2.xyz, -r0.xzwx, r4.xyzx
r2.xyz=(asuint((-(asfloat(r0.xzwx)))+(asfloat(r4.xyzx)))).xyz;
// mad r1.xzw, r1.xxxx, r2.xxyz, r0.xxzw
r1.xzw=(asuint(mad(asfloat(r1.xxxx),asfloat(r2.xxyz),asfloat(r0.xxzw)))).xzw;
// add r2.xyz, r0.xzwx, -r1.xzwx
r2.xyz=(asuint((asfloat(r0.xzwx))+(-(asfloat(r1.xzwx))))).xyz;
// mad r2.xyz, cb0[213].xxxx, r2.xyzx, r1.xzwx
r2.xyz=(asuint(mad(float4(mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight),asfloat(r2.xyzx),asfloat(r1.xzwx)))).xyz;
// movc r0.xzw, r1.yyyy, r2.xxyz, r0.xxzw
r0.xzw=(uint4((r1.yyyy).x!=0u?(r2.xxyz).x:(r0.xxzw).x,(r1.yyyy).y!=0u?(r2.xxyz).y:(r0.xxzw).y,(r1.yyyy).z!=0u?(r2.xxyz).z:(r0.xxzw).z,(r1.yyyy).w!=0u?(r2.xxyz).w:(r0.xxzw).w)).xzw;
// mul_sat r1.y, r4.w, l(0x3d4ccccd)
r1.y=(asuint(saturate((asfloat(r4.wwww))*(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu)))))).y;
// sqrt o1.w, r1.y
o1.w=(asuint(sqrt(asfloat(r1.yyyy)))).w;
// add_sat r0.y, r0.y, r3.w
r0.y=(asuint(saturate((asfloat(r0.yyyy))+(asfloat(r3.wwww))))).y;
// dp3 r1.y, r1.xzwx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r1.y=(asuint(dot((asfloat(r1.xzwx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).y;
// add r2.xyz, -r1.xzwx, r1.yyyy
r2.xyz=(asuint((-(asfloat(r1.xzwx)))+(asfloat(r1.yyyy)))).xyz;
// mad o1.xyz, cb0[248].zzzz, r2.xyzx, r1.xzwx
o1.xyz=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r2.xyzx),asfloat(r1.xzwx)))).xyz;
// dp3 r1.x, r0.xzwx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r1.x=(asuint(dot((asfloat(r0.xzwx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).x;
// add r1.xyz, -r0.xzwx, r1.xxxx
r1.xyz=(asuint((-(asfloat(r0.xzwx)))+(asfloat(r1.xxxx)))).xyz;
// mad r0.xzw, cb0[248].zzzz, r1.xxyz, r0.xxzw
r0.xzw=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r1.xxyz),asfloat(r0.xxzw)))).xzw;
// ftou r1.x, cb0[196].x
r1.x=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).x;
// mad o0.xyz, v7.xyzx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(v7.xyzx,asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// and r1.x, r1.x, l(0x0000000f)
r1.x=((r1.xxxx)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// utof r1.x, r1.x
r1.x=(asuint(float4(r1.xxxx))).x;
// mul o5.x, r1.x, l(0x3b808081)
o5.x=(asuint((asfloat(r1.xxxx))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[141].x
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).x;
// mul r1.y, cb0[141].y, l(0x3b808081)
r1.y=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).y;
// movc o2.z, r1.x, r1.y, r0.w
o2.z=(uint4((r1.xxxx).x!=0u?(r1.yyyy).x:(r0.wwww).x,(r1.xxxx).y!=0u?(r1.yyyy).y:(r0.wwww).y,(r1.xxxx).z!=0u?(r1.yyyy).z:(r0.wwww).z,(r1.xxxx).w!=0u?(r1.yyyy).w:(r0.wwww).w)).z;
// and o0.w, r6.x, l(0x3eaa7efa)
o0.w=((r6.xxxx)&(uint4(0x3eaa7efau,0x3eaa7efau,0x3eaa7efau,0x3eaa7efau))).w;
// mov o2.xy, r0.xzxx
o2.xy=(r0.xzxx).xy;
// mov o2.w, r0.y
o2.w=(r0.yyyy).w;
// mov o3.x, l(0x3c808081)
o3.x=(uint4(0x3c808081u,0x3c808081u,0x3c808081u,0x3c808081u)).x;
// mov o4.x, r0.y
o4.x=(r0.yyyy).x;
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
#pragma shader_feature_local ENABLE_CHARACTER_WEAPON_EFFECTS_ON
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}

Pass {
Name "SOURCE_DEPTH"
Tags {"LightMode"="ShadowCaster"}
CGPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment depthFrag
#pragma shader_feature_local ENABLE_CHARACTER_WEAPON_EFFECTS_ON
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}
}
}
