// SOURCE_CAMERA_PIXEL_DITHER_V1
// SOURCE_HOST_LIGHTING_BRIDGE_V1
// Source BODY + original Deferred0321. Candidate environment limits: CharacterShaders/port-manifest.json.
Shader "HD/NativeRikaIris" {
Properties {
    [HideInInspector] _HostCameraFade ("Host camera fade", Range(0,1)) = 1
    [HideInInspector] _HostCameraDither ("Host pixel discard", Float) = 1
        _DummyMainSettings ("_DummyMainSettings", Float) = 0
        _ElementViewEleID ("_ElementViewEleID", Float) = 0
        _UseMaskInShadowExport ("_UseMaskInShadowExport", Float) = 0
        _UsePVMask1 ("_UsePVMask1", Float) = 0
        [NoScaleOffset] _PVMask1 ("_PVMask1", 2D) = "black" {}
        _UsePVMask2 ("_UsePVMask2", Float) = 0
        [NoScaleOffset] _PVMask2 ("_PVMask2", 2D) = "black" {}
        _FlareType ("_FlareType", Float) = 0
        _UseNPCMultiEye ("_UseNPCMultiEye", Float) = 0
        _NPCMultiEyeSize ("_NPCMultiEyeSize", Float) = 0
        _CharacterMainTex ("_CharacterMainTex", Float) = 0
        _MainTex ("_MainTex", 2D) = "white" {}
        _MainTexAlphaUse ("_MainTexAlphaUse", Float) = 0
        _MainTexAlphaCutoff ("_MainTexAlphaCutoff", Range(0,1)) = 0.5
        _FaceBlushStrength ("_FaceBlushStrength", Range(0,1)) = 0
        _FaceBlushColor ("_FaceBlushColor", Color) = (1,0.800000012,0.699999988,1)
        _Color ("_Color", Color) = (1,1,1,1)
        _DesaturateScale ("_DesaturateScale", Range(0,1)) = 0
        _ContrastScale ("_ContrastScale", Range(-1,1)) = 0
        _CharacterEyeTransBangShadow ("_CharacterEyeTransBangShadow", Float) = 0
        _UseEyeMask ("_UseEyeMask", Float) = 0
        [NoScaleOffset] _EyeMask ("_EyeMask", 2D) = "white" {}
        _HairTransparentValue ("_HairTransparentValue", Range(0,1)) = 0.5
        _UseHairAlphaLimitation ("_UseHairAlphaLimitation", Float) = 0
        _HairTransRemapHori ("_HairTransRemapHori", Vector) = (0.800000012,1,1,0)
        _HairTransRemapVert ("_HairTransRemapVert", Vector) = (0.400000006,0.800000012,1,0)
        _HairShadowLightShift ("_HairShadowLightShift", Range(0,3)) = 0.699999988
        _HairShadowVerticalRemap ("_HairShadowVerticalRemap", Vector) = (0,1,1,0)
        _HairShadowStencilShift ("_HairShadowStencilShift", Vector) = (0,0,0,0)
        _UseHairAlphaMask ("_UseHairAlphaMask", Float) = 0
        _HairShadowExtrusion ("_HairShadowExtrusion", Range(0,2)) = 1
        _HairShadowViewDirOffset ("_HairShadowViewDirOffset", Range(0,0.100000001)) = 0
        _HairSrcBlendMode ("_HairSrcBlendMode", Float) = 5
        _HairDstBlendMode ("_HairDstBlendMode", Float) = 10
        _HairBlendOP ("_HairBlendOP", Float) = 0
        _WriteSpecialMatID ("_WriteSpecialMatID", Float) = 0
        _WriteTransEyeMatID ("_WriteTransEyeMatID", Float) = 0
        _WriteFaceMatID ("_WriteFaceMatID", Float) = 0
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
        _UseShadowRamp ("_UseShadowRamp", Float) = 0
        _PackedShadowRampTex ("_PackedShadowRampTex", 2D) = "grey" {}
        _ShadowRampWidth ("_ShadowRampWidth", Range(0.00999999978,10)) = 1
        _UseVertexRampWidth ("_UseVertexRampWidth", Float) = 0
        _useShadowSoft ("_useShadowSoft", Range(0,1)) = 0
        _shadowSoftRange ("_shadowSoftRange", Range(0,2)) = 1
        _UseSpecular ("_UseSpecular", Float) = 0
        _Shininess ("_Shininess", Range(0.100000001,100)) = 10
        _SpecMulti ("_SpecMulti", Range(0,1)) = 0.100000001
        _SpecualrInShaow ("_SpecualrInShaow", Range(0,1)) = 0
        [HDR] _SpecularColor ("_SpecularColor", Color) = (1,1,1,1)
        _SpecOpacity ("_SpecOpacity", Range(0,1)) = 0
        _UseCharacterPlaneClips ("_UseCharacterPlaneClips", Float) = 0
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
        _MTSpecularAO ("_MTSpecularAO", Float) = 0
        _CharacterEmission ("_CharacterEmission", Float) = 0
        _EmissionScaler ("_EmissionScaler", Range(0,100)) = 1
        [HideInInspector] _EmissionScaler_State ("_EmissionScaler_State", Vector) = (0,0,0,0)
        [HideInInspector] _EmissionScaler_Value1 ("_EmissionScaler_Value1", Vector) = (0,0,0,0)
        [HideInInspector] _EmissionScaler_Value2 ("_EmissionScaler_Value2", Vector) = (0,0,0,0)
        [HideInInspector] _EmissionScaler_LerpParam ("_EmissionScaler_LerpParam", Vector) = (0,0,0,0)
        _EmissionColor_MHY ("_EmissionColor_MHY", Color) = (1,1,1,1)
        [HDR] _EmissionColor_MHY1 ("_EmissionColor_MHY1", Color) = (1,1,1,1)
        _EmissionScaler1 ("_EmissionScaler1", Range(0,100)) = 1
        _EnableEmissionBloom ("_EnableEmissionBloom", Float) = 0
        [HDR] _EmissionBloomColor ("_EmissionBloomColor", Color) = (1,1,1,1)
        _EmissionBloomScale ("_EmissionBloomScale", Range(0,5)) = 1.29999995
        _DummyTextureLine ("_DummyTextureLine", Float) = 0
        _TextureLineThickness ("_TextureLineThickness", Range(0,1)) = 0.600000024
        _TextureLineSmoothness ("_TextureLineSmoothness", Range(0,0.5)) = 0.100000001
        _TextureLineDistanceControl ("_TextureLineDistanceControl", Vector) = (0.100000001,0.600000024,1,1)
        [HDR] _TextureLineMultiplier ("_TextureLineMultiplier", Color) = (1,1,1,1)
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
        _UseFaceMapNew ("_UseFaceMapNew", Float) = 0
        [NoScaleOffset] _FaceMapTex ("_FaceMapTex", 2D) = "gray" {}
        _FaceMapRotateOffset ("_FaceMapRotateOffset", Range(-1,1)) = 0
        _FaceMapSoftness ("_FaceMapSoftness", Range(0.000000999999997,1)) = 0.000000999999997
        _UseFaceSDF ("_UseFaceSDF", Float) = 0
        [NoScaleOffset] _FaceSdfMap ("_FaceSdfMap", 2D) = "white" {}
        _NewFaceShadowOffset ("_NewFaceShadowOffset", Range(-1,1)) = 0
        _FaceSdfShadowSharpness ("_FaceSdfShadowSharpness", Range(0.100000001,100)) = 100
        _NewShadowRampMin ("_NewShadowRampMin", Range(0,1)) = 0
        _NewShadowRampMax ("_NewShadowRampMax", Range(0,1)) = 1
        _SdfThresholdClamp ("_SdfThresholdClamp", Vector) = (0.0299999993,0.970000029,0,0)
        [HideInInspector] _FaceFlipFactor ("_FaceFlipFactor", Float) = 0
        _EnableSdfSpecA ("_EnableSdfSpecA", Float) = 0
        _SdfSpecA_Strength ("_SdfSpecA_Strength", Range(0,10)) = 1
        _SdfSpecA_Sharpness ("_SdfSpecA_Sharpness", Range(0.100000001,50)) = 10
        _SdfSpecA_BacklightIntensity ("_SdfSpecA_BacklightIntensity", Range(0,1)) = 0
        _SdfSpecA_RegionParams ("_SdfSpecA_RegionParams", Vector) = (1,1,1,1)
        _SdfSpecA_UvBaseOffset ("_SdfSpecA_UvBaseOffset", Vector) = (0,0.5,0,0)
        _SdfSpecA_UvOffsetRegions ("_SdfSpecA_UvOffsetRegions", Vector) = (0,0,0,0)
        _SdfSpecA_UvSplitY ("_SdfSpecA_UvSplitY", Range(0,1)) = 0.5
        _SdfSpecA_Vertical ("_SdfSpecA_Vertical", Float) = 0
        _SdfSpecA_FlipUv ("_SdfSpecA_FlipUv", Float) = 1
        _SdfSpecA_InvertStrength ("_SdfSpecA_InvertStrength", Float) = 0
        _UseHairMap ("_UseHairMap", Float) = 0
        _AOShadowWarpScale ("_AOShadowWarpScale", Range(0,1)) = 1
        _HairMapAntiAlias ("_HairMapAntiAlias", Float) = 0
        _SelectMatID ("_SelectMatID", Float) = 0
        _DrawBackFace ("_DrawBackFace", Float) = 0
        _UseBackFaceUV2 ("_UseBackFaceUV2", Float) = 1
        _BackFaceAlphaClipWithUV1 ("_BackFaceAlphaClipWithUV1", Float) = 0
        _BackFaceLighting ("_BackFaceLighting", Float) = 0
        _MainTexColoring ("_MainTexColoring", Float) = 0
        _PreDesaturateScale ("_PreDesaturateScale", Range(0,1)) = 0
        _MainTexTintBlendMode ("_MainTexTintBlendMode", Float) = 0
        [HDR] _MainTexTintColor ("_MainTexTintColor", Color) = (1,1,1,1)
        _DummyHitColor ("_DummyHitColor", Float) = 0
        _HitColor ("_HitColor", Color) = (0,0,0,0)
        _ElementRimColor ("_ElementRimColor", Color) = (0,0,0,0)
        _HitColorScaler ("_HitColorScaler", Float) = 6
        _HitColorFresnelPower ("_HitColorFresnelPower", Float) = 1.5
        _EmissionStrengthLerp ("_EmissionStrengthLerp", Range(0,1)) = 0
        _DummyUseDither ("_DummyUseDither", Float) = 0
        _UsingDitherAlpha ("_UsingDitherAlpha", Float) = 0
        _DitherAlpha ("_DitherAlpha", Range(0,1)) = 1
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
        _UseFakePoint ("_UseFakePoint", Float) = 0
        _EnableFakePoint ("_EnableFakePoint", Float) = 0
        _FakePointNoiseTex ("_FakePointNoiseTex", 2D) = "white" {}
        _FakePointColor ("_FakePointColor", Color) = (1,1,1,1)
        _FakePointRange ("_FakePointRange", Float) = 1
        _FakePointIntensity ("_FakePointIntensity", Float) = 1
        _FakePointPosition ("_FakePointPosition", Vector) = (0,0,0,0)
        _FakePointReflection ("_FakePointReflection", Float) = 1
        _FakePointFrequency ("_FakePointFrequency", Float) = 0
        _FakePointFrequencyMin ("_FakePointFrequencyMin", Float) = 0
        _FakePointSkinIntensity ("_FakePointSkinIntensity", Float) = 1
        _FakePointSkinSaturate ("_FakePointSkinSaturate", Float) = 0
        _EnablePerformance ("_EnablePerformance", Float) = 0
        _PackageLightMapToggle ("_PackageLightMapToggle", Float) = 0
        _LightMapLayerEnum ("_LightMapLayerEnum", Float) = 0
        [NoScaleOffset] _PackageLightMap ("_PackageLightMap", 2D) = "white" {}
        [NoScaleOffset] _LightMapBlueNoise ("_LightMapBlueNoise", 2D) = "white" {}
        _LightMapBlurSize ("_LightMapBlurSize", Range(0,10)) = 1
        _PackageNormalMapToggle ("_PackageNormalMapToggle", Float) = 0
        _NormalMapLayerEnum ("_NormalMapLayerEnum", Float) = 0
        [NoScaleOffset] _NormalPackageMap ("_NormalPackageMap", 2D) = "white" {}
        _isNativeMainNormal ("_isNativeMainNormal", Float) = 0
        _NormalMapOffset ("_NormalMapOffset", Float) = 0
        _NormalMapScale ("_NormalMapScale", Float) = 0
        [NoScaleOffset] _TextureLinePackageMap ("_TextureLinePackageMap", 2D) = "black" {}
        _DummyFixedForNormal ("_DummyFixedForNormal", Float) = 0
        _MainSettingsGroup ("_MainSettingsGroup", Float) = 0
        _NyxStateOutlineColorRamp ("_NyxStateOutlineColorRamp", 2D) = "gray" {}
        _NyxStateOutlineColorScale ("_NyxStateOutlineColorScale", Float) = 1
        _NyxStateOutlineColorOnBodyMultiplier ("_NyxStateOutlineColorOnBodyMultiplier", Color) = (1,1,1,1)
        [NoScaleOffset] _NyxStateOutlineNoise ("_NyxStateOutlineNoise", 2D) = "gray" {}
        _NyxStateOutlineColorNoiseScale ("_NyxStateOutlineColorNoiseScale", Vector) = (2,2,0,0)
        _NyxStateOutlineColorNoiseAnim ("_NyxStateOutlineColorNoiseAnim", Vector) = (0.0500000007,0.0500000007,0,0)
        _NyxStateOutlineColorNoiseTurbulence ("_NyxStateOutlineColorNoiseTurbulence", Range(0,1)) = 0.25
        [NoScaleOffset] _TempNyxStatePaintMaskTex ("_TempNyxStatePaintMaskTex", 2D) = "black" {}
        _TempNyxStatePaintMaskChannel ("_TempNyxStatePaintMaskChannel", Float) = 0
        _NyxStateOutlineColorOnBodyOpacity ("_NyxStateOutlineColorOnBodyOpacity", Range(0,1)) = 1
        _OutlineGroup ("_OutlineGroup", Float) = 0
        _NyxStateOutlineWidthScale ("_NyxStateOutlineWidthScale", Float) = 5
        _NyxStateOutlineWidthVarietyWithResolution ("_NyxStateOutlineWidthVarietyWithResolution", Vector) = (1080,0,0,0)
        _NyxStateEnableOutlineWidthScaleHeightLerp ("_NyxStateEnableOutlineWidthScaleHeightLerp", Float) = 0
        _NyxStateOutlineWidthScaleRange ("_NyxStateOutlineWidthScaleRange", Vector) = (1,1,0,0)
        _NyxStateOutlineWidthScaleLerpHeightRange ("_NyxStateOutlineWidthScaleLerpHeightRange", Vector) = (0,1,1,0)
        _NyxStateOutlineVertAnimNoiseScale ("_NyxStateOutlineVertAnimNoiseScale", Vector) = (2,2,0,0)
        _NyxStateOutlineVertAnimNoiseAnim ("_NyxStateOutlineVertAnimNoiseAnim", Vector) = (0.0500000007,0.0500000007,0,0)
        _NyxStateOutlineVertAnimScale ("_NyxStateOutlineVertAnimScale", Float) = 30
        _NyxStateEnableOutlineVertAnimScaleHeightLerp ("_NyxStateEnableOutlineVertAnimScaleHeightLerp", Float) = 0
        _NyxStateOutlineVertAnimScaleRange ("_NyxStateOutlineVertAnimScaleRange", Vector) = (1,1,0,0)
        _NyxStateOutlineVertAnimScaleLerpHeightRange ("_NyxStateOutlineVertAnimScaleLerpHeightRange", Vector) = (0,1,1,0)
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
        _OutlineVertexColorPassthrough ("_OutlineVertexColorPassthrough", Float) = 0
        _Zwrite ("_Zwrite", Float) = 1
        _Ztest ("_Ztest", Float) = 4
        _SrcBlendMode ("_SrcBlendMode", Float) = 1
        _DstBlendMode ("_DstBlendMode", Float) = 0
        _BlendOP ("_BlendOP", Float) = 0
        _TransparentAlpha ("_TransparentAlpha", Range(0,1)) = 1
        [HideInInspector] _Scale ("_Scale", Float) = 0.00999999978
        [HideInInspector] _TextureBiasWhenDithering ("_TextureBiasWhenDithering", Float) = -1
        [HideInInspector] _CharacterAmbientSensorShadowOn ("_CharacterAmbientSensorShadowOn", Float) = 0
        [HideInInspector] _CharacterAmbientSensorForceShadowOn ("_CharacterAmbientSensorForceShadowOn", Float) = 0
        [HideInInspector] _CharacterAmbientSensorColorOn ("_CharacterAmbientSensorColorOn", Float) = 0
        [HideInInspector] _EnableCustomParams ("_EnableCustomParams", Float) = 0
        [HideInInspector] _EnableDistanceLerp ("_EnableDistanceLerp", Float) = 0
        [HideInInspector] _SingleColorOutputColor ("_SingleColorOutputColor", Color) = (1,1,1,1)
        [HideInInspector] _PlaneNormalVecU ("_PlaneNormalVecU", Vector) = (0,0,0,0)
        [HideInInspector] _PlaneNormalVecV ("_PlaneNormalVecV", Vector) = (0,0,0,0)
        [HideInInspector] _VSSKinningPoseTex ("_VSSKinningPoseTex", 2D) = "black" {}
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
#include "Assets/Shaders/SourceCameraDither.cginc"
#include "Lighting.cginc"
#include "Assets/Shaders/SourceHostLighting.cginc"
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
float _ContrastScale;
float4x4 _DITHERMATRIX;
float _DesaturateScale;
float _DitherAlpha;
float _DrawAlphaClipEye;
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
float4 _EmissionBloomColor;
float _EmissionBloomScale;
float3 _EmissionColor_MHY;
float3 _EmissionColor_MHY1;
float3 _EmissionColor_MHY2;
float3 _EmissionColor_MHY3;
float3 _EmissionColor_MHY4;
float3 _EmissionColor_MHY5;
float _EmissionScaler;
float _EmissionScaler1;
float _EmissionScaler2;
float _EmissionScaler3;
float _EmissionScaler4;
float _EmissionScaler5;
float _EmissionStrengthLerp;
float _EnableEmissionBloom;
float _EnableEyeMaskDraw;
float3 _FaceBlushColor;
float _FaceBlushStrength;
float _FlareType;
float4 _HitColor;
float _HitColorFresnelPower;
float _HitColorScaler;
float _IsRenderingHalfResShell;
float _IsRenderingTransparentHairStencil;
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
float _MTSpecularAO;
float _MTSpecularAttenInShadow;
float3 _MTSpecularColor;
float _MTSpecularOffset;
float _MTSpecularScale;
float _MTSpecularShadowScale;
float _MTUseSpecularRamp;
float _MainTexAlphaCutoff;
float _MainTexAlphaUse;
float4 _MainTex_ST;
float _NPCMultiEyeSize;
float _ShadowRampWidth;
float _Shininess;
float _Shininess2;
float _Shininess3;
float _Shininess4;
float _Shininess5;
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
float _UseEyeMask;
float _UseLightMapColorAO;
float _UseMaterial2;
float _UseMaterial3;
float _UseMaterial4;
float _UseMaterial5;
float _UseNPCMultiEye;
float _UseShadowTransition;
float _UseVertexColorAO;
float _UseVertexRampWidth;
float _UsingDitherAlpha;
float _WriteTransEyeMatID;
float4 _mhyJittered;
float _shadowSoftRange;
float _shadowSoftRange2;
float _shadowSoftRange3;
float _shadowSoftRange4;
float _shadowSoftRange5;
float _useShadowSoft;
float _useShadowSoft2;
float _useShadowSoft3;
float _useShadowSoft4;
float _useShadowSoft5;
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
Texture2D<float4> _LightMapTex;
Texture2D<float4> _MainTex;
Texture2D<float4> _MTMap;
Texture2D<float4> _MTSpecularRamp;
Texture2D<float4> _PackedShadowRampTex;
Texture2D<float4> _EyeMask;
Texture2D<float4> _CameraDepthTexture;
Texture3D<float4> _LightListMaskLookupTexture;
Texture2D<float4> _PrevExposureTex;
SamplerState sampler_CameraDepthTexture;
SamplerState sampler_CharacterAmbientSensorTex;
SamplerState sampler_LightMapTex;
SamplerState sampler_MTMap;
SamplerState sampler_MTSpecularRamp;
SamplerState sampler_MainTex;

float4 HDNativeGreenIris(float4 c)
{
    float hi=max(c.r,max(c.g,c.b)),lo=min(c.r,min(c.g,c.b));
    float amount=smoothstep(.025,.10,hi-lo);
    c.rgb=lerp(c.rgb,float3(.18,.82,.52)*saturate(.08+.92*hi),amount);
    return c;
}

SamplerState sampler_PackedShadowRampTex;
SamplerState sampler_Source_linear_repeat;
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
struct Output {float4 hostShadowScreen:TEXCOORD16;float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD2;float4 o5:TEXCOORD3;float4 o6:TEXCOORD4;float4 o7:TEXCOORD5;float4 o8:TEXCOORD6;float4 o9:TEXCOORD12;float4 o10:TEXCOORD13;float4 o11:TEXCOORD14;float4 o12:TEXCOORD15;};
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
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0,o6=0,o7=0,o8=0,o9=0,o10=0,o11=0,o12=0;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[228].w
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// sample_l_indexable(texture2d)(float,float,float,float) r0.x, cb0[230].xyxx, t0.xyzw, s0, l(0x00000000)
r0.x=(asuint((_CharacterAmbientSensorTex.SampleLevel(sampler_CharacterAmbientSensorTex,(float4(_AmbientSensorUVs.x,_AmbientSensorUVs.y,_AmbientSensorUVs.x,_AmbientSensorUVs.x)).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xyzw)).x;
// lt r0.x, l(0x3f000000), r0.x
r0.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(asfloat(r0.xxxx)))*0xffffffffu).x;
// and r0.x, r0.x, l(0x3f800000)
r0.x=((r0.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// else
} else {
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[229].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn)))*0xffffffffu).y;
// and r0.x, r0.y, l(0x3f800000)
r0.x=((r0.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// endif
}
// lt r0.y, l(0x3f000000), cb0[276].w
r0.y=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w)))*0xffffffffu).y;
// movc r0.x, r0.y, l(0x3f800000), r0.x
r0.x=(uint4((r0.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.xxxx).w)).x;
// lt r0.yz, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[275].wwww
r0.yz=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).yz;
// lt r0.w, l(0x3f000000), cb0[218].w
r0.w=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow)))*0xffffffffu).w;
// or r0.y, r0.w, r0.y
r0.y=((r0.wwww)|(r0.yyyy)).y;
// movc o8.w, r0.y, l(0x00000000), r0.x
o8.w=(uint4((r0.yyyy).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r0.xxxx).w)).w;
// ilt r0.y, l(0x00000000), cb0[188].z
r0.y=(uint4(asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))<asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex)))))*0xffffffffu).y;
// lt r0.w, l(0x00000000), cb0[186].y
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable)))*0xffffffffu).w;
// and r0.y, r0.w, r0.y
r0.y=((r0.wwww)&(r0.yyyy)).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// iadd r0.y, cb0[188].z, l(0xffffffff)
r0.y=(asuint(asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex))))+asint(uint4(0xffffffffu,0xffffffffu,0xffffffffu,0xffffffffu)))).y;
// imax r0.y, r0.y, l(0x00000000)
r0.y=(asuint(max(asint(r0.yyyy),asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).y;
// imin r0.y, r0.y, l(0x00000007)
r0.y=(asuint(min(asint(r0.yyyy),asint(uint4(0x00000007u,0x00000007u,0x00000007u,0x00000007u))))).y;
// lt r0.w, l(0x00000000), cb0[187].y
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale)))*0xffffffffu).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// add r1.xyz, cb1[5].xyzx, -cb0[r0.y + 189].xyzx
r1.xyz=(asuint((float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xyzx)))).xyz;
// dp3 r0.w, r1.xyzx, r1.xyzx
r0.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// sqrt r1.x, r0.w
r1.x=(asuint(sqrt(asfloat(r0.wwww)))).x;
// add r1.z, -cb0[187].z, cb0[187].w
r1.z=(asuint((-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance)))+(float4(_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance)))).z;
// add r1.x, r1.x, -cb0[187].z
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
// add r1.y, -cb0[188].x, cb0[188].y
r1.y=(asuint((-(float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))+(float4(_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale)))).y;
// mad r1.x, r1.x, r1.y, cb0[188].x
r1.x=(asuint(mad(asfloat(r1.xxxx),asfloat(r1.yyyy),float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))).x;
// add r1.y, -r1.x, l(0x3f800000)
r1.y=(asuint((-(asfloat(r1.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r0.w, r0.w, r1.y, r1.x
r0.w=(asuint(mad(asfloat(r0.wwww),asfloat(r1.yyyy),asfloat(r1.xxxx)))).w;
// mul r1.xy, cb3[18].ywyy, cb0[r0.y + 189].yyyy
r1.xy=(asuint((float4(unity_MatrixVP[1][1],unity_MatrixVP[3][1],unity_MatrixVP[1][1],unity_MatrixVP[1][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].yyyy))).xy;
// mad r1.xy, cb3[17].ywyy, cb0[r0.y + 189].xxxx, r1.xyxx
r1.xy=(asuint(mad(float4(unity_MatrixVP[1][0],unity_MatrixVP[3][0],unity_MatrixVP[1][0],unity_MatrixVP[1][0]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xxxx,asfloat(r1.xyxx)))).xy;
// mad r1.xy, cb3[19].ywyy, cb0[r0.y + 189].zzzz, r1.xyxx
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
// mov r0.w, cb0[186].z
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
// mul r1.w, cb3[10].z, cb0[r0.y + 189].y
r1.w=(asuint((float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].yyyy))).w;
// mad r1.w, cb3[9].z, cb0[r0.y + 189].x, r1.w
r1.w=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].xxxx,asfloat(r1.wwww)))).w;
// mad r1.w, cb3[11].z, cb0[r0.y + 189].z, r1.w
r1.w=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),_ToonPerspectiveRootPosWSArray[asint(r0.y)+0].zzzz,asfloat(r1.wwww)))).w;
// add r1.w, r1.w, cb3[12].z
r1.w=(asuint((asfloat(r1.wwww))+(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3])))).w;
// add r2.z, -r1.w, r2.z
r2.z=(asuint((-(asfloat(r1.wwww)))+(asfloat(r2.zzzz)))).z;
// add r2.w, cb0[186].w, -cb0[187].x
r2.w=(asuint((float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius))+(-(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth))))).w;
// add r3.x, cb0[186].w, cb0[187].x
r3.x=(asuint((float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius))+(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth)))).x;
// add r3.yzw, r1.xxyz, -cb0[r0.y + 189].xxyz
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
// mad r5.z, -cb0[31].z, r1.w, r1.z
r5.z=(asuint(mad(-(float4(_MHYZBias,_MHYZBias,_MHYZBias,_MHYZBias)),asfloat(r1.wwww),asfloat(r1.zzzz)))).z;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[257].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).y;
// lt r0.w, cb0[257].y, l(0x3f733333)
r0.w=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).w;
// and r0.y, r0.w, r0.y
r0.y=((r0.wwww)&(r0.yyyy)).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// mul r0.y, cb0[287].w, cb1[6].x
r0.y=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).y;
// mul r6.x, r1.w, cb0[287].z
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
// mad o10.xy, v3.xyxx, cb0[207].xyxx, cb0[207].zwzz
o10.xy=(asuint(mad(v3.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mad o10.zw, v4.xxxy, cb0[207].xxxy, cb0[207].zzzw
o10.zw=(asuint(mad(v4.xxxy,float4(_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.y),float4(_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.w)))).zw;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[31].y
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal)))*0xffffffffu).y;
// add r5.xyw, -r2.xyxz, cb2[3].xyxz
r5.xyw=(asuint((-(asfloat(r2.xyxz)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// movc o9.xyz, r0.yyyy, r5.xywx, r3.xyzx
o9.xyz=(uint4((r0.yyyy).x!=0u?(r5.xywx).x:(r3.xyzx).x,(r0.yyyy).y!=0u?(r5.xywx).y:(r3.xyzx).y,(r0.yyyy).z!=0u?(r5.xywx).z:(r3.xyzx).z,(r0.yyyy).w!=0u?(r5.xywx).w:(r3.xyzx).w)).xyz;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r0.x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r0.xxxx)))*0xffffffffu).x;
// movc r0.xyw, r0.xxxx, cb0[276].xyxz, cb0[275].xyxz
r0.xyw=(uint4((r0.xxxx).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).x,(r0.xxxx).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).y,(r0.xxxx).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).z,(r0.xxxx).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.z))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.z))).w)).xyw;
// movc r0.xyz, r0.zzzz, r0.xywx, cb0[271].xyzx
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
// mov o11.xyzw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o11.xyzw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyzw;
// mov o12.xyzw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o12.xyzw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyzw;
// ret
Output output;
output.o0=asfloat(o0);
output.hostShadowScreen=ComputeScreenPos(output.o0);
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
output.o11=asfloat(o11);
output.o12=asfloat(o12);
return output;
}
SourceGBuffer SourceBodyWithSun(Output input,float sourceSunVisibility) {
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
float4 v11=input.o11;
float4 v12=input.o12;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,r8=0,r9=0,r10=0,r11=0,r12=0,r13=0,r14=0,r15=0,r16=0,r17=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// add r0.xy, cb0[257].yzyy, l(0xbf800000, 0xbf800000, 0x00000000, 0x00000000)
r0.xy=(asuint((float4(_DitherAlpha,_TextureBiasWhenDithering,_DitherAlpha,_DitherAlpha))+(asfloat(uint4(0xbf800000u,0xbf800000u,0x00000000u,0x00000000u))))).xy;
// mad r0.x, cb0[257].x, r0.x, l(0x3f800000)
r0.x=(asuint(mad(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha),asfloat(r0.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// lt r0.z, r0.x, l(0x3f733333)
r0.z=(uint4((asfloat(r0.xxxx))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).z;
// if_nz r0.z
if((r0.zzzz).x!=0u) {
// div r0.zw, v5.yyyx, v5.wwww
r0.zw=(asuint((v5.yyyx)/(v5.wwww))).zw;
// mul r0.zw, r0.zzzw, cb1[7].yyyx
r0.zw=(asuint((asfloat(r0.zzzw))*(float4(_ScreenParams.y,_ScreenParams.y,_ScreenParams.y,_ScreenParams.x)))).zw;
// mul r0.zw, r0.zzzw, l(0x00000000, 0x00000000, 0x3e800000, 0x3e800000)
r0.zw=(asuint((asfloat(r0.zzzw))*(asfloat(uint4(0x00000000u,0x00000000u,0x3e800000u,0x3e800000u))))).zw;
// ge r1.xy, r0.zwzz, -r0.zwzz
r1.xy=(uint4((asfloat(r0.zwzz))>=(-(asfloat(r0.zwzz))))*0xffffffffu).xy;
// frc r0.zw, |r0.zzzw|
r0.zw=(asuint(frac(abs(asfloat(r0.zzzw))))).zw;
// movc r0.zw, r1.xxxy, r0.zzzw, -r0.zzzw
r0.zw=(uint4((r1.xxxy).x!=0u?(r0.zzzw).x:((r0.zzzw^0x80000000u)).x,(r1.xxxy).y!=0u?(r0.zzzw).y:((r0.zzzw^0x80000000u)).y,(r1.xxxy).z!=0u?(r0.zzzw).z:((r0.zzzw^0x80000000u)).z,(r1.xxxy).w!=0u?(r0.zzzw).w:((r0.zzzw^0x80000000u)).w)).zw;
// mul r0.zw, r0.zzzw, l(0x00000000, 0x00000000, 0x40800000, 0x40800000)
r0.zw=(asuint((asfloat(r0.zzzw))*(asfloat(uint4(0x00000000u,0x00000000u,0x40800000u,0x40800000u))))).zw;
// ftou r0.zw, r0.zzzw
r0.zw=(uint4(asfloat(r0.zzzw))).zw;
// dp4 r1.x, cb0[17].xyzw, icb[r0.w + 0].xyzw
r1.x=(asuint(dot((float4(_DITHERMATRIX[0][0],_DITHERMATRIX[1][0],_DITHERMATRIX[2][0],_DITHERMATRIX[3][0])).xyzw,(NativeIdentity[r0.w+0].xyzw).xyzw).xxxx)).x;
// dp4 r1.y, cb0[18].xyzw, icb[r0.w + 0].xyzw
r1.y=(asuint(dot((float4(_DITHERMATRIX[0][1],_DITHERMATRIX[1][1],_DITHERMATRIX[2][1],_DITHERMATRIX[3][1])).xyzw,(NativeIdentity[r0.w+0].xyzw).xyzw).xxxx)).y;
// dp4 r1.z, cb0[19].xyzw, icb[r0.w + 0].xyzw
r1.z=(asuint(dot((float4(_DITHERMATRIX[0][2],_DITHERMATRIX[1][2],_DITHERMATRIX[2][2],_DITHERMATRIX[3][2])).xyzw,(NativeIdentity[r0.w+0].xyzw).xyzw).xxxx)).z;
// dp4 r1.w, cb0[20].xyzw, icb[r0.w + 0].xyzw
r1.w=(asuint(dot((float4(_DITHERMATRIX[0][3],_DITHERMATRIX[1][3],_DITHERMATRIX[2][3],_DITHERMATRIX[3][3])).xyzw,(NativeIdentity[r0.w+0].xyzw).xyzw).xxxx)).w;
// dp4 r0.z, r1.xyzw, icb[r0.z + 0].xyzw
r0.z=(asuint(dot((asfloat(r1.xyzw)).xyzw,(NativeIdentity[r0.z+0].xyzw).xyzw).xxxx)).z;
// mad r0.x, r0.x, l(0x41880000), -r0.z
r0.x=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0x41880000u,0x41880000u,0x41880000u,0x41880000u)),-(asfloat(r0.zzzz))))).x;
// add r0.x, r0.x, l(0xbc23d70a)
r0.x=(asuint((asfloat(r0.xxxx))+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).x;
// lt r0.x, r0.x, l(0x00000000)
r0.x=(uint4((asfloat(r0.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// discard_nz r0.x
if((r0.xxxx).x!=0u) discard;
// endif
}
// lt r0.xz, l(0x3f000000, 0x00000000, 0x00000000, 0x00000000), cb0[24].wwzw
r0.xz=(uint4((asfloat(uint4(0x3f000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_UseNPCMultiEye,_UseNPCMultiEye,_EnableEyeMaskDraw,_UseNPCMultiEye)))*0xffffffffu).xz;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// ge r0.x, v3.x, l(0x00000000)
r0.x=(uint4((v3.xxxx)>=(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// round_ni r0.w, v3.x
r0.w=(asuint(floor(v3.xxxx))).w;
// add r0.w, -r0.w, l(0xbf800000)
r0.w=(asuint((-(asfloat(r0.wwww)))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// add r1.x, cb0[25].x, l(0x3f000000)
r1.x=(asuint((float4(_NPCMultiEyeSize,_NPCMultiEyeSize,_NPCMultiEyeSize,_NPCMultiEyeSize))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// round_ni r1.x, r1.x
r1.x=(asuint(floor(asfloat(r1.xxxx)))).x;
// add r0.w, r0.w, -r1.x
r0.w=(asuint((asfloat(r0.wwww))+(-(asfloat(r1.xxxx))))).w;
// ge r0.w, l(0x3dcccccd), |r0.w|
r0.w=(uint4((asfloat(uint4(0x3dcccccdu,0x3dcccccdu,0x3dcccccdu,0x3dcccccdu)))>=(abs(asfloat(r0.wwww))))*0xffffffffu).w;
// ieq r0.w, r0.w, l(0x00000000)
r0.w=(uint4(asint(r0.wwww)==asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))*0xffffffffu).w;
// movc r0.x, r0.x, l(0x00000000), r0.w
r0.x=(uint4((r0.xxxx).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r0.wwww).x,(r0.xxxx).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r0.wwww).y,(r0.xxxx).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r0.wwww).z,(r0.xxxx).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r0.wwww).w)).x;
// discard_nz r0.x
if((r0.xxxx).x!=0u) discard;
// endif
}
// sample_b_indexable(texture2d)(float,float,float,float) r1.xyzw, v10.xyxx, t0.xyzw, s2, r0.y
r1.xyzw=(asuint((_LightMapTex.SampleBias(sampler_LightMapTex,(v10.xyxx).xy,(asfloat(r0.yyyy)).x)).xyzw)).xyzw;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[233].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2)))*0xffffffffu).x;
// ge r2.xyzw, r1.wwww, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r2.xyzw=(uint4((asfloat(r1.wwww))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r0.x, r0.x, r2.x
r0.x=((r0.xxxx)&(r2.xxxx)).x;
// movc r0.x, r0.x, l(0x40000000), l(0x3f800000)
r0.x=(uint4((r0.xxxx).x!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.xxxx).y!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.xxxx).z!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.xxxx).w!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).x;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[238].w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)))*0xffffffffu).w;
// and r0.w, r2.y, r0.w
r0.w=((r2.yyyy)&(r0.wwww)).w;
// lt r3.xyz, r1.wwww, l(0x3f19999a, 0x3ecccccd, 0x3f4ccccd, 0x00000000)
r3.xyz=(uint4((asfloat(r1.wwww))<(asfloat(uint4(0x3f19999au,0x3ecccccdu,0x3f4ccccdu,0x00000000u))))*0xffffffffu).xyz;
// and r0.w, r0.w, r3.x
r0.w=((r0.wwww)&(r3.xxxx)).w;
// movc r0.x, r0.w, l(0x40400000), r0.x
r0.x=(uint4((r0.wwww).x!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).x:(r0.xxxx).x,(r0.wwww).y!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).y:(r0.xxxx).y,(r0.wwww).z!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).z:(r0.xxxx).z,(r0.wwww).w!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).w:(r0.xxxx).w)).x;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[244].w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))*0xffffffffu).w;
// and r0.w, r2.z, r0.w
r0.w=((r2.zzzz)&(r0.wwww)).w;
// and r0.w, r3.y, r0.w
r0.w=((r3.yyyy)&(r0.wwww)).w;
// movc r0.x, r0.w, l(0x40800000), r0.x
r0.x=(uint4((r0.wwww).x!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).x:(r0.xxxx).x,(r0.wwww).y!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).y:(r0.xxxx).y,(r0.wwww).z!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).z:(r0.xxxx).z,(r0.wwww).w!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).w:(r0.xxxx).w)).x;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[250].w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))*0xffffffffu).w;
// and r0.w, r2.w, r0.w
r0.w=((r2.wwww)&(r0.wwww)).w;
// and r0.w, r3.z, r0.w
r0.w=((r3.zzzz)&(r0.wwww)).w;
// movc r0.x, r0.w, l(0x40a00000), r0.x
r0.x=(uint4((r0.wwww).x!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).x:(r0.xxxx).x,(r0.wwww).y!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).y:(r0.xxxx).y,(r0.wwww).z!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).z:(r0.xxxx).z,(r0.wwww).w!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).w:(r0.xxxx).w)).x;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[31].y
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal,_DummyFixedForNormal)))*0xffffffffu).w;
// add r2.xyz, -v8.xyzx, cb1[5].xyzx
r2.xyz=(asuint((-(v8.xyzx))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// dp3 r1.w, r2.xyzx, r2.xyzx
r1.w=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r2.xyz, r1.wwww, r2.xyzx
r2.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r2.xyzx)))).xyz;
// dp3 r1.w, v9.xyzx, v9.xyzx
r1.w=(asuint(dot((v9.xyzx).xyz,(v9.xyzx).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r3.xyz, r1.wwww, v9.xyzx
r3.xyz=(asuint((asfloat(r1.wwww))*(v9.xyzx))).xyz;
// movc r2.xyz, r0.wwww, r2.xyzx, r3.xyzx
r2.xyz=(uint4((r0.wwww).x!=0u?(r2.xyzx).x:(r3.xyzx).x,(r0.wwww).y!=0u?(r2.xyzx).y:(r3.xyzx).y,(r0.wwww).z!=0u?(r2.xyzx).z:(r3.xyzx).z,(r0.wwww).w!=0u?(r2.xyzx).w:(r3.xyzx).w)).xyz;
// lt r3.xy, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[275].wwww
r3.xy=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).xy;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v7.w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v7.wwww))*0xffffffffu).w;
// movc r4.xyz, r0.wwww, cb0[276].xyzx, cb0[275].xyzx
r4.xyz=(uint4((r0.wwww).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).x,(r0.wwww).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).y,(r0.wwww).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).z,(r0.wwww).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).w)).xyz;
// movc r3.xzw, r3.xxxx, r4.xxyz, cb0[271].xxyz
r3.xzw=(uint4((r3.xxxx).x!=0u?(r4.xxyz).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).x,(r3.xxxx).y!=0u?(r4.xxyz).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).y,(r3.xxxx).z!=0u?(r4.xxyz).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).z,(r3.xxxx).w!=0u?(r4.xxyz).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).w)).xzw;
// add r4.xyz, r2.xyzx, r3.xzwx
r4.xyz=(asuint((asfloat(r2.xyzx))+(asfloat(r3.xzwx)))).xyz;
// dp3 r0.w, r4.xyzx, r4.xyzx
r0.w=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).w;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul r4.xyz, r0.wwww, r4.xyzx
r4.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r4.xyzx)))).xyz;
// sample_b_indexable(texture2d)(float,float,float,float) r5.xyzw, v10.xyxx, t1.xyzw, s1, r0.y
r5.xyzw=(asuint((_MainTex.SampleBias(sampler_MainTex,(v10.xyxx).xy,(asfloat(r0.yyyy)).x)).xyzw)).xyzw;
r5.xyzw=asuint(HDNativeGreenIris(asfloat(r5.xyzw)));
// eq r6.xyz, cb0[209].xxxx, l(0x40400000, 0x3f800000, 0x40000000, 0x00000000)
r6.xyz=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x40400000u,0x3f800000u,0x40000000u,0x00000000u))))*0xffffffffu).xyz;
// mul r0.y, r5.w, cb0[222].w
r0.y=(asuint((asfloat(r5.wwww))*(float4(_FaceBlushStrength,_FaceBlushStrength,_FaceBlushStrength,_FaceBlushStrength)))).y;
// add r7.xyz, -r5.xyzx, cb0[223].xyzx
r7.xyz=(asuint((-(asfloat(r5.xyzx)))+(float4(_FaceBlushColor.x,_FaceBlushColor.y,_FaceBlushColor.z,_FaceBlushColor.x)))).xyz;
// mad r7.xyz, r0.yyyy, r7.xyzx, r5.xyzx
r7.xyz=(asuint(mad(asfloat(r0.yyyy),asfloat(r7.xyzx),asfloat(r5.xyzx)))).xyz;
// movc r5.xyz, r6.xxxx, r7.xyzx, r5.xyzx
r5.xyz=(uint4((r6.xxxx).x!=0u?(r7.xyzx).x:(r5.xyzx).x,(r6.xxxx).y!=0u?(r7.xyzx).y:(r5.xyzx).y,(r6.xxxx).z!=0u?(r7.xyzx).z:(r5.xyzx).z,(r6.xxxx).w!=0u?(r7.xyzx).w:(r5.xyzx).w)).xyz;
// if_nz r6.y
if((r6.yyyy).x!=0u) {
// add r0.y, r5.w, -cb0[209].y
r0.y=(asuint((asfloat(r5.wwww))+(-(float4(_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff))))).y;
// lt r0.y, r0.y, l(0x00000000)
r0.y=(uint4((asfloat(r0.yyyy))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).y;
// discard_nz r0.y
if((r0.yyyy).x!=0u) discard;
// endif
}
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[24].y
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseEyeMask,_UseEyeMask,_UseEyeMask,_UseEyeMask)))*0xffffffffu).y;
// and r0.y, r0.z, r0.y
r0.y=((r0.zzzz)&(r0.yyyy)).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// sample_indexable(texture2d)(float,float,float,float) r0.y, v10.xyxx, t5.yxzw, s0
r0.y=(asuint((_EyeMask.Sample(sampler_Source_linear_repeat,(v10.xyxx).xy)).yxzw)).y;
// lt r0.zw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[26].zzzw
r0.zw=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_DrawAlphaClipEye,_DrawAlphaClipEye,_DrawAlphaClipEye,_IsRenderingTransparentHairStencil)))*0xffffffffu).zw;
// or r0.z, r0.w, r0.z
r0.z=((r0.wwww)|(r0.zzzz)).z;
// add r0.w, -r0.y, l(0x3f800000)
r0.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// movc r0.y, r0.z, r0.y, r0.w
r0.y=(uint4((r0.zzzz).x!=0u?(r0.yyyy).x:(r0.wwww).x,(r0.zzzz).y!=0u?(r0.yyyy).y:(r0.wwww).y,(r0.zzzz).z!=0u?(r0.yyyy).z:(r0.wwww).z,(r0.zzzz).w!=0u?(r0.yyyy).w:(r0.wwww).w)).y;
// add r0.y, r0.y, l(0xbf000000)
r0.y=(asuint((asfloat(r0.yyyy))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).y;
// lt r0.y, r0.y, l(0x00000000)
r0.y=(uint4((asfloat(r0.yyyy))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).y;
// discard_nz r0.y
if((r0.yyyy).x!=0u) discard;
// lt r0.y, l(0x00000000), cb0[25].y
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_WriteTransEyeMatID,_WriteTransEyeMatID,_WriteTransEyeMatID,_WriteTransEyeMatID)))*0xffffffffu).y;
// and r0.y, r0.z, r0.y
r0.y=((r0.zzzz)&(r0.yyyy)).y;
// movc r0.y, r0.y, l(0x41a80000), l(0x40800000)
r0.y=(uint4((r0.yyyy).x!=0u?(uint4(0x41a80000u,0x41a80000u,0x41a80000u,0x41a80000u)).x:(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).x,(r0.yyyy).y!=0u?(uint4(0x41a80000u,0x41a80000u,0x41a80000u,0x41a80000u)).y:(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).y,(r0.yyyy).z!=0u?(uint4(0x41a80000u,0x41a80000u,0x41a80000u,0x41a80000u)).z:(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).z,(r0.yyyy).w!=0u?(uint4(0x41a80000u,0x41a80000u,0x41a80000u,0x41a80000u)).w:(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).w)).y;
// else
} else {
// mov r0.y, l(0x40800000)
r0.y=(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).y;
// endif
}
// eq r7.xyzw, r0.xxxx, l(0x40000000, 0x40400000, 0x40800000, 0x40a00000)
r7.xyzw=(uint4((asfloat(r0.xxxx))==(asfloat(uint4(0x40000000u,0x40400000u,0x40800000u,0x40a00000u))))*0xffffffffu).xyzw;
// movc r6.xyw, r7.xxxx, cb0[233].yzyw, cb0[206].xyxz
r6.xyw=(uint4((r7.xxxx).x!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).x:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).x,(r7.xxxx).y!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).y:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).y,(r7.xxxx).z!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).z:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).z,(r7.xxxx).w!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).w:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).w)).xyw;
// movc r6.xyw, r7.yyyy, cb0[239].xyxz, r6.xyxw
r6.xyw=(uint4((r7.yyyy).x!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).x:(r6.xyxw).x,(r7.yyyy).y!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).y:(r6.xyxw).y,(r7.yyyy).z!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).z:(r6.xyxw).z,(r7.yyyy).w!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).w:(r6.xyxw).w)).xyw;
// movc r6.xyw, r7.zzzz, cb0[245].xyxz, r6.xyxw
r6.xyw=(uint4((r7.zzzz).x!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).x:(r6.xyxw).x,(r7.zzzz).y!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).y:(r6.xyxw).y,(r7.zzzz).z!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).z:(r6.xyxw).z,(r7.zzzz).w!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).w:(r6.xyxw).w)).xyw;
// movc r6.xyw, r7.wwww, cb0[251].xyxz, r6.xyxw
r6.xyw=(uint4((r7.wwww).x!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).x:(r6.xyxw).x,(r7.wwww).y!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).y:(r6.xyxw).y,(r7.wwww).z!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).z:(r6.xyxw).z,(r7.wwww).w!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).w:(r6.xyxw).w)).xyw;
// ge r0.z, l(0x3a83126f), cb0[216].x
r0.z=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))>=(float4(_UseLightMapColorAO,_UseLightMapColorAO,_UseLightMapColorAO,_UseLightMapColorAO)))*0xffffffffu).z;
// and r0.z, r0.z, l(0x3f800000)
r0.z=((r0.zzzz)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).z;
// add r0.w, -r1.y, l(0x3f000000)
r0.w=(asuint((-(asfloat(r1.yyyy)))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mad r0.z, r0.z, r0.w, r1.y
r0.z=(asuint(mad(asfloat(r0.zzzz),asfloat(r0.wwww),asfloat(r1.yyyy)))).z;
// mul r8.xyz, r5.xyzx, r6.xywx
r8.xyz=(asuint((asfloat(r5.xyzx))*(asfloat(r6.xywx)))).xyz;
// lt r0.w, l(0x3c23d70a), r5.w
r0.w=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r5.wwww)))*0xffffffffu).w;
// and r0.w, r0.w, r6.z
r0.w=((r0.wwww)&(r6.zzzz)).w;
// and r1.y, r5.w, r0.w
r1.y=((r5.wwww)&(r0.wwww)).y;
// add r0.z, r0.z, l(0xbf000000)
r0.z=(asuint((asfloat(r0.zzzz))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).z;
// dp2 r0.z, r0.zzzz, |r0.zzzz|
r0.z=(asuint(dot((asfloat(r0.zzzz)).xy,(abs(asfloat(r0.zzzz))).xy).xxxx)).z;
// add r0.z, r0.z, l(0x3f000000)
r0.z=(asuint((asfloat(r0.zzzz))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// ne r1.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[216].y
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseVertexColorAO,_UseVertexColorAO,_UseVertexColorAO,_UseVertexColorAO)))*0xffffffffu).w;
// mul r2.w, r0.z, v1.x
r2.w=(asuint((asfloat(r0.zzzz))*(v1.xxxx))).w;
// movc r0.z, r1.w, r2.w, r0.z
r0.z=(uint4((r1.wwww).x!=0u?(r2.wwww).x:(r0.zzzz).x,(r1.wwww).y!=0u?(r2.wwww).y:(r0.zzzz).y,(r1.wwww).z!=0u?(r2.wwww).z:(r0.zzzz).z,(r1.wwww).w!=0u?(r2.wwww).w:(r0.zzzz).w)).z;
// lt r1.w, r0.z, l(0x3d4ccccd)
r1.w=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))*0xffffffffu).w;
// lt r2.w, l(0x3f733333), r0.z
r2.w=(uint4((asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u)))<(asfloat(r0.zzzz)))*0xffffffffu).w;
// add r0.z, r0.z, v9.w
r0.z=(asuint((asfloat(r0.zzzz))+(v9.wwww))).z;
// mul r0.z, r0.z, l(0x3f000000)
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// movc r0.z, r2.w, l(0x3f800000), r0.z
r0.z=(uint4((r2.wwww).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.zzzz).x,(r2.wwww).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.zzzz).y,(r2.wwww).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.zzzz).z,(r2.wwww).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.zzzz).w)).z;
// movc r0.z, r1.w, l(0x00000000), r0.z
r0.z=(uint4((r1.wwww).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r0.zzzz).x,(r1.wwww).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r0.zzzz).y,(r1.wwww).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r0.zzzz).z,(r1.wwww).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r0.zzzz).w)).z;
// lt r1.w, r0.z, cb0[216].z
r1.w=(uint4((asfloat(r0.zzzz))<(float4(_LightArea,_LightArea,_LightArea,_LightArea)))*0xffffffffu).w;
// add r0.z, -r0.z, cb0[216].z
r0.z=(asuint((-(asfloat(r0.zzzz)))+(float4(_LightArea,_LightArea,_LightArea,_LightArea)))).z;
// div r9.y, r0.z, cb0[216].z
r9.y=(asuint((asfloat(r0.zzzz))/(float4(_LightArea,_LightArea,_LightArea,_LightArea)))).y;
// ne r0.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[219].y
r0.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseVertexRampWidth,_UseVertexRampWidth,_UseVertexRampWidth,_UseVertexRampWidth)))*0xffffffffu).z;
// add r2.w, v1.y, v1.y
r2.w=(asuint((v1.yyyy)+(v1.yyyy))).w;
// max r2.w, r2.w, l(0x3c23d70a)
r2.w=(asuint(max(asfloat(r2.wwww),asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).w;
// mul r2.w, r2.w, cb0[219].x
r2.w=(asuint((asfloat(r2.wwww))*(float4(_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth)))).w;
// movc r0.z, r0.z, r2.w, cb0[219].x
r0.z=(uint4((r0.zzzz).x!=0u?(r2.wwww).x:(asuint(float4(_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth))).x,(r0.zzzz).y!=0u?(r2.wwww).y:(asuint(float4(_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth))).y,(r0.zzzz).z!=0u?(r2.wwww).z:(asuint(float4(_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth))).z,(r0.zzzz).w!=0u?(r2.wwww).w:(asuint(float4(_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth,_ShadowRampWidth))).w)).z;
// div r0.z, r9.y, r0.z
r0.z=(asuint((asfloat(r9.yyyy))/(asfloat(r0.zzzz)))).z;
// min r0.z, r0.z, l(0x3f800000)
r0.z=(asuint(min(asfloat(r0.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// add r9.z, -r0.z, l(0x3f800000)
r9.z=(asuint((-(asfloat(r0.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// movc r9.yz, r1.wwww, r9.yyzy, l(0x00000000,0x00000000,0x3f800000,0x00000000)
r9.yz=(uint4((r1.wwww).x!=0u?(r9.yyzy).x:(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).x,(r1.wwww).y!=0u?(r9.yyzy).y:(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).y,(r1.wwww).z!=0u?(r9.yyzy).z:(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).z,(r1.wwww).w!=0u?(r9.yyzy).w:(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).w)).yz;
// and r9.x, r1.w, l(0x3f800000)
r9.x=((r1.wwww)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// lt r0.z, l(0x3727c5ac), v8.w
r0.z=(uint4((asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu)))<(v8.wwww))*0xffffffffu).z;
// movc r10.xy, r0.zzzz, l(0x3f800000,0x00000000,0x00000000,0x00000000), r9.xzxx
r10.xy=(uint4((r0.zzzz).x!=0u?(uint4(0x3f800000u,0x00000000u,0x00000000u,0x00000000u)).x:(r9.xzxx).x,(r0.zzzz).y!=0u?(uint4(0x3f800000u,0x00000000u,0x00000000u,0x00000000u)).y:(r9.xzxx).y,(r0.zzzz).z!=0u?(uint4(0x3f800000u,0x00000000u,0x00000000u,0x00000000u)).z:(r9.xzxx).z,(r0.zzzz).w!=0u?(uint4(0x3f800000u,0x00000000u,0x00000000u,0x00000000u)).w:(r9.xzxx).w)).xy;
// lt r0.z, l(0x3f000000), cb0[271].w
r0.z=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w)))*0xffffffffu).z;
// add r1.w, cb0[2].w, cb0[2].w
r1.w=(asuint((float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w))+(float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w)))).w;
// min r1.w, r1.w, l(0x3f800000)
r1.w=(asuint(min(asfloat(r1.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// movc r0.z, r0.z, r1.w, l(0x3f800000)
r0.z=(uint4((r0.zzzz).x!=0u?(r1.wwww).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.zzzz).y!=0u?(r1.wwww).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.zzzz).z!=0u?(r1.wwww).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.zzzz).w!=0u?(r1.wwww).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).z;
// HOST shadow visibility enters only the original main-light palette weight.
    if(sourceSunVisibility<1) r0.z=asuint(asfloat(r0.z)*saturate(sourceSunVisibility));
// lt r1.w, l(0x3f666666), r1.x
r1.w=(uint4((asfloat(uint4(0x3f666666u,0x3f666666u,0x3f666666u,0x3f666666u)))<(asfloat(r1.xxxx)))*0xffffffffu).w;
// if_nz r1.w
if((r1.wwww).x!=0u) {
// mul r9.xzw, v7.yyyy, cb2[15].xxyz
r9.xzw=(asuint((v7.yyyy)*(float4(unity_WorldToCamera[0][1],unity_WorldToCamera[0][1],unity_WorldToCamera[1][1],unity_WorldToCamera[2][1])))).xzw;
// mad r9.xzw, cb2[14].xxyz, v7.xxxx, r9.xxzw
r9.xzw=(asuint(mad(float4(unity_WorldToCamera[0][0],unity_WorldToCamera[0][0],unity_WorldToCamera[1][0],unity_WorldToCamera[2][0]),v7.xxxx,asfloat(r9.xxzw)))).xzw;
// mad r11.xyz, cb2[16].xyzx, v7.zzzz, r9.xzwx
r11.xyz=(asuint(mad(float4(unity_WorldToCamera[0][2],unity_WorldToCamera[1][2],unity_WorldToCamera[2][2],unity_WorldToCamera[0][2]),v7.zzzz,asfloat(r9.xzwx)))).xyz;
// add r11.w, r11.y, cb0[298].w
r11.w=(asuint((asfloat(r11.yyyy))+(float4(_MTSpecularOffset,_MTSpecularOffset,_MTSpecularOffset,_MTSpecularOffset)))).w;
// dp3 r1.w, r11.xzwx, r11.xzwx
r1.w=(asuint(dot((asfloat(r11.xzwx)).xyz,(asfloat(r11.xzwx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r11.yz, r1.wwww, r11.xxwx
r11.yz=(asuint((asfloat(r1.wwww))*(asfloat(r11.xxwx)))).yz;
// mul r11.x, r11.y, cb0[260].z
r11.x=(asuint((asfloat(r11.yyyy))*(float4(_MTMapTileScale,_MTMapTileScale,_MTMapTileScale,_MTMapTileScale)))).x;
// mad r9.xz, r11.xxzx, l(0x3f000000, 0x00000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x00000000, 0x3f000000, 0x00000000)
r9.xz=(asuint(mad(asfloat(r11.xxzx),asfloat(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u))))).xz;
// sample_indexable(texture2d)(float,float,float,float) r1.w, r9.xzxx, t2.yzwx, s4
r1.w=(asuint((_MTMap.Sample(sampler_MTMap,(asfloat(r9.xzxx)).xy)).yzwx)).w;
// mul_sat r1.w, r1.w, cb0[260].y
r1.w=(asuint(saturate((asfloat(r1.wwww))*(float4(_MTMapBrightness,_MTMapBrightness,_MTMapBrightness,_MTMapBrightness))))).w;
// add r9.xzw, cb0[261].xxyz, -cb0[262].xxyz
r9.xzw=(asuint((float4(_MTMapLightColor.x,_MTMapLightColor.x,_MTMapLightColor.y,_MTMapLightColor.z))+(-(float4(_MTMapDarkColor.x,_MTMapDarkColor.x,_MTMapDarkColor.y,_MTMapDarkColor.z))))).xzw;
// mad r9.xzw, r1.wwww, r9.xxzw, cb0[262].xxyz
r9.xzw=(asuint(mad(asfloat(r1.wwww),asfloat(r9.xxzw),float4(_MTMapDarkColor.x,_MTMapDarkColor.x,_MTMapDarkColor.y,_MTMapDarkColor.z)))).xzw;
// mul r9.xzw, r8.xxyz, r9.xxzw
r9.xzw=(asuint((asfloat(r8.xxyz))*(asfloat(r9.xxzw)))).xzw;
// dp3 r1.w, v7.xyzx, r4.xyzx
r1.w=(asuint(dot((v7.xyzx).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).w;
// max r1.w, r1.w, l(0x3a83126f)
r1.w=(asuint(max(asfloat(r1.wwww),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).w;
// log r1.w, r1.w
r1.w=(asuint(log2(asfloat(r1.wwww)))).w;
// mul r1.w, r1.w, cb0[263].w
r1.w=(asuint((asfloat(r1.wwww))*(float4(_MTShininess,_MTShininess,_MTShininess,_MTShininess)))).w;
// exp r1.w, r1.w
r1.w=(asuint(exp2(asfloat(r1.wwww)))).w;
// mul_sat r11.x, r1.w, cb0[264].w
r11.x=(asuint(saturate((asfloat(r1.wwww))*(float4(_MTSpecularScale,_MTSpecularScale,_MTSpecularScale,_MTSpecularScale))))).x;
// mad r3.xzw, r3.xxzw, l(0xbf800000, 0x00000000, 0x3f800000, 0xbf800000), r2.xxyz
r3.xzw=(asuint(mad(asfloat(r3.xxzw),asfloat(uint4(0xbf800000u,0x00000000u,0x3f800000u,0xbf800000u)),asfloat(r2.xxyz)))).xzw;
// dp3 r1.w, r3.xzwx, r3.xzwx
r1.w=(asuint(dot((asfloat(r3.xzwx)).xyz,(asfloat(r3.xzwx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r3.xzw, r1.wwww, r3.xxzw
r3.xzw=(asuint((asfloat(r1.wwww))*(asfloat(r3.xxzw)))).xzw;
// dp3 r1.w, v7.xyzx, r3.xzwx
r1.w=(asuint(dot((v7.xyzx).xyz,(asfloat(r3.xzwx)).xyz).xxxx)).w;
// max r1.w, r1.w, l(0x3a83126f)
r1.w=(asuint(max(asfloat(r1.wwww),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).w;
// lt r2.w, cb0[265].z, r11.x
r2.w=(uint4((float4(_MTSharpLayerOffset,_MTSharpLayerOffset,_MTSharpLayerOffset,_MTSharpLayerOffset))<(asfloat(r11.xxxx)))*0xffffffffu).w;
// ne r3.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[265].y
r3.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_MTUseSpecularRamp,_MTUseSpecularRamp,_MTUseSpecularRamp,_MTUseSpecularRamp)))*0xffffffffu).x;
// mov r11.y, l(0x3f000000)
r11.y=(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).y;
// sample_indexable(texture2d)(float,float,float,float) r11.yzw, r11.xyxx, t3.wxyz, s5
r11.yzw=(asuint((_MTSpecularRamp.Sample(sampler_MTSpecularRamp,(asfloat(r11.xyxx)).xy)).wxyz)).yzw;
// mul r11.yzw, r1.zzzz, r11.yyzw
r11.yzw=(asuint((asfloat(r1.zzzz))*(asfloat(r11.yyzw)))).yzw;
// mul r12.xyz, r11.xxxx, cb0[264].xyzx
r12.xyz=(asuint((asfloat(r11.xxxx))*(float4(_MTSpecularColor.x,_MTSpecularColor.y,_MTSpecularColor.z,_MTSpecularColor.x)))).xyz;
// mul r12.xyz, r1.zzzz, r12.xyzx
r12.xyz=(asuint((asfloat(r1.zzzz))*(asfloat(r12.xyzx)))).xyz;
// movc r3.xzw, r3.xxxx, r11.yyzw, r12.xxyz
r3.xzw=(uint4((r3.xxxx).x!=0u?(r11.yyzw).x:(r12.xxyz).x,(r3.xxxx).y!=0u?(r11.yyzw).y:(r12.xxyz).y,(r3.xxxx).z!=0u?(r11.yyzw).z:(r12.xxyz).z,(r3.xxxx).w!=0u?(r11.yyzw).w:(r12.xxyz).w)).xzw;
// movc r3.xzw, r2.wwww, cb0[266].xxyz, r3.xxzw
r3.xzw=(uint4((r2.wwww).x!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z))).x:(r3.xxzw).x,(r2.wwww).y!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z))).y:(r3.xxzw).y,(r2.wwww).z!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z))).z:(r3.xxzw).z,(r2.wwww).w!=0u?(asuint(float4(_MTSharpLayerColor.x,_MTSharpLayerColor.x,_MTSharpLayerColor.y,_MTSharpLayerColor.z))).w:(r3.xxzw).w)).xzw;
// mul r2.w, cb0[263].w, l(0x41200000)
r2.w=(asuint((float4(_MTShininess,_MTShininess,_MTShininess,_MTShininess))*(asfloat(uint4(0x41200000u,0x41200000u,0x41200000u,0x41200000u))))).w;
// log r1.w, r1.w
r1.w=(asuint(log2(asfloat(r1.wwww)))).w;
// mul r1.w, r1.w, r2.w
r1.w=(asuint((asfloat(r1.wwww))*(asfloat(r2.wwww)))).w;
// exp r1.w, r1.w
r1.w=(asuint(exp2(asfloat(r1.wwww)))).w;
// min r1.w, r1.w, l(0x3f800000)
r1.w=(asuint(min(asfloat(r1.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mul r1.w, r1.w, cb0[299].x
r1.w=(asuint((asfloat(r1.wwww))*(float4(_MTSpecularShadowScale,_MTSpecularShadowScale,_MTSpecularShadowScale,_MTSpecularShadowScale)))).w;
// mad r3.xzw, r1.wwww, r1.zzzz, r3.xxzw
r3.xzw=(asuint(mad(asfloat(r1.wwww),asfloat(r1.zzzz),asfloat(r3.xxzw)))).xzw;
// add r1.w, cb0[265].x, l(0xbf800000)
r1.w=(asuint((float4(_MTSpecularAttenInShadow,_MTSpecularAttenInShadow,_MTSpecularAttenInShadow,_MTSpecularAttenInShadow))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// mad r1.w, v8.w, r1.w, l(0x3f800000)
r1.w=(asuint(mad(v8.wwww,asfloat(r1.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mul r3.xzw, r1.wwww, r3.xxzw
r3.xzw=(asuint((asfloat(r1.wwww))*(asfloat(r3.xxzw)))).xzw;
// ne r1.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[219].z
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).w;
// add r11.xyz, cb0[263].xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r11.xyz=(asuint((float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r11.xyz, r9.yyyy, r11.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r11.xyz=(asuint(mad(asfloat(r9.yyyy),asfloat(r11.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r11.xyz, r1.wwww, r11.xyzx, cb0[263].xyzx
r11.xyz=(uint4((r1.wwww).x!=0u?(r11.xyzx).x:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).x,(r1.wwww).y!=0u?(r11.xyzx).y:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).y,(r1.wwww).z!=0u?(r11.xyzx).z:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).z,(r1.wwww).w!=0u?(r11.xyzx).w:(asuint(float4(_MTShadowMultiColor.x,_MTShadowMultiColor.y,_MTShadowMultiColor.z,_MTShadowMultiColor.x))).w)).xyz;
// mul r12.xyz, r9.xzwx, r11.xyzx
r12.xyz=(asuint((asfloat(r9.xzwx))*(asfloat(r11.xyzx)))).xyz;
// ne r1.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r10.x
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r10.xxxx)))*0xffffffffu).w;
// movc r11.xyz, r1.wwww, r11.xyzx, cb0[268].xxxx
r11.xyz=(uint4((r1.wwww).x!=0u?(r11.xyzx).x:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).x,(r1.wwww).y!=0u?(r11.xyzx).y:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).y,(r1.wwww).z!=0u?(r11.xyzx).z:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).z,(r1.wwww).w!=0u?(r11.xyzx).w:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).w)).xyz;
// mul r13.xyz, r9.xzwx, r11.xyzx
r13.xyz=(asuint((asfloat(r9.xzwx))*(asfloat(r11.xyzx)))).xyz;
// lt r1.w, r0.z, l(0x3f800000)
r1.w=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// mad r9.xyz, r9.xzwx, r11.xyzx, -r12.xyzx
r9.xyz=(asuint(mad(asfloat(r9.xzwx),asfloat(r11.xyzx),-(asfloat(r12.xyzx))))).xyz;
// mad r9.xyz, r0.zzzz, r9.xyzx, r12.xyzx
r9.xyz=(asuint(mad(asfloat(r0.zzzz),asfloat(r9.xyzx),asfloat(r12.xyzx)))).xyz;
// movc r9.xyz, r1.wwww, r9.xyzx, r13.xyzx
r9.xyz=(uint4((r1.wwww).x!=0u?(r9.xyzx).x:(r13.xyzx).x,(r1.wwww).y!=0u?(r9.xyzx).y:(r13.xyzx).y,(r1.wwww).z!=0u?(r9.xyzx).z:(r13.xyzx).z,(r1.wwww).w!=0u?(r9.xyzx).w:(r13.xyzx).w)).xyz;
// lt r1.w, l(0x00000000), cb0[299].y
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_MTSpecularAO,_MTSpecularAO,_MTSpecularAO,_MTSpecularAO)))*0xffffffffu).w;
// if_nz r1.w
if((r1.wwww).x!=0u) {
// add r1.w, -r10.x, l(0x3f800000)
r1.w=(asuint((-(asfloat(r10.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mul r3.xzw, r1.wwww, r3.xxzw
r3.xzw=(asuint((asfloat(r1.wwww))*(asfloat(r3.xxzw)))).xzw;
// endif
}
// mul r3.xzw, r3.xxzw, cb0[268].xxxx
r3.xzw=(asuint((asfloat(r3.xxzw))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xzw;
// else
} else {
// add r1.w, r0.x, l(0xbf800000)
r1.w=(asuint((asfloat(r0.xxxx))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// mad r2.w, r1.w, l(0x3dcccccd), l(0x3d4ccccd)
r2.w=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x3dcccccdu,0x3dcccccdu,0x3dcccccdu,0x3dcccccdu)),asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))).w;
// ne r4.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[217].w
r4.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).w;
// if_nz r4.w
if((r4.wwww).x!=0u) {
// mad r5.w, r1.w, l(0x3dcccccd), l(0x3f0ccccd)
r5.w=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x3dcccccdu,0x3dcccccdu,0x3dcccccdu,0x3dcccccdu)),asfloat(uint4(0x3f0ccccdu,0x3f0ccccdu,0x3f0ccccdu,0x3f0ccccdu))))).w;
// add r10.z, -r2.w, l(0x3f800000)
r10.z=(asuint((-(asfloat(r2.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// add r10.w, -r5.w, l(0x3f800000)
r10.w=(asuint((-(asfloat(r5.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// sample_indexable(texture2d)(float,float,float,float) r11.xyz, r10.yzyy, t4.xyzw, s3
r11.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r10.yzyy)).xy)).xyzw)).xyz;
// sample_indexable(texture2d)(float,float,float,float) r13.xyz, r10.ywyy, t4.xyzw, s3
r13.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r10.ywyy)).xy)).xyzw)).xyz;
// add r11.xyz, r11.xyzx, -r13.xyzx
r11.xyz=(asuint((asfloat(r11.xyzx))+(-(asfloat(r13.xyzx))))).xyz;
// mad r11.xyz, cb0[269].wwww, r11.xyzx, r13.xyzx
r11.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r11.xyzx),asfloat(r13.xyzx)))).xyz;
// mov r13.xz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r13.xz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xz;
// mov r13.yw, r10.zzzw
r13.yw=(r10.zzzw).yw;
// sample_indexable(texture2d)(float,float,float,float) r14.xyz, r13.xyxx, t4.xyzw, s3
r14.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r13.xyxx)).xy)).xyzw)).xyz;
// sample_indexable(texture2d)(float,float,float,float) r13.xyz, r13.zwzz, t4.xyzw, s3
r13.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r13.zwzz)).xy)).xyzw)).xyz;
// add r14.xyz, -r13.xyzx, r14.xyzx
r14.xyz=(asuint((-(asfloat(r13.xyzx)))+(asfloat(r14.xyzx)))).xyz;
// mad r13.xyz, cb0[269].wwww, r14.xyzx, r13.xyzx
r13.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r14.xyzx),asfloat(r13.xyzx)))).xyz;
// else
} else {
// add r14.x, -r2.w, l(0x3f800000)
r14.x=(asuint((-(asfloat(r2.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mov r14.y, r10.y
r14.y=(r10.yyyy).y;
// sample_indexable(texture2d)(float,float,float,float) r11.xyz, r14.yxyy, t4.xyzw, s3
r11.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r14.yxyy)).xy)).xyzw)).xyz;
// mov r14.z, l(0x00000000)
r14.z=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z;
// sample_indexable(texture2d)(float,float,float,float) r13.xyz, r14.zxzz, t4.xyzw, s3
r13.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r14.zxzz)).xy)).xyzw)).xyz;
// endif
}
// lt r5.w, r0.z, l(0x3f800000)
r5.w=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// if_nz r5.w
if((r5.wwww).x!=0u) {
// if_nz r4.w
if((r4.wwww).x!=0u) {
// mad r1.w, r1.w, l(0x3dcccccd), l(0x3f0ccccd)
r1.w=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x3dcccccdu,0x3dcccccdu,0x3dcccccdu,0x3dcccccdu)),asfloat(uint4(0x3f0ccccdu,0x3f0ccccdu,0x3f0ccccdu,0x3f0ccccdu))))).w;
// add r14.y, -r2.w, l(0x3f800000)
r14.y=(asuint((-(asfloat(r2.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// add r14.w, -r1.w, l(0x3f800000)
r14.w=(asuint((-(asfloat(r1.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mov r14.xz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r14.xz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xz;
// sample_indexable(texture2d)(float,float,float,float) r10.yzw, r14.xyxx, t4.wxyz, s3
r10.yzw=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r14.xyxx)).xy)).wxyz)).yzw;
// sample_indexable(texture2d)(float,float,float,float) r14.xyz, r14.zwzz, t4.xyzw, s3
r14.xyz=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r14.zwzz)).xy)).xyzw)).xyz;
// add r10.yzw, r10.yyzw, -r14.xxyz
r10.yzw=(asuint((asfloat(r10.yyzw))+(-(asfloat(r14.xxyz))))).yzw;
// mad r10.yzw, cb0[269].wwww, r10.yyzw, r14.xxyz
r10.yzw=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r10.yyzw),asfloat(r14.xxyz)))).yzw;
// else
} else {
// add r14.y, -r2.w, l(0x3f800000)
r14.y=(asuint((-(asfloat(r2.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mov r14.x, l(0x00000000)
r14.x=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x;
// sample_indexable(texture2d)(float,float,float,float) r10.yzw, r14.xyxx, t4.wxyz, s3
r10.yzw=(asuint((_PackedShadowRampTex.Sample(sampler_PackedShadowRampTex,(asfloat(r14.xyxx)).xy)).wxyz)).yzw;
// endif
}
// else
} else {
// mov r10.yzw, l(0x00000000,0x00000000,0x00000000,0x00000000)
r10.yzw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).yzw;
// endif
}
// mul r12.xyz, r8.xyzx, r13.xyzx
r12.xyz=(asuint((asfloat(r8.xyzx))*(asfloat(r13.xyzx)))).xyz;
// ne r1.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r10.x
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r10.xxxx)))*0xffffffffu).w;
// mul r13.xyz, r8.xyzx, r11.xyzx
r13.xyz=(asuint((asfloat(r8.xyzx))*(asfloat(r11.xyzx)))).xyz;
// mul r14.xyz, r8.xyzx, cb0[268].xxxx
r14.xyz=(asuint((asfloat(r8.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// movc r14.xyz, r1.wwww, r13.xyzx, r14.xyzx
r14.xyz=(uint4((r1.wwww).x!=0u?(r13.xyzx).x:(r14.xyzx).x,(r1.wwww).y!=0u?(r13.xyzx).y:(r14.xyzx).y,(r1.wwww).z!=0u?(r13.xyzx).z:(r14.xyzx).z,(r1.wwww).w!=0u?(r13.xyzx).w:(r14.xyzx).w)).xyz;
// mul r15.xyz, r8.xyzx, r10.yzwy
r15.xyz=(asuint((asfloat(r8.xyzx))*(asfloat(r10.yzwy)))).xyz;
// mad r16.xyz, -r8.xyzx, r10.yzwy, r14.xyzx
r16.xyz=(asuint(mad(-(asfloat(r8.xyzx)),asfloat(r10.yzwy),asfloat(r14.xyzx)))).xyz;
// mad r16.xyz, r0.zzzz, r16.xyzx, r15.xyzx
r16.xyz=(asuint(mad(asfloat(r0.zzzz),asfloat(r16.xyzx),asfloat(r15.xyzx)))).xyz;
// movc r14.xyz, r5.wwww, r16.xyzx, r14.xyzx
r14.xyz=(uint4((r5.wwww).x!=0u?(r16.xyzx).x:(r14.xyzx).x,(r5.wwww).y!=0u?(r16.xyzx).y:(r14.xyzx).y,(r5.wwww).z!=0u?(r16.xyzx).z:(r14.xyzx).z,(r5.wwww).w!=0u?(r16.xyzx).w:(r14.xyzx).w)).xyz;
// eq r1.w, r0.x, l(0x3f800000)
r1.w=(uint4((asfloat(r0.xxxx))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// movc r2.w, r7.z, cb0[248].w, cb0[254].w
r2.w=(uint4((r7.zzzz).x!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).x:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).x,(r7.zzzz).y!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).y:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).y,(r7.zzzz).z!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).z:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).z,(r7.zzzz).w!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).w:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).w)).w;
// movc r4.w, r7.z, cb0[250].x, cb0[256].x
r4.w=(uint4((r7.zzzz).x!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).x:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).x,(r7.zzzz).y!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).y:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).y,(r7.zzzz).z!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).z:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).z,(r7.zzzz).w!=0u?(asuint(float4(_SpecOpacity4,_SpecOpacity4,_SpecOpacity4,_SpecOpacity4))).w:(asuint(float4(_SpecOpacity5,_SpecOpacity5,_SpecOpacity5,_SpecOpacity5))).w)).w;
// movc r16.xyzw, r7.zzzz, cb0[249].xyzw, cb0[255].xyzw
r16.xyzw=(uint4((r7.zzzz).x!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).x:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).x,(r7.zzzz).y!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).y:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).y,(r7.zzzz).z!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).z:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).z,(r7.zzzz).w!=0u?(asuint(float4(_SpecMulti4,_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z))).w:(asuint(float4(_SpecMulti5,_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z))).w)).xyzw;
// movc r2.w, r7.y, cb0[242].w, r2.w
r2.w=(uint4((r7.yyyy).x!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).x:(r2.wwww).x,(r7.yyyy).y!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).y:(r2.wwww).y,(r7.yyyy).z!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).z:(r2.wwww).z,(r7.yyyy).w!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).w:(r2.wwww).w)).w;
// movc r4.w, r7.y, cb0[244].x, r4.w
r4.w=(uint4((r7.yyyy).x!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).x:(r4.wwww).x,(r7.yyyy).y!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).y:(r4.wwww).y,(r7.yyyy).z!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).z:(r4.wwww).z,(r7.yyyy).w!=0u?(asuint(float4(_SpecOpacity3,_SpecOpacity3,_SpecOpacity3,_SpecOpacity3))).w:(r4.wwww).w)).w;
// movc r16.xyzw, r7.yyyy, cb0[243].xyzw, r16.xyzw
r16.xyzw=(uint4((r7.yyyy).x!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).x:(r16.xyzw).x,(r7.yyyy).y!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).y:(r16.xyzw).y,(r7.yyyy).z!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).z:(r16.xyzw).z,(r7.yyyy).w!=0u?(asuint(float4(_SpecMulti3,_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z))).w:(r16.xyzw).w)).xyzw;
// movc r17.x, r7.x, cb0[236].w, r2.w
r17.x=(uint4((r7.xxxx).x!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).x:(r2.wwww).x,(r7.xxxx).y!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).y:(r2.wwww).y,(r7.xxxx).z!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).z:(r2.wwww).z,(r7.xxxx).w!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).w:(r2.wwww).w)).x;
// movc r17.y, r7.x, cb0[237].x, r16.x
r17.y=(uint4((r7.xxxx).x!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).x:(r16.xxxx).x,(r7.xxxx).y!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).y:(r16.xxxx).y,(r7.xxxx).z!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).z:(r16.xxxx).z,(r7.xxxx).w!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).w:(r16.xxxx).w)).y;
// movc r2.w, r7.x, cb0[238].x, r4.w
r2.w=(uint4((r7.xxxx).x!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).x:(r4.wwww).x,(r7.xxxx).y!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).y:(r4.wwww).y,(r7.xxxx).z!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).z:(r4.wwww).z,(r7.xxxx).w!=0u?(asuint(float4(_SpecOpacity2,_SpecOpacity2,_SpecOpacity2,_SpecOpacity2))).w:(r4.wwww).w)).w;
// movc r16.xyz, r7.xxxx, cb0[237].yzwy, r16.yzwy
r16.xyz=(uint4((r7.xxxx).x!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).x:(r16.yzwy).x,(r7.xxxx).y!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).y:(r16.yzwy).y,(r7.xxxx).z!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).z:(r16.yzwy).z,(r7.xxxx).w!=0u?(asuint(float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))).w:(r16.yzwy).w)).xyz;
// movc r16.xyz, r1.wwww, cb0[220].yzwy, r16.xyzx
r16.xyz=(uint4((r1.wwww).x!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).x:(r16.xyzx).x,(r1.wwww).y!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).y:(r16.xyzx).y,(r1.wwww).z!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).z:(r16.xyzx).z,(r1.wwww).w!=0u?(asuint(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x))).w:(r16.xyzx).w)).xyz;
// movc r17.xy, r1.wwww, cb0[222].xyxx, r17.xyxx
r17.xy=(uint4((r1.wwww).x!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).x:(r17.xyxx).x,(r1.wwww).y!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).y:(r17.xyxx).y,(r1.wwww).z!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).z:(r17.xyxx).z,(r1.wwww).w!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).w:(r17.xyxx).w)).xy;
// movc r1.w, r1.w, cb0[221].w, r2.w
r1.w=(uint4((r1.wwww).x!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).x:(r2.wwww).x,(r1.wwww).y!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).y:(r2.wwww).y,(r1.wwww).z!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).z:(r2.wwww).z,(r1.wwww).w!=0u?(asuint(float4(_SpecOpacity,_SpecOpacity,_SpecOpacity,_SpecOpacity))).w:(r2.wwww).w)).w;
// dp3 r2.w, v7.xyzx, r4.xyzx
r2.w=(asuint(dot((v7.xyzx).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).w;
// max r2.w, r2.w, l(0x38d1b717)
r2.w=(asuint(max(asfloat(r2.wwww),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).w;
// log r2.w, r2.w
r2.w=(asuint(log2(asfloat(r2.wwww)))).w;
// mul r2.w, r2.w, r17.x
r2.w=(asuint((asfloat(r2.wwww))*(asfloat(r17.xxxx)))).w;
// exp r2.w, r2.w
r2.w=(asuint(exp2(asfloat(r2.wwww)))).w;
// add r1.z, -r1.z, l(0x3f800000)
r1.z=(asuint((-(asfloat(r1.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// lt r1.z, r1.z, r2.w
r1.z=(uint4((asfloat(r1.zzzz))<(asfloat(r2.wwww)))*0xffffffffu).z;
// mul r4.xyz, r16.xyzx, r17.yyyy
r4.xyz=(asuint((asfloat(r16.xyzx))*(asfloat(r17.yyyy)))).xyz;
// mul r4.xyz, r1.xxxx, r4.xyzx
r4.xyz=(asuint((asfloat(r1.xxxx))*(asfloat(r4.xyzx)))).xyz;
// mad r5.xyz, r5.xyzx, r6.xywx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r5.xyz=(asuint(mad(asfloat(r5.xyzx),asfloat(r6.xywx),asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r5.xyz, r1.wwww, r5.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r5.xyz=(asuint(mad(asfloat(r1.wwww),asfloat(r5.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mul r4.xyz, r4.xyzx, r5.xyzx
r4.xyz=(asuint((asfloat(r4.xyzx))*(asfloat(r5.xyzx)))).xyz;
// mov r4.w, l(0x3f800000)
r4.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// and r4.xyzw, r1.zzzz, r4.xyzw
r4.xyzw=((r1.zzzz)&(r4.xyzw)).xyzw;
// mul r1.xzw, r4.xxyz, cb0[268].xxxx
r1.xzw=(asuint((asfloat(r4.xxyz))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xzw;
// mul r3.xzw, r4.wwww, r1.xxzw
r3.xzw=(asuint((asfloat(r4.wwww))*(asfloat(r1.xxzw)))).xzw;
// movc r1.x, r7.x, cb0[302].w, cb0[302].z
r1.x=(uint4((r7.xxxx).x!=0u?(asuint(float4(_useShadowSoft2,_useShadowSoft2,_useShadowSoft2,_useShadowSoft2))).x:(asuint(float4(_useShadowSoft,_useShadowSoft,_useShadowSoft,_useShadowSoft))).x,(r7.xxxx).y!=0u?(asuint(float4(_useShadowSoft2,_useShadowSoft2,_useShadowSoft2,_useShadowSoft2))).y:(asuint(float4(_useShadowSoft,_useShadowSoft,_useShadowSoft,_useShadowSoft))).y,(r7.xxxx).z!=0u?(asuint(float4(_useShadowSoft2,_useShadowSoft2,_useShadowSoft2,_useShadowSoft2))).z:(asuint(float4(_useShadowSoft,_useShadowSoft,_useShadowSoft,_useShadowSoft))).z,(r7.xxxx).w!=0u?(asuint(float4(_useShadowSoft2,_useShadowSoft2,_useShadowSoft2,_useShadowSoft2))).w:(asuint(float4(_useShadowSoft,_useShadowSoft,_useShadowSoft,_useShadowSoft))).w)).x;
// movc r1.z, r7.x, cb0[301].z, cb0[301].y
r1.z=(uint4((r7.xxxx).x!=0u?(asuint(float4(_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2))).x:(asuint(float4(_shadowSoftRange,_shadowSoftRange,_shadowSoftRange,_shadowSoftRange))).x,(r7.xxxx).y!=0u?(asuint(float4(_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2))).y:(asuint(float4(_shadowSoftRange,_shadowSoftRange,_shadowSoftRange,_shadowSoftRange))).y,(r7.xxxx).z!=0u?(asuint(float4(_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2))).z:(asuint(float4(_shadowSoftRange,_shadowSoftRange,_shadowSoftRange,_shadowSoftRange))).z,(r7.xxxx).w!=0u?(asuint(float4(_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2,_shadowSoftRange2))).w:(asuint(float4(_shadowSoftRange,_shadowSoftRange,_shadowSoftRange,_shadowSoftRange))).w)).z;
// movc r1.x, r7.y, cb0[303].x, r1.x
r1.x=(uint4((r7.yyyy).x!=0u?(asuint(float4(_useShadowSoft3,_useShadowSoft3,_useShadowSoft3,_useShadowSoft3))).x:(r1.xxxx).x,(r7.yyyy).y!=0u?(asuint(float4(_useShadowSoft3,_useShadowSoft3,_useShadowSoft3,_useShadowSoft3))).y:(r1.xxxx).y,(r7.yyyy).z!=0u?(asuint(float4(_useShadowSoft3,_useShadowSoft3,_useShadowSoft3,_useShadowSoft3))).z:(r1.xxxx).z,(r7.yyyy).w!=0u?(asuint(float4(_useShadowSoft3,_useShadowSoft3,_useShadowSoft3,_useShadowSoft3))).w:(r1.xxxx).w)).x;
// movc r1.z, r7.y, cb0[301].w, r1.z
r1.z=(uint4((r7.yyyy).x!=0u?(asuint(float4(_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3))).x:(r1.zzzz).x,(r7.yyyy).y!=0u?(asuint(float4(_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3))).y:(r1.zzzz).y,(r7.yyyy).z!=0u?(asuint(float4(_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3))).z:(r1.zzzz).z,(r7.yyyy).w!=0u?(asuint(float4(_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3,_shadowSoftRange3))).w:(r1.zzzz).w)).z;
// movc r1.x, r7.z, cb0[303].y, r1.x
r1.x=(uint4((r7.zzzz).x!=0u?(asuint(float4(_useShadowSoft4,_useShadowSoft4,_useShadowSoft4,_useShadowSoft4))).x:(r1.xxxx).x,(r7.zzzz).y!=0u?(asuint(float4(_useShadowSoft4,_useShadowSoft4,_useShadowSoft4,_useShadowSoft4))).y:(r1.xxxx).y,(r7.zzzz).z!=0u?(asuint(float4(_useShadowSoft4,_useShadowSoft4,_useShadowSoft4,_useShadowSoft4))).z:(r1.xxxx).z,(r7.zzzz).w!=0u?(asuint(float4(_useShadowSoft4,_useShadowSoft4,_useShadowSoft4,_useShadowSoft4))).w:(r1.xxxx).w)).x;
// movc r1.z, r7.z, cb0[302].x, r1.z
r1.z=(uint4((r7.zzzz).x!=0u?(asuint(float4(_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4))).x:(r1.zzzz).x,(r7.zzzz).y!=0u?(asuint(float4(_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4))).y:(r1.zzzz).y,(r7.zzzz).z!=0u?(asuint(float4(_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4))).z:(r1.zzzz).z,(r7.zzzz).w!=0u?(asuint(float4(_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4,_shadowSoftRange4))).w:(r1.zzzz).w)).z;
// movc r1.x, r7.w, cb0[303].z, r1.x
r1.x=(uint4((r7.wwww).x!=0u?(asuint(float4(_useShadowSoft5,_useShadowSoft5,_useShadowSoft5,_useShadowSoft5))).x:(r1.xxxx).x,(r7.wwww).y!=0u?(asuint(float4(_useShadowSoft5,_useShadowSoft5,_useShadowSoft5,_useShadowSoft5))).y:(r1.xxxx).y,(r7.wwww).z!=0u?(asuint(float4(_useShadowSoft5,_useShadowSoft5,_useShadowSoft5,_useShadowSoft5))).z:(r1.xxxx).z,(r7.wwww).w!=0u?(asuint(float4(_useShadowSoft5,_useShadowSoft5,_useShadowSoft5,_useShadowSoft5))).w:(r1.xxxx).w)).x;
// movc r1.z, r7.w, cb0[302].y, r1.z
r1.z=(uint4((r7.wwww).x!=0u?(asuint(float4(_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5))).x:(r1.zzzz).x,(r7.wwww).y!=0u?(asuint(float4(_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5))).y:(r1.zzzz).y,(r7.wwww).z!=0u?(asuint(float4(_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5))).z:(r1.zzzz).z,(r7.wwww).w!=0u?(asuint(float4(_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5,_shadowSoftRange5))).w:(r1.zzzz).w)).z;
// mul r1.w, r11.y, r11.x
r1.w=(asuint((asfloat(r11.yyyy))*(asfloat(r11.xxxx)))).w;
// dp2 r1.w, r1.wwww, r11.zzzz
r1.w=(asuint(dot((asfloat(r1.wwww)).xy,(asfloat(r11.zzzz)).xy).xxxx)).w;
// add_sat r1.w, r1.w, l(0xbf800000)
r1.w=(asuint(saturate((asfloat(r1.wwww))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u)))))).w;
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r1.x
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r1.xxxx)))*0xffffffffu).x;
// max r1.z, r1.z, l(0x3a83126f)
r1.z=(asuint(max(asfloat(r1.zzzz),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).z;
// div r1.z, r1.w, r1.z
r1.z=(asuint((asfloat(r1.wwww))/(asfloat(r1.zzzz)))).z;
// min r1.z, r1.z, l(0x3f800000)
r1.z=(asuint(min(asfloat(r1.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// mad r4.xyz, r8.xyzx, cb0[268].xxxx, -r13.xyzx
r4.xyz=(asuint(mad(asfloat(r8.xyzx),float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness),-(asfloat(r13.xyzx))))).xyz;
// mad r4.xyz, r1.zzzz, r4.xyzx, r13.xyzx
r4.xyz=(asuint(mad(asfloat(r1.zzzz),asfloat(r4.xyzx),asfloat(r13.xyzx)))).xyz;
// mad r5.xyz, -r8.xyzx, r10.yzwy, r4.xyzx
r5.xyz=(asuint(mad(-(asfloat(r8.xyzx)),asfloat(r10.yzwy),asfloat(r4.xyzx)))).xyz;
// mad r5.xyz, r0.zzzz, r5.xyzx, r15.xyzx
r5.xyz=(asuint(mad(asfloat(r0.zzzz),asfloat(r5.xyzx),asfloat(r15.xyzx)))).xyz;
// movc r4.xyz, r5.wwww, r5.xyzx, r4.xyzx
r4.xyz=(uint4((r5.wwww).x!=0u?(r5.xyzx).x:(r4.xyzx).x,(r5.wwww).y!=0u?(r5.xyzx).y:(r4.xyzx).y,(r5.wwww).z!=0u?(r5.xyzx).z:(r4.xyzx).z,(r5.wwww).w!=0u?(r5.xyzx).w:(r4.xyzx).w)).xyz;
// movc r9.xyz, r1.xxxx, r4.xyzx, r14.xyzx
r9.xyz=(uint4((r1.xxxx).x!=0u?(r4.xyzx).x:(r14.xyzx).x,(r1.xxxx).y!=0u?(r4.xyzx).y:(r14.xyzx).y,(r1.xxxx).z!=0u?(r4.xyzx).z:(r14.xyzx).z,(r1.xxxx).w!=0u?(r4.xyzx).w:(r14.xyzx).w)).xyz;
// endif
}
// mul r1.xzw, r8.xxyz, cb0[227].xxyz
r1.xzw=(asuint((asfloat(r8.xxyz))*(float4(_EmissionColor_MHY.x,_EmissionColor_MHY.x,_EmissionColor_MHY.y,_EmissionColor_MHY.z)))).xzw;
// mul r1.xzw, r1.xxzw, cb0[226].zzzz
r1.xzw=(asuint((asfloat(r1.xxzw))*(float4(_EmissionScaler,_EmissionScaler,_EmissionScaler,_EmissionScaler)))).xzw;
// mul r4.xyz, cb0[234].yzwy, cb0[234].xxxx
r4.xyz=(asuint((float4(_EmissionColor_MHY2.x,_EmissionColor_MHY2.y,_EmissionColor_MHY2.z,_EmissionColor_MHY2.x))*(float4(_EmissionScaler2,_EmissionScaler2,_EmissionScaler2,_EmissionScaler2)))).xyz;
// mul r5.xyz, cb0[239].wwww, cb0[240].xyzx
r5.xyz=(asuint((float4(_EmissionScaler3,_EmissionScaler3,_EmissionScaler3,_EmissionScaler3))*(float4(_EmissionColor_MHY3.x,_EmissionColor_MHY3.y,_EmissionColor_MHY3.z,_EmissionColor_MHY3.x)))).xyz;
// mul r6.xyz, cb0[245].wwww, cb0[246].xyzx
r6.xyz=(asuint((float4(_EmissionScaler4,_EmissionScaler4,_EmissionScaler4,_EmissionScaler4))*(float4(_EmissionColor_MHY4.x,_EmissionColor_MHY4.y,_EmissionColor_MHY4.z,_EmissionColor_MHY4.x)))).xyz;
// mul r8.xyz, cb0[251].wwww, cb0[252].xyzx
r8.xyz=(asuint((float4(_EmissionScaler5,_EmissionScaler5,_EmissionScaler5,_EmissionScaler5))*(float4(_EmissionColor_MHY5.x,_EmissionColor_MHY5.y,_EmissionColor_MHY5.z,_EmissionColor_MHY5.x)))).xyz;
// eq r0.x, r0.x, l(0x3f800000)
r0.x=(uint4((asfloat(r0.xxxx))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// mul r10.xyz, cb0[226].wwww, cb0[228].xyzx
r10.xyz=(asuint((float4(_EmissionScaler1,_EmissionScaler1,_EmissionScaler1,_EmissionScaler1))*(float4(_EmissionColor_MHY1.x,_EmissionColor_MHY1.y,_EmissionColor_MHY1.z,_EmissionColor_MHY1.x)))).xyz;
// mul r10.xyz, r1.xzwx, r10.xyzx
r10.xyz=(asuint((asfloat(r1.xzwx))*(asfloat(r10.xyzx)))).xyz;
// mul r4.xyz, r1.xzwx, r4.xyzx
r4.xyz=(asuint((asfloat(r1.xzwx))*(asfloat(r4.xyzx)))).xyz;
// mul r5.xyz, r1.xzwx, r5.xyzx
r5.xyz=(asuint((asfloat(r1.xzwx))*(asfloat(r5.xyzx)))).xyz;
// mul r6.xyz, r1.xzwx, r6.xyzx
r6.xyz=(asuint((asfloat(r1.xzwx))*(asfloat(r6.xyzx)))).xyz;
// mul r8.xyz, r1.xzwx, r8.xyzx
r8.xyz=(asuint((asfloat(r1.xzwx))*(asfloat(r8.xyzx)))).xyz;
// movc r1.xzw, r7.wwww, r8.xxyz, r1.xxzw
r1.xzw=(uint4((r7.wwww).x!=0u?(r8.xxyz).x:(r1.xxzw).x,(r7.wwww).y!=0u?(r8.xxyz).y:(r1.xxzw).y,(r7.wwww).z!=0u?(r8.xxyz).z:(r1.xxzw).z,(r7.wwww).w!=0u?(r8.xxyz).w:(r1.xxzw).w)).xzw;
// movc r1.xzw, r7.zzzz, r6.xxyz, r1.xxzw
r1.xzw=(uint4((r7.zzzz).x!=0u?(r6.xxyz).x:(r1.xxzw).x,(r7.zzzz).y!=0u?(r6.xxyz).y:(r1.xxzw).y,(r7.zzzz).z!=0u?(r6.xxyz).z:(r1.xxzw).z,(r7.zzzz).w!=0u?(r6.xxyz).w:(r1.xxzw).w)).xzw;
// movc r1.xzw, r7.yyyy, r5.xxyz, r1.xxzw
r1.xzw=(uint4((r7.yyyy).x!=0u?(r5.xxyz).x:(r1.xxzw).x,(r7.yyyy).y!=0u?(r5.xxyz).y:(r1.xxzw).y,(r7.yyyy).z!=0u?(r5.xxyz).z:(r1.xxzw).z,(r7.yyyy).w!=0u?(r5.xxyz).w:(r1.xxzw).w)).xzw;
// movc r1.xzw, r7.xxxx, r4.xxyz, r1.xxzw
r1.xzw=(uint4((r7.xxxx).x!=0u?(r4.xxyz).x:(r1.xxzw).x,(r7.xxxx).y!=0u?(r4.xxyz).y:(r1.xxzw).y,(r7.xxxx).z!=0u?(r4.xxyz).z:(r1.xxzw).z,(r7.xxxx).w!=0u?(r4.xxyz).w:(r1.xxzw).w)).xzw;
// movc r1.xzw, r0.xxxx, r10.xxyz, r1.xxzw
r1.xzw=(uint4((r0.xxxx).x!=0u?(r10.xxyz).x:(r1.xxzw).x,(r0.xxxx).y!=0u?(r10.xxyz).y:(r1.xxzw).y,(r0.xxxx).z!=0u?(r10.xxyz).z:(r1.xxzw).z,(r0.xxxx).w!=0u?(r10.xxyz).w:(r1.xxzw).w)).xzw;
// lt r0.x, r0.z, l(0x3f800000)
r0.x=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// mul r4.xyz, r0.zzzz, r3.xzwx
r4.xyz=(asuint((asfloat(r0.zzzz))*(asfloat(r3.xzwx)))).xyz;
// movc r3.xzw, r0.xxxx, r4.xxyz, r3.xxzw
r3.xzw=(uint4((r0.xxxx).x!=0u?(r4.xxyz).x:(r3.xxzw).x,(r0.xxxx).y!=0u?(r4.xxyz).y:(r3.xxzw).y,(r0.xxxx).z!=0u?(r4.xxyz).z:(r3.xxzw).z,(r0.xxxx).w!=0u?(r4.xxyz).w:(r3.xxzw).w)).xzw;
// add r4.xyz, r3.xzwx, r9.xyzx
r4.xyz=(asuint((asfloat(r3.xzwx))+(asfloat(r9.xyzx)))).xyz;
// add r1.xzw, r1.xxzw, -r4.xxyz
r1.xzw=(asuint((asfloat(r1.xxzw))+(-(asfloat(r4.xxyz))))).xzw;
// mad r1.xzw, r1.yyyy, r1.xxzw, r4.xxyz
r1.xzw=(asuint(mad(asfloat(r1.yyyy),asfloat(r1.xxzw),asfloat(r4.xxyz)))).xzw;
// movc r0.xzw, r0.wwww, r1.xxzw, r4.xxyz
r0.xzw=(uint4((r0.wwww).x!=0u?(r1.xxzw).x:(r4.xxyz).x,(r0.wwww).y!=0u?(r1.xxzw).y:(r4.xxyz).y,(r0.wwww).z!=0u?(r1.xxzw).z:(r4.xxyz).z,(r0.wwww).w!=0u?(r1.xxzw).w:(r4.xxyz).w)).xzw;
// dp3_sat r1.x, r2.xyzx, v7.xyzx
r1.x=(asuint(saturate(dot((asfloat(r2.xyzx)).xyz,(v7.xyzx).xyz).xxxx))).x;
// add r1.x, -r1.x, l(0x3f800000)
r1.x=(asuint((-(asfloat(r1.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// max r1.x, r1.x, l(0x38d1b717)
r1.x=(asuint(max(asfloat(r1.xxxx),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).x;
// log r1.x, r1.x
r1.x=(asuint(log2(asfloat(r1.xxxx)))).x;
// mul r1.x, r1.x, cb0[298].x
r1.x=(asuint((asfloat(r1.xxxx))*(float4(_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower)))).x;
// exp r1.x, r1.x
r1.x=(asuint(exp2(asfloat(r1.xxxx)))).x;
// max r2.xyz, cb0[296].xyzx, cb0[297].xyzx
r2.xyz=(asuint(max(float4(_ElementRimColor.x,_ElementRimColor.y,_ElementRimColor.z,_ElementRimColor.x),float4(_HitColor.x,_HitColor.y,_HitColor.z,_HitColor.x)))).xyz;
// mul r1.xzw, r1.xxxx, r2.xxyz
r1.xzw=(asuint((asfloat(r1.xxxx))*(asfloat(r2.xxyz)))).xzw;
// mad r2.xyz, r1.xzwx, cb0[298].yyyy, r0.xzwx
r2.xyz=(asuint(mad(asfloat(r1.xzwx),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r0.xzwx)))).xyz;
// add r0.x, -r1.y, l(0x3f800000)
r0.x=(asuint((-(asfloat(r1.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r4.y, cb0[298].z, r0.x, r1.y
r4.y=(asuint(mad(float4(_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp),asfloat(r0.xxxx),asfloat(r1.yyyy)))).y;
// mad r0.xzw, r1.xxzw, cb0[298].yyyy, r12.xxyz
r0.xzw=(asuint(mad(asfloat(r1.xxzw),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r12.xxyz)))).xzw;
// lt r1.x, l(0x3c23d70a), r4.y
r1.x=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r4.yyyy)))*0xffffffffu).x;
// max r1.y, r2.z, r2.y
r1.y=(asuint(max(asfloat(r2.zzzz),asfloat(r2.yyyy)))).y;
// max r5.w, r1.y, r2.x
r5.w=(asuint(max(asfloat(r1.yyyy),asfloat(r2.xxxx)))).w;
// lt r1.y, l(0x3f800000), r5.w
r1.y=(uint4((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))<(asfloat(r5.wwww)))*0xffffffffu).y;
// div r5.xyz, r2.xyzx, r5.wwww
r5.xyz=(asuint((asfloat(r2.xyzx))/(asfloat(r5.wwww)))).xyz;
// mov r2.w, l(0x3f800000)
r2.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r2.xyzw, r1.yyyy, r5.xyzw, r2.xyzw
r2.xyzw=(uint4((r1.yyyy).x!=0u?(r5.xyzw).x:(r2.xyzw).x,(r1.yyyy).y!=0u?(r5.xyzw).y:(r2.xyzw).y,(r1.yyyy).z!=0u?(r5.xyzw).z:(r2.xyzw).z,(r1.yyyy).w!=0u?(r5.xyzw).w:(r2.xyzw).w)).xyzw;
// mad r0.xzw, cb0[222].zzzz, r3.xxzw, r0.xxzw
r0.xzw=(asuint(mad(float4(_SpecualrInShaow,_SpecualrInShaow,_SpecualrInShaow,_SpecualrInShaow),asfloat(r3.xxzw),asfloat(r0.xxzw)))).xzw;
// ne r1.y, cb0[286].y, l(0x3f800000)
r1.y=(uint4((float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// if_nz r1.y
if((r1.yyyy).x!=0u) {
// mov_sat r1.y, cb0[286].y
r1.y=(asuint(saturate(asfloat(asuint(float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha)))))).y;
// mov r5.xyz, v8.xyzx
r5.xyz=(asuint(v8.xyzx)).xyz;
// mov r5.w, l(0x3f800000)
r5.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov r1.zw, l(0x00000000,0x00000000,0x3f800000,0x00000000)
r1.zw=(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).zw;
// loop
while(true) {
// uge r3.x, r1.w, cb0[286].x
r3.x=(uint4((r1.wwww)>=(asuint(float4(asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount)))))*0xffffffffu).x;
// breakc_nz r3.x
if((r3.xxxx).x!=0u) break;
// dp4_sat r3.x, cb0[r1.w + 278].xyzw, r5.xyzw
r3.x=(asuint(saturate(dot((mhy_CharacterMainLocalLightClipPlanes[asint(r1.w)+0].xyzw).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx))).x;
// mad r3.z, r3.x, l(0xc0000000), l(0x40400000)
r3.z=(asuint(mad(asfloat(r3.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r3.x, r3.x, r3.x
r3.x=(asuint((asfloat(r3.xxxx))*(asfloat(r3.xxxx)))).x;
// mul r3.w, r3.x, r3.z
r3.w=(asuint((asfloat(r3.xxxx))*(asfloat(r3.zzzz)))).w;
// mad r3.x, -r3.z, r3.x, l(0x3f800000)
r3.x=(asuint(mad(-(asfloat(r3.zzzz)),asfloat(r3.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r3.x, r1.y, r3.x, r3.w
r3.x=(asuint(mad(asfloat(r1.yyyy),asfloat(r3.xxxx),asfloat(r3.wwww)))).x;
// mul r1.z, r1.z, r3.x
r1.z=(asuint((asfloat(r1.zzzz))*(asfloat(r3.xxxx)))).z;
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
// movc r1.x, r1.x, l(0x3f800000), r1.z
r1.x=(uint4((r1.xxxx).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r1.zzzz).x,(r1.xxxx).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r1.zzzz).y,(r1.xxxx).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r1.zzzz).z,(r1.xxxx).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r1.zzzz).w)).x;
// add r1.yzw, -r0.xxzw, r2.xxyz
r1.yzw=(asuint((-(asfloat(r0.xxzw)))+(asfloat(r2.xxyz)))).yzw;
// mad r1.xyz, r1.xxxx, r1.yzwy, r0.xzwx
r1.xyz=(asuint(mad(asfloat(r1.xxxx),asfloat(r1.yzwy),asfloat(r0.xzwx)))).xyz;
// add r2.xyz, r0.xzwx, -r1.xyzx
r2.xyz=(asuint((asfloat(r0.xzwx))+(-(asfloat(r1.xyzx))))).xyz;
// mad r2.xyz, cb0[277].xxxx, r2.xyzx, r1.xyzx
r2.xyz=(asuint(mad(float4(mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight),asfloat(r2.xyzx),asfloat(r1.xyzx)))).xyz;
// movc r0.xzw, r3.yyyy, r2.xxyz, r0.xxzw
r0.xzw=(uint4((r3.yyyy).x!=0u?(r2.xxyz).x:(r0.xxzw).x,(r3.yyyy).y!=0u?(r2.xxyz).y:(r0.xxzw).y,(r3.yyyy).z!=0u?(r2.xxyz).z:(r0.xxzw).z,(r3.yyyy).w!=0u?(r2.xxyz).w:(r0.xxzw).w)).xzw;
// lt r1.w, l(0x00000000), cb0[299].z
r1.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_EnableEmissionBloom,_EnableEmissionBloom,_EnableEmissionBloom,_EnableEmissionBloom)))*0xffffffffu).w;
// if_nz r1.w
if((r1.wwww).x!=0u) {
// mul_sat r1.w, cb0[299].w, l(0x3d4ccccd)
r1.w=(asuint(saturate((float4(_EmissionBloomScale,_EmissionBloomScale,_EmissionBloomScale,_EmissionBloomScale))*(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu)))))).w;
// sqrt r3.w, r1.w
r3.w=(asuint(sqrt(asfloat(r1.wwww)))).w;
// mul r1.xyz, r1.xyzx, cb0[300].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))*(float4(_EmissionBloomColor.x,_EmissionBloomColor.y,_EmissionBloomColor.z,_EmissionBloomColor.x)))).xyz;
// mov r4.y, l(0x3f800000)
r4.y=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y;
// else
} else {
// mul_sat r1.w, r2.w, l(0x3d4ccccd)
r1.w=(asuint(saturate((asfloat(r2.wwww))*(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu)))))).w;
// sqrt r3.w, r1.w
r3.w=(asuint(sqrt(asfloat(r1.wwww)))).w;
// endif
}
// dp3 r1.w, r1.xyzx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r1.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).w;
// add r2.xyz, -r1.xyzx, r1.wwww
r2.xyz=(asuint((-(asfloat(r1.xyzx)))+(asfloat(r1.wwww)))).xyz;
// mad r1.xyz, cb0[39].xxxx, r2.xyzx, r1.xyzx
r1.xyz=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r2.xyzx),asfloat(r1.xyzx)))).xyz;
// dp3 r1.w, r0.xzwx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r1.w=(asuint(dot((asfloat(r0.xzwx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).w;
// add r2.xyz, -r0.xzwx, r1.wwww
r2.xyz=(asuint((-(asfloat(r0.xzwx)))+(asfloat(r1.wwww)))).xyz;
// mad r0.xzw, cb0[39].xxxx, r2.xxyz, r0.xxzw
r0.xzw=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r2.xxyz),asfloat(r0.xxzw)))).xzw;
// add r1.xyz, r1.xyzx, l(0xbf000000, 0xbf000000, 0xbf000000, 0x00000000)
r1.xyz=(asuint((asfloat(r1.xyzx))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0x00000000u))))).xyz;
// add r1.w, cb0[39].w, l(0x3f800000)
r1.w=(asuint((float4(_ContrastScale,_ContrastScale,_ContrastScale,_ContrastScale))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r3.xyz, r1.xyzx, r1.wwww, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
r3.xyz=(asuint(mad(asfloat(r1.xyzx),asfloat(r1.wwww),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// add r0.xzw, r0.xxzw, l(0xbf000000, 0x00000000, 0xbf000000, 0xbf000000)
r0.xzw=(asuint((asfloat(r0.xxzw))+(asfloat(uint4(0xbf000000u,0x00000000u,0xbf000000u,0xbf000000u))))).xzw;
// mad r4.xzw, r0.wwxz, r1.wwww, l(0x3f000000, 0x00000000, 0x3f000000, 0x3f000000)
r4.xzw=(asuint(mad(asfloat(r0.wwxz),asfloat(r1.wwww),asfloat(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x3f000000u))))).xzw;
// ftou r0.x, cb0[260].x
r0.x=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).x;
// mad o0.xyz, v7.xyzx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(v7.xyzx,asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// mul o3.x, r0.y, l(0x3b808081)
o3.x=(asuint((asfloat(r0.yyyy))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// and r0.x, r0.x, l(0x0000000f)
r0.x=((r0.xxxx)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// utof r0.x, r0.x
r0.x=(asuint(float4(r0.xxxx))).x;
// mul o5.x, r0.x, l(0x3b808081)
o5.x=(asuint((asfloat(r0.xxxx))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[205].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).x;
// mul r0.z, cb0[205].y, l(0x3b808081)
r0.z=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).z;
// eq r0.y, r0.y, l(0x41900000)
r0.y=(uint4((asfloat(r0.yyyy))==(asfloat(uint4(0x41900000u,0x41900000u,0x41900000u,0x41900000u))))*0xffffffffu).y;
// and r0.y, r0.y, l(0x3f800000)
r0.y=((r0.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).y;
// mad r0.w, -cb0[205].y, l(0x3b808081), r4.x
r0.w=(asuint(mad(-(float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID)),asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u)),asfloat(r4.xxxx)))).w;
// mad r0.y, r0.y, r0.w, r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r0.wwww),asfloat(r0.zzzz)))).y;
// movc r4.x, r0.x, r0.y, r4.x
r4.x=(uint4((r0.xxxx).x!=0u?(r0.yyyy).x:(r4.xxxx).x,(r0.xxxx).y!=0u?(r0.yyyy).y:(r4.xxxx).y,(r0.xxxx).z!=0u?(r0.yyyy).z:(r4.xxxx).z,(r0.xxxx).w!=0u?(r0.yyyy).w:(r4.xxxx).w)).x;
// and o0.w, r7.x, l(0x3eaa7efa)
o0.w=((r7.xxxx)&(uint4(0x3eaa7efau,0x3eaa7efau,0x3eaa7efau,0x3eaa7efau))).w;
// mov o1.xyzw, r3.xyzw
o1.xyzw=(r3.xyzw).xyzw;
// mov o2.xyzw, r4.zwxy
o2.xyzw=(r4.zwxy).xyzw;
// mov o4.x, r4.y
o4.x=(r4.yyyy).x;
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
SourceGBuffer SourceBody(Output input) { return SourceBodyWithSun(input,1); }
float4 SourceDeferredWithLights(SourceGBuffer g,float4 v1,float3 ray,float sourceDeviceDepth,float3 localDiffuse,float3 localSpecular) {
#if defined(UNITY_PASS_FORWARDADD)
float4 sourceMainLightPosition=_ES_LightDirection;
#else
float4 sourceMainLightPosition=_WorldSpaceLightPos0;
#endif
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
r4.y=(uint4((float4(sourceMainLightPosition.w,sourceMainLightPosition.w,sourceMainLightPosition.w,sourceMainLightPosition.w))<(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))*0xffffffffu).y;
// mad r6.xyz, -r5.xyzx, cb3[0].wwww, cb3[0].xyzx
r6.xyz=(asuint(mad(-(asfloat(r5.xyzx)),float4(sourceMainLightPosition.w,sourceMainLightPosition.w,sourceMainLightPosition.w,sourceMainLightPosition.w),float4(sourceMainLightPosition.x,sourceMainLightPosition.y,sourceMainLightPosition.z,sourceMainLightPosition.x)))).xyz;
// dp3 r4.z, r6.xyzx, r6.xyzx
r4.z=(asuint(dot((asfloat(r6.xyzx)).xyz,(asfloat(r6.xyzx)).xyz).xxxx)).z;
// rsq r4.z, r4.z
r4.z=(asuint(rsqrt(asfloat(r4.zzzz)))).z;
// mul r6.xyz, r4.zzzz, r6.xyzx
r6.xyz=(asuint((asfloat(r4.zzzz))*(asfloat(r6.xyzx)))).xyz;
// movc r4.yzw, r4.yyyy, cb3[0].xxyz, r6.xxyz
r4.yzw=(uint4((r4.yyyy).x!=0u?(asuint(float4(sourceMainLightPosition.x,sourceMainLightPosition.x,sourceMainLightPosition.y,sourceMainLightPosition.z))).x:(r6.xxyz).x,(r4.yyyy).y!=0u?(asuint(float4(sourceMainLightPosition.x,sourceMainLightPosition.x,sourceMainLightPosition.y,sourceMainLightPosition.z))).y:(r6.xxyz).y,(r4.yyyy).z!=0u?(asuint(float4(sourceMainLightPosition.x,sourceMainLightPosition.x,sourceMainLightPosition.y,sourceMainLightPosition.z))).z:(r6.xxyz).z,(r4.yyyy).w!=0u?(asuint(float4(sourceMainLightPosition.x,sourceMainLightPosition.x,sourceMainLightPosition.y,sourceMainLightPosition.z))).w:(r6.xxyz).w)).yzw;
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
r12.xyz=asuint(localDiffuse);
// mov r13.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
r13.xyz=asuint(localSpecular);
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
float4 SourceDeferred(SourceGBuffer g,float4 screen,float3 ray,float depth) {
    return SourceDeferredWithLights(g,screen,ray,depth,0,0);
}
float4 frag(Output input):SV_Target {
    SourceCameraDither(input.o0.xy,_HostCameraFade);
    SourceGBuffer g=SourceBodyWithSun(input,SourceHostBaseVisibility(input.o8.xyz,input.hostShadowScreen));
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o5.xy/input.o5.w,input.o0.xy);
    float3 sourceRay=(input.o8.xyz-_WorldSpaceCameraPos)/linear01;
    float4 color=SourceDeferred(g,sourceScreen,sourceRay,depth);
    return color;
}
Output shadowVert(Input input) {
    Output output=vert(input);
    output.o0=SourceHostShadowPosition(input.v0,input.v1.xyz);
    return output;
}
float4 depthFrag(Output input):SV_Target {
    SourceBody(input); // Keep original alpha/discard; camera fade never affects casting.
    return SourceHostShadowDepth(input.o8.xyz);
}
float4 localLightFrag(Output input):SV_Target {
    SourceCameraDither(input.o0.xy,_HostCameraFade);
#if defined(POINT) || defined(POINT_COOKIE) || defined(SPOT)
    if(_HostDynamicLighting<.5) return 0;
    SourceGBuffer g=SourceBody(input);
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o5.xy/input.o5.w,input.o0.xy);
    float3 sourceRay=(input.o8.xyz-_WorldSpaceCameraPos)/linear01;
    float3 diffuseLight,specularLight;
    uint materialId=((uint)(g.value3.x*255+.5))&0xffffff3fu;
    SourceCharacterPointResponse(normalize(g.value0.xyz*2-1),g.value2.xyz,g.value4.x,g.value1.w,
        materialId,input.o8.xyz,_LightColor0.rgb,SourceHostAttenuation(input.o8.xyz),diffuseLight,specularLight);
    float4 withLocal=SourceDeferredWithLights(g,sourceScreen,sourceRay,depth,diffuseLight,specularLight);
    float4 withoutLocal=SourceDeferred(g,sourceScreen,sourceRay,depth);
    return float4(max(withLocal.rgb-withoutLocal.rgb,0),1);
#else
    return 0;
#endif
}

SourceGBuffer bodyProbe(Output input) { return SourceBody(input); }

// Original OUTLINE pass starts here. Existing BODY declarations/functions above are unchanged.
float _DeferredLightThreshold;
float _MaxOutlineZOffset;
float _OutLineIntensity;
float _OutLineIntensity2;
float _OutLineIntensity3;
float _OutLineIntensity4;
float _OutLineIntensity5;
float _OutLineZOffset;
float4 _OutlineColor;
float3 _OutlineColor2;
float3 _OutlineColor3;
float3 _OutlineColor4;
float3 _OutlineColor5;
float _OutlineCorrectionWidth;
float _OutlineOffsetBlockBChannel;
float _OutlineVertexColorPassthrough;
float _OutlineWidth;
float3 _OutlineWidthAdjustScales;
float3 _OutlineWidthAdjustZs;
float4 mhy_CharacterOutlineNormal;
struct OutlineInput {float4 v0:POSITION0;float4 v1:COLOR0;float4 v2:TEXCOORD0;float4 v3:TEXCOORD1;float4 v4:TEXCOORD2;float4 v5:TEXCOORD3;float4 v6:NORMAL0;float4 v7:TANGENT0;};
struct OutlineOutput {float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD3;float4 o5:TEXCOORD4;float4 o6:TEXCOORD5;float4 o7:TEXCOORD6;float4 o8:TEXCOORD7;float4 o9:TEXCOORD8;};
OutlineOutput outlineVert(OutlineInput input) {
float4 v0=input.v0;
float4 v1=input.v1;
float4 v2=input.v2;
float4 v3=input.v3;
float4 v4=input.v4;
float4 v5=input.v5;
float4 v6=input.v6;
float4 v7=input.v7;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0,o6=0,o7=0,o8=0,o9=0;
// ilt r0.x, l(0x00000000), cb0[188].z
r0.x=(uint4(asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))<asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex)))))*0xffffffffu).x;
// lt r0.yz, l(0x00000000, 0x00000000, 0x3f000000, 0x00000000), cb0[186].yyxy
r0.yz=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x3f000000u,0x00000000u)))<(float4(_ToonPerspectiveEnable,_ToonPerspectiveEnable,_OutlineVertexColorPassthrough,_ToonPerspectiveEnable)))*0xffffffffu).yz;
// and r0.x, r0.y, r0.x
r0.x=((r0.yyyy)&(r0.xxxx)).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// iadd r0.x, cb0[188].z, l(0xffffffff)
r0.x=(asuint(asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex))))+asint(uint4(0xffffffffu,0xffffffffu,0xffffffffu,0xffffffffu)))).x;
// imax r0.x, r0.x, l(0x00000000)
r0.x=(asuint(max(asint(r0.xxxx),asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).x;
// imin r0.x, r0.x, l(0x00000007)
r0.x=(asuint(min(asint(r0.xxxx),asint(uint4(0x00000007u,0x00000007u,0x00000007u,0x00000007u))))).x;
// lt r0.y, l(0x00000000), cb0[187].y
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale)))*0xffffffffu).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// add r1.xyz, cb1[5].xyzx, -cb0[r0.x + 189].xyzx
r1.xyz=(asuint((float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xyzx)))).xyz;
// dp3 r0.y, r1.xyzx, r1.xyzx
r0.y=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).y;
// sqrt r0.w, r0.y
r0.w=(asuint(sqrt(asfloat(r0.yyyy)))).w;
// add r1.x, -cb0[187].z, cb0[187].w
r1.x=(asuint((-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance)))+(float4(_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance)))).x;
// add r0.w, r0.w, -cb0[187].z
r0.w=(asuint((asfloat(r0.wwww))+(-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance))))).w;
// div r1.x, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r1.x
r1.x=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r1.xxxx)))).x;
// mul_sat r0.w, r0.w, r1.x
r0.w=(asuint(saturate((asfloat(r0.wwww))*(asfloat(r1.xxxx))))).w;
// mad r1.x, r0.w, l(0xc0000000), l(0x40400000)
r1.x=(asuint(mad(asfloat(r0.wwww),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r0.w, r0.w, r0.w
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r0.wwww)))).w;
// rsq r0.y, r0.y
r0.y=(asuint(rsqrt(asfloat(r0.yyyy)))).y;
// mul r0.yw, r0.yyyw, r1.yyyx
r0.yw=(asuint((asfloat(r0.yyyw))*(asfloat(r1.yyyx)))).yw;
// mul r0.y, |r0.y|, l(0x3f8e38e4)
r0.y=(asuint((abs(asfloat(r0.yyyy)))*(asfloat(uint4(0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u))))).y;
// min r0.y, r0.y, l(0x3f800000)
r0.y=(asuint(min(asfloat(r0.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r1.x, r0.y, l(0xc0000000), l(0x40400000)
r1.x=(asuint(mad(asfloat(r0.yyyy),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r0.y, r0.y, r0.y
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r1.x
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r1.xxxx)))).y;
// add r1.x, -cb0[188].x, cb0[188].y
r1.x=(asuint((-(float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))+(float4(_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale)))).x;
// mad r0.w, r0.w, r1.x, cb0[188].x
r0.w=(asuint(mad(asfloat(r0.wwww),asfloat(r1.xxxx),float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))).w;
// add r1.x, -r0.w, l(0x3f800000)
r1.x=(asuint((-(asfloat(r0.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r0.y, r0.y, r1.x, r0.w
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r1.xxxx),asfloat(r0.wwww)))).y;
// mul r1.xy, cb4[18].ywyy, cb0[r0.x + 189].yyyy
r1.xy=(asuint((float4(unity_MatrixVP[1][1],unity_MatrixVP[3][1],unity_MatrixVP[1][1],unity_MatrixVP[1][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].yyyy))).xy;
// mad r1.xy, cb4[17].ywyy, cb0[r0.x + 189].xxxx, r1.xyxx
r1.xy=(asuint(mad(float4(unity_MatrixVP[1][0],unity_MatrixVP[3][0],unity_MatrixVP[1][0],unity_MatrixVP[1][0]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxxx,asfloat(r1.xyxx)))).xy;
// mad r1.xy, cb4[19].ywyy, cb0[r0.x + 189].zzzz, r1.xyxx
r1.xy=(asuint(mad(float4(unity_MatrixVP[1][2],unity_MatrixVP[3][2],unity_MatrixVP[1][2],unity_MatrixVP[1][2]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].zzzz,asfloat(r1.xyxx)))).xy;
// add r1.xy, r1.xyxx, cb4[20].ywyy
r1.xy=(asuint((asfloat(r1.xyxx))+(float4(unity_MatrixVP[1][3],unity_MatrixVP[3][3],unity_MatrixVP[1][3],unity_MatrixVP[1][3])))).xy;
// div r0.w, r1.x, r1.y
r0.w=(asuint((asfloat(r1.xxxx))/(asfloat(r1.yyyy)))).w;
// add r0.w, |r0.w|, l(0xbf800000)
r0.w=(asuint((abs(asfloat(r0.wwww)))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).w;
// max r0.w, r0.w, l(0x00000000)
r0.w=(asuint(max(asfloat(r0.wwww),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).w;
// mul r0.w, r0.w, l(0x3f000000)
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// min r0.w, r0.w, l(0x3f800000)
r0.w=(asuint(min(asfloat(r0.wwww),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r1.x, r0.w, l(0xc0000000), l(0x40400000)
r1.x=(asuint(mad(asfloat(r0.wwww),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r0.w, r0.w, r0.w
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r0.wwww)))).w;
// mul r0.w, r0.w, r1.x
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r1.xxxx)))).w;
// add r1.x, -r0.y, l(0x3f800000)
r1.x=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r0.y, r0.w, r1.x, r0.y
r0.y=(asuint(mad(asfloat(r0.wwww),asfloat(r1.xxxx),asfloat(r0.yyyy)))).y;
// else
} else {
// mov r0.y, cb0[186].z
r0.y=(asuint(float4(_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale))).y;
// endif
}
// lt r0.w, l(0x3a83126f), r0.y
r0.w=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))<(asfloat(r0.yyyy)))*0xffffffffu).w;
// ne r1.x, r0.y, l(0x3f800000)
r1.x=(uint4((asfloat(r0.yyyy))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// and r0.w, r0.w, r1.x
r0.w=((r0.wwww)&(r1.xxxx)).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// mul r1.xyz, v0.yyyy, cb3[1].xyzx
r1.xyz=(asuint((v0.yyyy)*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r1.xyz, cb3[0].xyzx, v0.xxxx, r1.xyzx
r1.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),v0.xxxx,asfloat(r1.xyzx)))).xyz;
// mad r1.xyz, cb3[2].xyzx, v0.zzzz, r1.xyzx
r1.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),v0.zzzz,asfloat(r1.xyzx)))).xyz;
// add r1.xyz, r1.xyzx, cb3[3].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3])))).xyz;
// mul r2.xyz, r1.yyyy, cb4[10].xyzx
r2.xyz=(asuint((asfloat(r1.yyyy))*(float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[0][1])))).xyz;
// mad r2.xyz, cb4[9].xyzx, r1.xxxx, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[0][0]),asfloat(r1.xxxx),asfloat(r2.xyzx)))).xyz;
// mad r2.xyz, cb4[11].xyzx, r1.zzzz, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[0][2]),asfloat(r1.zzzz),asfloat(r2.xyzx)))).xyz;
// add r2.xyz, r2.xyzx, cb4[12].xyzx
r2.xyz=(asuint((asfloat(r2.xyzx))+(float4(unity_MatrixV[0][3],unity_MatrixV[1][3],unity_MatrixV[2][3],unity_MatrixV[0][3])))).xyz;
// mul r0.w, cb4[10].z, cb0[r0.x + 189].y
r0.w=(asuint((float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].yyyy))).w;
// mad r0.w, cb4[9].z, cb0[r0.x + 189].x, r0.w
r0.w=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxxx,asfloat(r0.wwww)))).w;
// mad r0.w, cb4[11].z, cb0[r0.x + 189].z, r0.w
r0.w=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].zzzz,asfloat(r0.wwww)))).w;
// add r0.w, r0.w, cb4[12].z
r0.w=(asuint((asfloat(r0.wwww))+(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3])))).w;
// add r1.w, -r0.w, r2.z
r1.w=(asuint((-(asfloat(r0.wwww)))+(asfloat(r2.zzzz)))).w;
// add r2.z, cb0[186].w, -cb0[187].x
r2.z=(asuint((float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius))+(-(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth))))).z;
// add r2.w, cb0[186].w, cb0[187].x
r2.w=(asuint((float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius))+(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth)))).w;
// add r3.xyz, r1.xyzx, -cb0[r0.x + 189].xyzx
r3.xyz=(asuint((asfloat(r1.xyzx))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xyzx)))).xyz;
// dp3 r0.x, r3.xyzx, r3.xyzx
r0.x=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).x;
// sqrt r0.x, r0.x
r0.x=(asuint(sqrt(asfloat(r0.xxxx)))).x;
// add r2.w, -r2.z, r2.w
r2.w=(asuint((-(asfloat(r2.zzzz)))+(asfloat(r2.wwww)))).w;
// add r0.x, -r2.z, r0.x
r0.x=(asuint((-(asfloat(r2.zzzz)))+(asfloat(r0.xxxx)))).x;
// div r2.z, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r2.w
r2.z=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r2.wwww)))).z;
// mul_sat r0.x, r0.x, r2.z
r0.x=(asuint(saturate((asfloat(r0.xxxx))*(asfloat(r2.zzzz))))).x;
// mad r2.z, r0.x, l(0xc0000000), l(0x40400000)
r2.z=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r0.x, r0.x, r0.x
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r0.xxxx)))).x;
// mul r0.x, r0.x, r2.z
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r2.zzzz)))).x;
// add r2.z, -r0.y, l(0x3f800000)
r2.z=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// mad r0.x, r0.x, r2.z, r0.y
r0.x=(asuint(mad(asfloat(r0.xxxx),asfloat(r2.zzzz),asfloat(r0.yyyy)))).x;
// mad r0.x, r1.w, r0.x, r0.w
r0.x=(asuint(mad(asfloat(r1.wwww),asfloat(r0.xxxx),asfloat(r0.wwww)))).x;
// mul r2.yzw, r2.yyyy, cb4[14].xxyz
r2.yzw=(asuint((asfloat(r2.yyyy))*(float4(unity_MatrixInvV[0][1],unity_MatrixInvV[0][1],unity_MatrixInvV[1][1],unity_MatrixInvV[2][1])))).yzw;
// mad r2.xyz, cb4[13].xyzx, r2.xxxx, r2.yzwy
r2.xyz=(asuint(mad(float4(unity_MatrixInvV[0][0],unity_MatrixInvV[1][0],unity_MatrixInvV[2][0],unity_MatrixInvV[0][0]),asfloat(r2.xxxx),asfloat(r2.yzwy)))).xyz;
// mad r0.xyw, cb4[15].xyxz, r0.xxxx, r2.xyxz
r0.xyw=(asuint(mad(float4(unity_MatrixInvV[0][2],unity_MatrixInvV[1][2],unity_MatrixInvV[0][2],unity_MatrixInvV[2][2]),asfloat(r0.xxxx),asfloat(r2.xyxz)))).xyw;
// add r0.xyw, r0.xyxw, cb4[16].xyxz
r0.xyw=(asuint((asfloat(r0.xyxw))+(float4(unity_MatrixInvV[0][3],unity_MatrixInvV[1][3],unity_MatrixInvV[0][3],unity_MatrixInvV[2][3])))).xyw;
// add r0.xyw, r0.xyxw, -cb1[5].xyxz
r0.xyw=(asuint((asfloat(r0.xyxw))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z))))).xyw;
// dp3 r1.w, r0.xywx, r0.xywx
r1.w=(asuint(dot((asfloat(r0.xywx)).xyz,(asfloat(r0.xywx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r0.xyw, r0.xyxw, r1.wwww
r0.xyw=(asuint((asfloat(r0.xyxw))*(asfloat(r1.wwww)))).xyw;
// add r1.xyz, r1.xyzx, -cb1[5].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r1.x, r1.xyzx, r0.xywx
r1.x=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r0.xywx)).xyz).xxxx)).x;
// mad r0.xyw, r1.xxxx, r0.xyxw, cb1[5].xyxz
r0.xyw=(asuint(mad(asfloat(r1.xxxx),asfloat(r0.xyxw),float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))).xyw;
// mul r1.xyz, r0.yyyy, cb3[5].xyzx
r1.xyz=(asuint((asfloat(r0.yyyy))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])))).xyz;
// mad r1.xyz, cb3[4].xyzx, r0.xxxx, r1.xyzx
r1.xyz=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0]),asfloat(r0.xxxx),asfloat(r1.xyzx)))).xyz;
// mad r0.xyw, cb3[6].xyxz, r0.wwww, r1.xyxz
r0.xyw=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[0][2],unity_WorldToObject[2][2]),asfloat(r0.wwww),asfloat(r1.xyxz)))).xyw;
// add r1.xyz, r0.xywx, cb3[7].xyzx
r1.xyz=(asuint((asfloat(r0.xywx))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3],unity_WorldToObject[0][3])))).xyz;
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
// mul r0.xyw, r1.yyyy, cb3[1].xyxz
r0.xyw=(asuint((asfloat(r1.yyyy))*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[2][1])))).xyw;
// mad r0.xyw, cb3[0].xyxz, r1.xxxx, r0.xyxw
r0.xyw=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[2][0]),asfloat(r1.xxxx),asfloat(r0.xyxw)))).xyw;
// mad r0.xyw, cb3[2].xyxz, r1.zzzz, r0.xyxw
r0.xyw=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[2][2]),asfloat(r1.zzzz),asfloat(r0.xyxw)))).xyw;
// add r0.xyw, r0.xyxw, cb3[3].xyxz
r0.xyw=(asuint((asfloat(r0.xyxw))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// add r2.xyz, -r0.xywx, cb1[5].xyzx
r2.xyz=(asuint((-(asfloat(r0.xywx)))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// dp3 r2.w, r2.xyzx, r2.xyzx
r2.w=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).w;
// rsq r2.w, r2.w
r2.w=(asuint(rsqrt(asfloat(r2.wwww)))).w;
// mul o4.xyz, r2.wwww, r2.xyzx
o4.xyz=(asuint((asfloat(r2.wwww))*(asfloat(r2.xyzx)))).xyz;
// dp3 r3.x, v6.xyzx, cb3[4].xyzx
r3.x=(asuint(dot((v6.xyzx).xyz,(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0])).xyz).xxxx)).x;
// dp3 r3.y, v6.xyzx, cb3[5].xyzx
r3.y=(asuint(dot((v6.xyzx).xyz,(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])).xyz).xxxx)).y;
// dp3 r3.z, v6.xyzx, cb3[6].xyzx
r3.z=(asuint(dot((v6.xyzx).xyz,(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2])).xyz).xxxx)).z;
// dp3 r2.w, r3.xyzx, r3.xyzx
r2.w=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).w;
// rsq r2.w, r2.w
r2.w=(asuint(rsqrt(asfloat(r2.wwww)))).w;
// mul r3.xyz, r2.wwww, r3.xyzx
r3.xyz=(asuint((asfloat(r2.wwww))*(asfloat(r3.xyzx)))).xyz;
// mul r4.xyzw, r1.yyyy, cb3[1].xyzw
r4.xyzw=(asuint((asfloat(r1.yyyy))*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])))).xyzw;
// mad r4.xyzw, cb3[0].xyzw, r1.xxxx, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0]),asfloat(r1.xxxx),asfloat(r4.xyzw)))).xyzw;
// mad r4.xyzw, cb3[2].xyzw, r1.zzzz, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2]),asfloat(r1.zzzz),asfloat(r4.xyzw)))).xyzw;
// add r4.xyzw, r4.xyzw, cb3[3].xyzw
r4.xyzw=(asuint((asfloat(r4.xyzw))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])))).xyzw;
// mul r2.w, r4.y, cb4[10].z
r2.w=(asuint((asfloat(r4.yyyy))*(float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1])))).w;
// mad r2.w, cb4[9].z, r4.x, r2.w
r2.w=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),asfloat(r4.xxxx),asfloat(r2.wwww)))).w;
// mad r2.w, cb4[11].z, r4.z, r2.w
r2.w=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),asfloat(r4.zzzz),asfloat(r2.wwww)))).w;
// mad r2.w, cb4[12].z, r4.w, r2.w
r2.w=(asuint(mad(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3]),asfloat(r4.wwww),asfloat(r2.wwww)))).w;
// mov o4.w, -r2.w
o4.w=((r2.wwww^0x80000000u)).w;
// add r4.xyw, -cb1[5].xyxz, cb3[3].xyxz
r4.xyw=(asuint((-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// mov r5.x, cb3[0].x
r5.x=(asuint(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0]))).x;
// mov r5.y, cb3[1].x
r5.y=(asuint(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1]))).y;
// mov r5.z, cb3[2].x
r5.z=(asuint(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2]))).z;
// mov r5.w, r4.x
r5.w=(r4.xxxx).w;
// mov r1.w, l(0x3f800000)
r1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// dp4 r5.x, r5.xyzw, r1.xyzw
r5.x=(asuint(dot((asfloat(r5.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).x;
// mov r6.x, cb3[0].y
r6.x=(asuint(float4(unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0]))).x;
// mov r6.y, cb3[1].y
r6.y=(asuint(float4(unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1]))).y;
// mov r6.z, cb3[2].y
r6.z=(asuint(float4(unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2]))).z;
// mov r6.w, r4.y
r6.w=(r4.yyyy).w;
// dp4 r5.y, r6.xyzw, r1.xyzw
r5.y=(asuint(dot((asfloat(r6.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).y;
// mov r4.x, cb3[0].z
r4.x=(asuint(float4(unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0]))).x;
// mov r4.y, cb3[1].z
r4.y=(asuint(float4(unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1]))).y;
// mov r4.z, cb3[2].z
r4.z=(asuint(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2]))).z;
// dp4 r5.z, r4.xyzw, r1.xyzw
r5.z=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).z;
// mov r4.x, cb3[0].w
r4.x=(asuint(float4(unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0]))).x;
// mov r4.y, cb3[1].w
r4.y=(asuint(float4(unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1]))).y;
// mov r4.z, cb3[2].w
r4.z=(asuint(float4(unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2]))).z;
// mov r4.w, cb3[3].w
r4.w=(asuint(float4(unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3]))).w;
// dp4 r5.w, r4.xyzw, r1.xyzw
r5.w=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).w;
// if_nz r0.z
if((r0.zzzz).x!=0u) {
// mov o1.xyzw, v1.xyzw
o1.xyzw=(asuint(v1.xyzw)).xyzw;
// else
} else {
// mov o1.xyz, cb0[185].xyzx
o1.xyz=(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).xyz;
// mov o1.w, l(0x3f800000)
o1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// endif
}
// lt r0.z, l(0x3f000000), cb0[244].w
r0.z=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOutlineNormal.w,mhy_CharacterOutlineNormal.w,mhy_CharacterOutlineNormal.w,mhy_CharacterOutlineNormal.w)))*0xffffffffu).z;
// dp3 r4.x, r1.xyzx, cb3[4].xyzx
r4.x=(asuint(dot((asfloat(r1.xyzx)).xyz,(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0])).xyz).xxxx)).x;
// dp3 r4.y, r1.xyzx, cb3[5].xyzx
r4.y=(asuint(dot((asfloat(r1.xyzx)).xyz,(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])).xyz).xxxx)).y;
// dp3 r4.z, r1.xyzx, cb3[6].xyzx
r4.z=(asuint(dot((asfloat(r1.xyzx)).xyz,(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2])).xyz).xxxx)).z;
// dp3 r1.x, r4.xyzx, r4.xyzx
r1.x=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).x;
// rsq r1.x, r1.x
r1.x=(asuint(rsqrt(asfloat(r1.xxxx)))).x;
// mul r1.xyz, r1.xxxx, r4.xyzx
r1.xyz=(asuint((asfloat(r1.xxxx))*(asfloat(r4.xyzx)))).xyz;
// and o2.xyz, r0.zzzz, r1.xyzx
o2.xyz=((r0.zzzz)&(r1.xyzx)).xyz;
// mov r1.x, cb4[9].x
r1.x=(asuint(float4(unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[0][0]))).x;
// mov r1.y, cb4[10].x
r1.y=(asuint(float4(unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1]))).y;
// mov r1.z, cb4[11].x
r1.z=(asuint(float4(unity_MatrixV[0][2],unity_MatrixV[0][2],unity_MatrixV[0][2],unity_MatrixV[0][2]))).z;
// dp3 r1.x, r1.xyzx, r5.xyzx
r1.x=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r5.xyzx)).xyz).xxxx)).x;
// mov r4.x, cb4[9].y
r4.x=(asuint(float4(unity_MatrixV[1][0],unity_MatrixV[1][0],unity_MatrixV[1][0],unity_MatrixV[1][0]))).x;
// mov r4.y, cb4[10].y
r4.y=(asuint(float4(unity_MatrixV[1][1],unity_MatrixV[1][1],unity_MatrixV[1][1],unity_MatrixV[1][1]))).y;
// mov r4.z, cb4[11].y
r4.z=(asuint(float4(unity_MatrixV[1][2],unity_MatrixV[1][2],unity_MatrixV[1][2],unity_MatrixV[1][2]))).z;
// dp3 r1.y, r4.xyzx, r5.xyzx
r1.y=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r5.xyzx)).xyz).xxxx)).y;
// mov r4.x, cb4[9].z
r4.x=(asuint(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]))).x;
// mov r4.y, cb4[10].z
r4.y=(asuint(float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))).y;
// mov r4.z, cb4[11].z
r4.z=(asuint(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]))).z;
// dp3 r1.z, r4.xyzx, r5.xyzx
r1.z=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r5.xyzx)).xyz).xxxx)).z;
// mov r4.x, cb4[9].w
r4.x=(asuint(float4(unity_MatrixV[3][0],unity_MatrixV[3][0],unity_MatrixV[3][0],unity_MatrixV[3][0]))).x;
// mov r4.y, cb4[10].w
r4.y=(asuint(float4(unity_MatrixV[3][1],unity_MatrixV[3][1],unity_MatrixV[3][1],unity_MatrixV[3][1]))).y;
// mov r4.z, cb4[11].w
r4.z=(asuint(float4(unity_MatrixV[3][2],unity_MatrixV[3][2],unity_MatrixV[3][2],unity_MatrixV[3][2]))).z;
// mov r4.w, cb4[12].w
r4.w=(asuint(float4(unity_MatrixV[3][3],unity_MatrixV[3][3],unity_MatrixV[3][3],unity_MatrixV[3][3]))).w;
// dp4 r0.z, r4.xyzw, r5.xyzw
r0.z=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx)).z;
// mul r4.xyz, v7.yyyy, cb3[1].xyzx
r4.xyz=(asuint((v7.yyyy)*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r4.xyz, cb3[0].xyzx, v7.xxxx, r4.xyzx
r4.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),v7.xxxx,asfloat(r4.xyzx)))).xyz;
// mad r4.xyz, cb3[2].xyzx, v7.zzzz, r4.xyzx
r4.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),v7.zzzz,asfloat(r4.xyzx)))).xyz;
// mul r4.yw, r4.yyyy, cb4[10].xxxy
r4.yw=(asuint((asfloat(r4.yyyy))*(float4(unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[1][1])))).yw;
// mad r4.xy, cb4[9].xyxx, r4.xxxx, r4.ywyy
r4.xy=(asuint(mad(float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[0][0],unity_MatrixV[0][0]),asfloat(r4.xxxx),asfloat(r4.ywyy)))).xy;
// mad r4.xy, cb4[11].xyxx, r4.zzzz, r4.xyxx
r4.xy=(asuint(mad(float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[0][2],unity_MatrixV[0][2]),asfloat(r4.zzzz),asfloat(r4.xyxx)))).xy;
// mov r4.z, l(0x3c23d70a)
r4.z=(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)).z;
// dp3 r1.w, r4.xyzx, r4.xyzx
r1.w=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r4.xy, r1.wwww, r4.xyxx
r4.xy=(asuint((asfloat(r1.wwww))*(asfloat(r4.xyxx)))).xy;
// div r1.w, l(0x401a7efa), cb2[7].y
r1.w=(asuint((asfloat(uint4(0x401a7efau,0x401a7efau,0x401a7efau,0x401a7efau)))/(float4(unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1])))).w;
// mul r2.w, r1.w, -r1.z
r2.w=(asuint((asfloat(r1.wwww))*(-(asfloat(r1.zzzz))))).w;
// lt r2.w, r2.w, cb0[208].y
r2.w=(uint4((asfloat(r2.wwww))<(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y)))*0xffffffffu).w;
// movc r6.xy, r2.wwww, cb0[208].xyxx, cb0[208].yzyy
r6.xy=(uint4((r2.wwww).x!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).x:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).x,(r2.wwww).y!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).y:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).y,(r2.wwww).z!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).z:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).z,(r2.wwww).w!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).w:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).w)).xy;
// movc r6.zw, r2.wwww, cb0[209].xxxy, cb0[209].yyyz
r6.zw=(uint4((r2.wwww).x!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).x:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).x,(r2.wwww).y!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).y:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).y,(r2.wwww).z!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).z:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).z,(r2.wwww).w!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).w:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).w)).zw;
// mad r1.w, -r1.z, r1.w, -r6.x
r1.w=(asuint(mad(-(asfloat(r1.zzzz)),asfloat(r1.wwww),-(asfloat(r6.xxxx))))).w;
// add r4.zw, -r6.xxxz, r6.yyyw
r4.zw=(asuint((-(asfloat(r6.xxxz)))+(asfloat(r6.yyyw)))).zw;
// max r2.w, r4.z, l(0x3a83126f)
r2.w=(asuint(max(asfloat(r4.zzzz),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).w;
// div_sat r1.w, r1.w, r2.w
r1.w=(asuint(saturate((asfloat(r1.wwww))/(asfloat(r2.wwww))))).w;
// mad r1.w, r1.w, r4.w, r6.z
r1.w=(asuint(mad(asfloat(r1.wwww),asfloat(r4.wwww),asfloat(r6.zzzz)))).w;
// mul r2.w, cb0[207].x, cb0[240].w
r2.w=(asuint((float4(_OutlineWidth,_OutlineWidth,_OutlineWidth,_OutlineWidth))*(float4(_OutlineCorrectionWidth,_OutlineCorrectionWidth,_OutlineCorrectionWidth,_OutlineCorrectionWidth)))).w;
// mul r1.w, r1.w, r2.w
r1.w=(asuint((asfloat(r1.wwww))*(asfloat(r2.wwww)))).w;
// mul r1.w, r1.w, v1.w
r1.w=(asuint((asfloat(r1.wwww))*(v1.wwww))).w;
// mul r1.w, r1.w, l(0x3ed4189a)
r1.w=(asuint((asfloat(r1.wwww))*(asfloat(uint4(0x3ed4189au,0x3ed4189au,0x3ed4189au,0x3ed4189au))))).w;
// dp3 r2.w, r1.xyzx, r1.xyzx
r2.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// rsq r2.w, r2.w
r2.w=(asuint(rsqrt(asfloat(r2.wwww)))).w;
// mul r6.xyz, r1.xyzx, r2.wwww
r6.xyz=(asuint((asfloat(r1.xyzx))*(asfloat(r2.wwww)))).xyz;
// mul r6.xyz, r6.xyzx, cb0[207].yyyy
r6.xyz=(asuint((asfloat(r6.xyzx))*(float4(_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset)))).xyz;
// mul r6.xyz, r6.xyzx, l(0x3c23d70a, 0x3c23d70a, 0x3c23d70a, 0x00000000)
r6.xyz=(asuint((asfloat(r6.xyzx))*(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x00000000u))))).xyz;
// lt r2.w, cb0[207].z, l(0x3f000000)
r2.w=(uint4((float4(_OutlineOffsetBlockBChannel,_OutlineOffsetBlockBChannel,_OutlineOffsetBlockBChannel,_OutlineOffsetBlockBChannel))<(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))*0xffffffffu).w;
// add r3.w, v1.z, l(0xbf000000)
r3.w=(asuint((v1.zzzz)+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).w;
// movc r2.w, r2.w, r3.w, l(0x3f800000)
r2.w=(uint4((r2.wwww).x!=0u?(r3.wwww).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r2.wwww).y!=0u?(r3.wwww).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r2.wwww).z!=0u?(r3.wwww).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r2.wwww).w!=0u?(r3.wwww).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// mad r1.xyz, r6.xyzx, r2.wwww, r1.xyzx
r1.xyz=(asuint(mad(asfloat(r6.xyzx),asfloat(r2.wwww),asfloat(r1.xyzx)))).xyz;
// mad r1.xy, r4.xyxx, r1.wwww, r1.xyxx
r1.xy=(asuint(mad(asfloat(r4.xyxx),asfloat(r1.wwww),asfloat(r1.xyxx)))).xy;
// mul r4.xyzw, r1.yyyy, cb4[6].xyzw
r4.xyzw=(asuint((asfloat(r1.yyyy))*(float4(UNITY_MATRIX_P[0][1],UNITY_MATRIX_P[1][1],UNITY_MATRIX_P[2][1],UNITY_MATRIX_P[3][1])))).xyzw;
// mad r4.xyzw, cb4[5].xyzw, r1.xxxx, r4.xyzw
r4.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][0],UNITY_MATRIX_P[1][0],UNITY_MATRIX_P[2][0],UNITY_MATRIX_P[3][0]),asfloat(r1.xxxx),asfloat(r4.xyzw)))).xyzw;
// mad r1.xyzw, cb4[7].xyzw, r1.zzzz, r4.xyzw
r1.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][2],UNITY_MATRIX_P[1][2],UNITY_MATRIX_P[2][2],UNITY_MATRIX_P[3][2]),asfloat(r1.zzzz),asfloat(r4.xyzw)))).xyzw;
// mad r1.xyzw, cb4[8].xywz, r0.zzzz, r1.xywz
r1.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][3],UNITY_MATRIX_P[1][3],UNITY_MATRIX_P[3][3],UNITY_MATRIX_P[2][3]),asfloat(r0.zzzz),asfloat(r1.xywz)))).xyzw;
// dp3 r0.z, r2.xyzx, r3.xyzx
r0.z=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).z;
// lt r0.z, r0.z, l(0x00000000)
r0.z=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).z;
// and r0.z, r0.z, cb0[31].x
r0.z=((r0.zzzz)&(asuint(float4(_OutLineZOffset,_OutLineZOffset,_OutLineZOffset,_OutLineZOffset)))).z;
// add o0.z, -r0.z, r1.w
o0.z=(asuint((-(asfloat(r0.zzzz)))+(asfloat(r1.wwww)))).z;
// ne r0.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[219].y
r0.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).z;
// lt r1.w, cb0[219].z, l(0x3f733333)
r1.w=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).w;
// and r1.w, r0.z, r1.w
r1.w=((r0.zzzz)&(r1.wwww)).w;
// mul r2.x, cb0[242].w, cb1[6].x
r2.x=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).x;
// mul r4.x, r1.z, cb0[242].z
r4.x=(asuint((asfloat(r1.zzzz))*(float4(_mhyJittered.z,_mhyJittered.z,_mhyJittered.z,_mhyJittered.z)))).x;
// mul r4.y, r1.z, r2.x
r4.y=(asuint((asfloat(r1.zzzz))*(asfloat(r2.xxxx)))).y;
// mad r2.xy, r4.xyxx, l(0x40000000, 0x40000000, 0x00000000, 0x00000000), r1.xyxx
r2.xy=(asuint(mad(asfloat(r4.xyxx),asfloat(uint4(0x40000000u,0x40000000u,0x00000000u,0x00000000u)),asfloat(r1.xyxx)))).xy;
// movc r1.xy, r1.wwww, r2.xyxx, r1.xyxx
r1.xy=(uint4((r1.wwww).x!=0u?(r2.xyxx).x:(r1.xyxx).x,(r1.wwww).y!=0u?(r2.xyxx).y:(r1.xyxx).y,(r1.wwww).z!=0u?(r2.xyxx).z:(r1.xyxx).z,(r1.wwww).w!=0u?(r2.xyxx).w:(r1.xyxx).w)).xy;
// if_nz r0.z
if((r0.zzzz).x!=0u) {
// mov r2.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r2.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r2.y, cb1[6].x
r2.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r2.xyz, r1.xyzx, r2.xyzx
r2.xyz=(asuint((asfloat(r1.xyzx))*(asfloat(r2.xyzx)))).xyz;
// mul r2.w, r2.y, l(0x3f000000)
r2.w=(asuint((asfloat(r2.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add o3.xy, r2.zzzz, r2.xwxx
o3.xy=(asuint((asfloat(r2.zzzz))+(asfloat(r2.xwxx)))).xy;
// mov o3.z, cb0[219].z
o3.z=(asuint(float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))).z;
// mov o3.w, r1.z
o3.w=(r1.zzzz).w;
// else
} else {
// mul r2.xyzw, r5.yyyy, cb4[22].xyzw
r2.xyzw=(asuint((asfloat(r5.yyyy))*(float4(unity_MatrixVPZero[0][1],unity_MatrixVPZero[1][1],unity_MatrixVPZero[2][1],unity_MatrixVPZero[3][1])))).xyzw;
// mad r2.xyzw, cb4[21].xyzw, r5.xxxx, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][0],unity_MatrixVPZero[1][0],unity_MatrixVPZero[2][0],unity_MatrixVPZero[3][0]),asfloat(r5.xxxx),asfloat(r2.xyzw)))).xyzw;
// mad r2.xyzw, cb4[23].xyzw, r5.zzzz, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][2],unity_MatrixVPZero[1][2],unity_MatrixVPZero[2][2],unity_MatrixVPZero[3][2]),asfloat(r5.zzzz),asfloat(r2.xyzw)))).xyzw;
// mad r2.xyzw, cb4[24].xyzw, r5.wwww, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][3],unity_MatrixVPZero[1][3],unity_MatrixVPZero[2][3],unity_MatrixVPZero[3][3]),asfloat(r5.wwww),asfloat(r2.xyzw)))).xyzw;
// mov r4.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r4.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r4.y, cb1[6].x
r4.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r4.xyz, r2.xywx, r4.xyzx
r4.xyz=(asuint((asfloat(r2.xywx))*(asfloat(r4.xyzx)))).xyz;
// mul r4.w, r4.y, l(0x3f000000)
r4.w=(asuint((asfloat(r4.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add o3.xy, r4.zzzz, r4.xwxx
o3.xy=(asuint((asfloat(r4.zzzz))+(asfloat(r4.xwxx)))).xy;
// mov o3.zw, r2.zzzw
o3.zw=(r2.zzzw).zw;
// endif
}
// mov o0.xyw, r1.xyxz
o0.xyw=(r1.xyxz).xyw;
// mov o5.xyz, r3.xyzx
o5.xyz=(r3.xyzx).xyz;
// mov o5.w, l(0x3f800000)
o5.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov o6.xy, v2.xyxx
o6.xy=(asuint(v2.xyxx)).xy;
// mov o6.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o6.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o7.xy, v3.xyxx
o7.xy=(asuint(v3.xyxx)).xy;
// mov o7.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o7.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o8.xy, v4.xyxx
o8.xy=(asuint(v4.xyxx)).xy;
// mov o8.zw, v5.xxxy
o8.zw=(asuint(v5.xxxy)).zw;
// mov o9.xyz, r0.xywx
o9.xyz=(r0.xywx).xyz;
// mov o9.w, l(0x00000000)
o9.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// ret
OutlineOutput output;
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
return output;
}
SourceGBuffer SourceOutlineBody(OutlineOutput input) {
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
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// lt r0.x, l(0x3f000000), cb0[244].w
r0.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOutlineNormal.w,mhy_CharacterOutlineNormal.w,mhy_CharacterOutlineNormal.w,mhy_CharacterOutlineNormal.w)))*0xffffffffu).x;
// add r0.yzw, v2.xxyz, cb0[244].xxyz
r0.yzw=(asuint((v2.xxyz)+(float4(mhy_CharacterOutlineNormal.x,mhy_CharacterOutlineNormal.x,mhy_CharacterOutlineNormal.y,mhy_CharacterOutlineNormal.z)))).yzw;
// and r0.xyz, r0.yzwy, r0.xxxx
r0.xyz=((r0.yzwy)&(r0.xxxx)).xyz;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[219].y
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// lt r0.w, cb0[219].z, l(0x3f733333)
r0.w=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// div r1.xy, v3.yxyy, v3.wwww
r1.xy=(asuint((v3.yxyy)/(v3.wwww))).xy;
// mul r1.xy, r1.xyxx, cb1[7].yxyy
r1.xy=(asuint((asfloat(r1.xyxx))*(float4(_ScreenParams.y,_ScreenParams.x,_ScreenParams.y,_ScreenParams.y)))).xy;
// mul r1.xy, r1.xyxx, l(0x3e800000, 0x3e800000, 0x00000000, 0x00000000)
r1.xy=(asuint((asfloat(r1.xyxx))*(asfloat(uint4(0x3e800000u,0x3e800000u,0x00000000u,0x00000000u))))).xy;
// ge r1.zw, r1.xxxy, -r1.xxxy
r1.zw=(uint4((asfloat(r1.xxxy))>=(-(asfloat(r1.xxxy))))*0xffffffffu).zw;
// frc r1.xy, |r1.xyxx|
r1.xy=(asuint(frac(abs(asfloat(r1.xyxx))))).xy;
// movc r1.xy, r1.zwzz, r1.xyxx, -r1.xyxx
r1.xy=(uint4((r1.zwzz).x!=0u?(r1.xyxx).x:((r1.xyxx^0x80000000u)).x,(r1.zwzz).y!=0u?(r1.xyxx).y:((r1.xyxx^0x80000000u)).y,(r1.zwzz).z!=0u?(r1.xyxx).z:((r1.xyxx^0x80000000u)).z,(r1.zwzz).w!=0u?(r1.xyxx).w:((r1.xyxx^0x80000000u)).w)).xy;
// mul r1.xy, r1.xyxx, l(0x40800000, 0x40800000, 0x00000000, 0x00000000)
r1.xy=(asuint((asfloat(r1.xyxx))*(asfloat(uint4(0x40800000u,0x40800000u,0x00000000u,0x00000000u))))).xy;
// ftou r1.xy, r1.xyxx
r1.xy=(uint4(asfloat(r1.xyxx))).xy;
// dp4 r2.x, cb0[17].xyzw, icb[r1.y + 0].xyzw
r2.x=(asuint(dot((float4(_DITHERMATRIX[0][0],_DITHERMATRIX[1][0],_DITHERMATRIX[2][0],_DITHERMATRIX[3][0])).xyzw,(NativeIdentity[r1.y+0].xyzw).xyzw).xxxx)).x;
// dp4 r2.y, cb0[18].xyzw, icb[r1.y + 0].xyzw
r2.y=(asuint(dot((float4(_DITHERMATRIX[0][1],_DITHERMATRIX[1][1],_DITHERMATRIX[2][1],_DITHERMATRIX[3][1])).xyzw,(NativeIdentity[r1.y+0].xyzw).xyzw).xxxx)).y;
// dp4 r2.z, cb0[19].xyzw, icb[r1.y + 0].xyzw
r2.z=(asuint(dot((float4(_DITHERMATRIX[0][2],_DITHERMATRIX[1][2],_DITHERMATRIX[2][2],_DITHERMATRIX[3][2])).xyzw,(NativeIdentity[r1.y+0].xyzw).xyzw).xxxx)).z;
// dp4 r2.w, cb0[20].xyzw, icb[r1.y + 0].xyzw
r2.w=(asuint(dot((float4(_DITHERMATRIX[0][3],_DITHERMATRIX[1][3],_DITHERMATRIX[2][3],_DITHERMATRIX[3][3])).xyzw,(NativeIdentity[r1.y+0].xyzw).xyzw).xxxx)).w;
// dp4 r0.w, r2.xyzw, icb[r1.x + 0].xyzw
r0.w=(asuint(dot((asfloat(r2.xyzw)).xyzw,(NativeIdentity[r1.x+0].xyzw).xyzw).xxxx)).w;
// mad r0.w, cb0[219].z, l(0x41880000), -r0.w
r0.w=(asuint(mad(float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha),asfloat(uint4(0x41880000u,0x41880000u,0x41880000u,0x41880000u)),-(asfloat(r0.wwww))))).w;
// add r0.w, r0.w, l(0xbc23d70a)
r0.w=(asuint((asfloat(r0.wwww))+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).w;
// lt r0.w, r0.w, l(0x00000000)
r0.w=(uint4((asfloat(r0.wwww))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// discard_nz r0.w
if((r0.wwww).x!=0u) discard;
// endif
}
// endif
}
// lt r1.xy, l(0x3f000000, 0x00000000, 0x00000000, 0x00000000), cb0[24].wzww
r1.xy=(uint4((asfloat(uint4(0x3f000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_UseNPCMultiEye,_EnableEyeMaskDraw,_UseNPCMultiEye,_UseNPCMultiEye)))*0xffffffffu).xy;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// ge r0.w, v7.x, l(0x00000000)
r0.w=(uint4((v7.xxxx)>=(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// round_ni r1.x, v7.x
r1.x=(asuint(floor(v7.xxxx))).x;
// add r1.x, -r1.x, l(0xbf800000)
r1.x=(asuint((-(asfloat(r1.xxxx)))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).x;
// add r1.z, cb0[25].x, l(0x3f000000)
r1.z=(asuint((float4(_NPCMultiEyeSize,_NPCMultiEyeSize,_NPCMultiEyeSize,_NPCMultiEyeSize))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// round_ni r1.z, r1.z
r1.z=(asuint(floor(asfloat(r1.zzzz)))).z;
// add r1.x, -r1.z, r1.x
r1.x=(asuint((-(asfloat(r1.zzzz)))+(asfloat(r1.xxxx)))).x;
// ge r1.x, l(0x3dcccccd), |r1.x|
r1.x=(uint4((asfloat(uint4(0x3dcccccdu,0x3dcccccdu,0x3dcccccdu,0x3dcccccdu)))>=(abs(asfloat(r1.xxxx))))*0xffffffffu).x;
// ieq r1.x, r1.x, l(0x00000000)
r1.x=(uint4(asint(r1.xxxx)==asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))*0xffffffffu).x;
// movc r0.w, r0.w, l(0x00000000), r1.x
r0.w=(uint4((r0.wwww).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r1.xxxx).x,(r0.wwww).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r1.xxxx).y,(r0.wwww).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r1.xxxx).z,(r0.wwww).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r1.xxxx).w)).w;
// discard_nz r0.w
if((r0.wwww).x!=0u) discard;
// endif
}
// mad r1.xz, v6.xxyx, cb0[218].xxyx, cb0[218].zzwz
r1.xz=(asuint(mad(v6.xxyx,float4(_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z)))).xz;
// sample_indexable(texture2d)(float,float,float,float) r2.xyzw, r1.xzxx, t0.xyzw, s1
r2.xyzw=(asuint((_MainTex.Sample(sampler_MainTex,(asfloat(r1.xzxx)).xy)).xyzw)).xyzw;
// eq r0.w, cb0[217].x, l(0x3f800000)
r0.w=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// add r1.w, r2.w, -cb0[217].y
r1.w=(asuint((asfloat(r2.wwww))+(-(float4(_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff))))).w;
// lt r1.w, r1.w, l(0x00000000)
r1.w=(uint4((asfloat(r1.wwww))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// and r0.w, r0.w, r1.w
r0.w=((r0.wwww)&(r1.wwww)).w;
// discard_nz r0.w
if((r0.wwww).x!=0u) discard;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[24].y
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseEyeMask,_UseEyeMask,_UseEyeMask,_UseEyeMask)))*0xffffffffu).w;
// and r0.w, r1.y, r0.w
r0.w=((r1.yyyy)&(r0.wwww)).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// sample_indexable(texture2d)(float,float,float,float) r0.w, r1.xzxx, t2.yzwx, s0
r0.w=(asuint((_EyeMask.Sample(sampler_Source_linear_repeat,(asfloat(r1.xzxx)).xy)).yzwx)).w;
// lt r1.yw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[26].zzzw
r1.yw=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_DrawAlphaClipEye,_DrawAlphaClipEye,_DrawAlphaClipEye,_IsRenderingTransparentHairStencil)))*0xffffffffu).yw;
// or r1.y, r1.w, r1.y
r1.y=((r1.wwww)|(r1.yyyy)).y;
// add r1.w, -r0.w, l(0x3f800000)
r1.w=(asuint((-(asfloat(r0.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// movc r0.w, r1.y, r0.w, r1.w
r0.w=(uint4((r1.yyyy).x!=0u?(r0.wwww).x:(r1.wwww).x,(r1.yyyy).y!=0u?(r0.wwww).y:(r1.wwww).y,(r1.yyyy).z!=0u?(r0.wwww).z:(r1.wwww).z,(r1.yyyy).w!=0u?(r0.wwww).w:(r1.wwww).w)).w;
// add r0.w, r0.w, l(0xbf000000)
r0.w=(asuint((asfloat(r0.wwww))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).w;
// lt r0.w, r0.w, l(0x00000000)
r0.w=(uint4((asfloat(r0.wwww))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// discard_nz r0.w
if((r0.wwww).x!=0u) discard;
// endif
}
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[245].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2)))*0xffffffffu).w;
// ne r1.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[247].x
r1.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)))*0xffffffffu).y;
// or r1.w, r0.w, r1.y
r1.w=((r0.wwww)|(r1.yyyy)).w;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[249].x
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))*0xffffffffu).w;
// or r1.w, r1.w, r2.w
r1.w=((r1.wwww)|(r2.wwww)).w;
// ne r3.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[251].x
r3.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))*0xffffffffu).x;
// or r1.w, r1.w, r3.x
r1.w=((r1.wwww)|(r3.xxxx)).w;
// if_nz r1.w
if((r1.wwww).x!=0u) {
// sample_indexable(texture2d)(float,float,float,float) r1.x, r1.xzxx, t1.wxyz, s2
r1.x=(asuint((_LightMapTex.Sample(sampler_LightMapTex,(asfloat(r1.xzxx)).xy)).wxyz)).x;
// ge r4.xyzw, r1.xxxx, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r4.xyzw=(uint4((asfloat(r1.xxxx))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r0.w, r0.w, r4.x
r0.w=((r0.wwww)&(r4.xxxx)).w;
// mul r3.yzw, cb0[245].yyzw, cb0[246].xxyz
r3.yzw=(asuint((float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))*(float4(_OutlineColor2.x,_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z)))).yzw;
// and r1.y, r1.y, r4.y
r1.y=((r1.yyyy)&(r4.yyyy)).y;
// lt r1.xzw, r1.xxxx, l(0x3f19999a, 0x00000000, 0x3ecccccd, 0x3f4ccccd)
r1.xzw=(uint4((asfloat(r1.xxxx))<(asfloat(uint4(0x3f19999au,0x00000000u,0x3ecccccdu,0x3f4ccccdu))))*0xffffffffu).xzw;
// and r1.x, r1.x, r1.y
r1.x=((r1.xxxx)&(r1.yyyy)).x;
// mul r5.xyz, cb0[247].yzwy, cb0[248].xyzx
r5.xyz=(asuint((float4(_Color3.x,_Color3.y,_Color3.z,_Color3.x))*(float4(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z,_OutlineColor3.x)))).xyz;
// and r1.y, r2.w, r4.z
r1.y=((r2.wwww)&(r4.zzzz)).y;
// and r1.y, r1.z, r1.y
r1.y=((r1.zzzz)&(r1.yyyy)).y;
// mul r4.xyz, cb0[249].yzwy, cb0[250].xyzx
r4.xyz=(asuint((float4(_Color4.x,_Color4.y,_Color4.z,_Color4.x))*(float4(_OutlineColor4.x,_OutlineColor4.y,_OutlineColor4.z,_OutlineColor4.x)))).xyz;
// and r1.z, r3.x, r4.w
r1.z=((r3.xxxx)&(r4.wwww)).z;
// and r1.z, r1.w, r1.z
r1.z=((r1.wwww)&(r1.zzzz)).z;
// mul r6.xyz, cb0[251].yzwy, cb0[252].xyzx
r6.xyz=(asuint((float4(_Color5.x,_Color5.y,_Color5.z,_Color5.x))*(float4(_OutlineColor5.x,_OutlineColor5.y,_OutlineColor5.z,_OutlineColor5.x)))).xyz;
// mul r7.xyz, cb0[185].xyzx, cb0[206].xyzx
r7.xyz=(asuint((float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))*(float4(_Color.x,_Color.y,_Color.z,_Color.x)))).xyz;
// mov r1.w, cb0[253].x
r1.w=(asuint(float4(_OutLineIntensity,_OutLineIntensity,_OutLineIntensity,_OutLineIntensity))).w;
// movc r6.xyz, r1.zzzz, r6.xyzx, r7.xyzx
r6.xyz=(uint4((r1.zzzz).x!=0u?(r6.xyzx).x:(r7.xyzx).x,(r1.zzzz).y!=0u?(r6.xyzx).y:(r7.xyzx).y,(r1.zzzz).z!=0u?(r6.xyzx).z:(r7.xyzx).z,(r1.zzzz).w!=0u?(r6.xyzx).w:(r7.xyzx).w)).xyz;
// movc r1.z, r1.z, cb0[252].w, r1.w
r1.z=(uint4((r1.zzzz).x!=0u?(asuint(float4(_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5))).x:(r1.wwww).x,(r1.zzzz).y!=0u?(asuint(float4(_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5))).y:(r1.wwww).y,(r1.zzzz).z!=0u?(asuint(float4(_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5))).z:(r1.wwww).z,(r1.zzzz).w!=0u?(asuint(float4(_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5))).w:(r1.wwww).w)).z;
// movc r4.xyz, r1.yyyy, r4.xyzx, r6.xyzx
r4.xyz=(uint4((r1.yyyy).x!=0u?(r4.xyzx).x:(r6.xyzx).x,(r1.yyyy).y!=0u?(r4.xyzx).y:(r6.xyzx).y,(r1.yyyy).z!=0u?(r4.xyzx).z:(r6.xyzx).z,(r1.yyyy).w!=0u?(r4.xyzx).w:(r6.xyzx).w)).xyz;
// movc r1.y, r1.y, cb0[250].w, r1.z
r1.y=(uint4((r1.yyyy).x!=0u?(asuint(float4(_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4))).x:(r1.zzzz).x,(r1.yyyy).y!=0u?(asuint(float4(_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4))).y:(r1.zzzz).y,(r1.yyyy).z!=0u?(asuint(float4(_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4))).z:(r1.zzzz).z,(r1.yyyy).w!=0u?(asuint(float4(_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4))).w:(r1.zzzz).w)).y;
// movc r4.xyz, r1.xxxx, r5.xyzx, r4.xyzx
r4.xyz=(uint4((r1.xxxx).x!=0u?(r5.xyzx).x:(r4.xyzx).x,(r1.xxxx).y!=0u?(r5.xyzx).y:(r4.xyzx).y,(r1.xxxx).z!=0u?(r5.xyzx).z:(r4.xyzx).z,(r1.xxxx).w!=0u?(r5.xyzx).w:(r4.xyzx).w)).xyz;
// movc r1.x, r1.x, cb0[248].w, r1.y
r1.x=(uint4((r1.xxxx).x!=0u?(asuint(float4(_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3))).x:(r1.yyyy).x,(r1.xxxx).y!=0u?(asuint(float4(_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3))).y:(r1.yyyy).y,(r1.xxxx).z!=0u?(asuint(float4(_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3))).z:(r1.yyyy).z,(r1.xxxx).w!=0u?(asuint(float4(_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3))).w:(r1.yyyy).w)).x;
// movc r1.yzw, r0.wwww, r3.yyzw, r4.xxyz
r1.yzw=(uint4((r0.wwww).x!=0u?(r3.yyzw).x:(r4.xxyz).x,(r0.wwww).y!=0u?(r3.yyzw).y:(r4.xxyz).y,(r0.wwww).z!=0u?(r3.yyzw).z:(r4.xxyz).z,(r0.wwww).w!=0u?(r3.yyzw).w:(r4.xxyz).w)).yzw;
// movc r0.w, r0.w, cb0[246].w, r1.x
r0.w=(uint4((r0.wwww).x!=0u?(asuint(float4(_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2))).x:(r1.xxxx).x,(r0.wwww).y!=0u?(asuint(float4(_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2))).y:(r1.xxxx).y,(r0.wwww).z!=0u?(asuint(float4(_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2))).z:(r1.xxxx).z,(r0.wwww).w!=0u?(asuint(float4(_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2))).w:(r1.xxxx).w)).w;
// else
} else {
// mov r1.yzw, v1.xxyz
r1.yzw=(asuint(v1.xxyz)).yzw;
// mov r0.w, cb0[253].x
r0.w=(asuint(float4(_OutLineIntensity,_OutLineIntensity,_OutLineIntensity,_OutLineIntensity))).w;
// endif
}
// mad r2.xyz, r2.xyzx, l(0x3e4ccccd, 0x3e4ccccd, 0x3e4ccccd, 0x00000000), -r1.yzwy
r2.xyz=(asuint(mad(asfloat(r2.xyzx),asfloat(uint4(0x3e4ccccdu,0x3e4ccccdu,0x3e4ccccdu,0x00000000u)),-(asfloat(r1.yzwy))))).xyz;
// mad r1.xyz, r0.wwww, r2.xyzx, r1.yzwy
r1.xyz=(asuint(mad(asfloat(r0.wwww),asfloat(r2.xyzx),asfloat(r1.yzwy)))).xyz;
// dp3 r0.w, r1.xyzx, l(0x3d228981, 0x3eea81d5, 0x3bc7c57b, 0x00000000)
r0.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(uint4(0x3d228981u,0x3eea81d5u,0x3bc7c57bu,0x00000000u))).xyz).xxxx)).w;
// add r2.xyz, -r1.xyzx, r0.wwww
r2.xyz=(asuint((-(asfloat(r1.xyzx)))+(asfloat(r0.wwww)))).xyz;
// mad r1.xyz, cb0[39].xxxx, r2.xyzx, r1.xyzx
r1.xyz=(asuint(mad(float4(_DesaturateScale,_DesaturateScale,_DesaturateScale,_DesaturateScale),asfloat(r2.xyzx),asfloat(r1.xyzx)))).xyz;
// add r1.xyz, r1.xyzx, l(0xbf000000, 0xbf000000, 0xbf000000, 0x00000000)
r1.xyz=(asuint((asfloat(r1.xyzx))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0x00000000u))))).xyz;
// add r0.w, cb0[39].w, l(0x3f800000)
r0.w=(asuint((float4(_ContrastScale,_ContrastScale,_ContrastScale,_ContrastScale))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r1.xyz, r1.xyzx, r0.wwww, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
r1.xyz=(asuint(mad(asfloat(r1.xyzx),asfloat(r0.wwww),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// ftou r0.w, cb0[216].x
r0.w=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).w;
// mad o0.xyz, r0.xyzx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(asfloat(r0.xyzx),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// and r0.x, r0.w, l(0x0000000f)
r0.x=((r0.wwww)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// utof r0.x, r0.x
r0.x=(asuint(float4(r0.xxxx))).x;
// mul o5.x, r0.x, l(0x3b808081)
o5.x=(asuint((asfloat(r0.xxxx))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[205].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).x;
// mul r0.y, cb0[205].y, l(0x3b808081)
r0.y=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).y;
// movc o2.z, r0.x, r0.y, r1.z
o2.z=(uint4((r0.xxxx).x!=0u?(r0.yyyy).x:(r1.zzzz).x,(r0.xxxx).y!=0u?(r0.yyyy).y:(r1.zzzz).y,(r0.xxxx).z!=0u?(r0.yyyy).z:(r1.zzzz).z,(r0.xxxx).w!=0u?(r0.yyyy).w:(r1.zzzz).w)).z;
// mov o0.w, l(0x00000000)
o0.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov o1.xyz, r1.xyzx
o1.xyz=(r1.xyzx).xyz;
// mov o1.w, l(0x3e64f92e)
o1.w=(uint4(0x3e64f92eu,0x3e64f92eu,0x3e64f92eu,0x3e64f92eu)).w;
// mov o2.xy, r1.xyxx
o2.xy=(r1.xyxx).xy;
// mov o2.w, cb0[241].z
o2.w=(asuint(float4(_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold))).w;
// mov o3.x, l(0x3ca0a0a1)
o3.x=(uint4(0x3ca0a0a1u,0x3ca0a0a1u,0x3ca0a0a1u,0x3ca0a0a1u)).x;
// mov o4.x, cb0[241].z
o4.x=(asuint(float4(_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold))).x;
// ret
SourceGBuffer g;
g.value0=asfloat(o0);
g.value1=asfloat(o1);
g.value2=asfloat(o2);
g.value3=asfloat(o3);
g.value4=asfloat(o4);
g.value5=asfloat(o5);
return g;
}
float4 outlineFrag(OutlineOutput input):SV_Target {
    SourceCameraDither(input.o0.xy,_HostCameraFade);
    SourceGBuffer g=SourceOutlineBody(input);
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o3.xy/input.o3.w,input.o0.xy);
    float3 sourceRay=(input.o9.xyz-_WorldSpaceCameraPos)/linear01;
    // Original Outline always emits material ID 5. With no local lights, original
    // Deferred0321 ignores rim/view-ray/offset-depth in this exact material branch.
    float4 color=SourceDeferred(g,sourceScreen,sourceRay,depth);
    return color;
}
SourceGBuffer outlineProbe(OutlineOutput input) { return SourceOutlineBody(input); }

ENDCG

Pass {
Name "SOURCE_BODY_DEFERRED"
Tags {"LightMode"="ForwardBase"}
CGPROGRAM
#pragma target 5.0
#pragma multi_compile_fwdbase nolightmap nodirlightmap nodynlightmap novertexlight
#pragma vertex vert
#pragma fragment frag
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local SHADOW_RAMP_ON
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}

Pass {
Name "SOURCE_HOST_POINT_LIGHT"
Tags {"LightMode"="ForwardAdd"}
ZWrite Off
Blend One One, One One
CGPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment localLightFrag
#pragma multi_compile_fwdadd_fullshadows
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local SHADOW_RAMP_ON
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}

Pass {
Name "SOURCE_DEPTH"
Tags {"LightMode"="ShadowCaster"}
ZWrite On
Blend One Zero
CGPROGRAM
#pragma target 5.0
#pragma multi_compile_shadowcaster
#pragma vertex shadowVert
#pragma fragment depthFrag
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local SHADOW_RAMP_ON
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}

Pass {
Name "SOURCE_OUTLINE"
Tags {"LightMode"="Always"}
Cull Front
ZWrite On
ZTest LEqual
Blend One Zero, One Zero
BlendOp Add
ColorMask RGBA
Offset [_OutlinePolygonOffsetFactor], [_OutlinePolygonOffsetUnit]
Stencil {
Ref 0
ReadMask 255
WriteMask 255
Comp Always
Pass Keep
Fail Keep
ZFail Keep
}
CGPROGRAM
#pragma target 5.0
#pragma vertex outlineVert
#pragma fragment outlineFrag
#pragma shader_feature_local METAL_MAT
#pragma shader_feature_local SHADOW_RAMP_ON
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}
}
}
