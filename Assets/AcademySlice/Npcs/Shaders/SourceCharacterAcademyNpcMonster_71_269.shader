// Source BODY + original Deferred0321. Candidate environment limits: CharacterShaders/port-manifest.json.
Shader "PSIV/SourceCharacterAcademyNpcMonster_71_269" {
Properties {
        [HideInInspector] _Scale ("_Scale", Float) = 0.00999999978
        _UtilityDisplay1 ("_UtilityDisplay1", Float) = 0
        _UtilityDisplay2 ("_UtilityDisplay2", Float) = 0
        [HideInInspector] _TessellationOn ("_TessellationOn", Float) = 0
        [HideInInspector] _TessellationCheckInflectionOn ("_TessellationCheckInflectionOn", Float) = 1
        [HideInInspector] _TessType ("_TessType", Float) = 0
        [HideInInspector] _TessEdgeLength ("_TessEdgeLength", Range(2,4000)) = 10
        [HideInInspector] _TessStrength ("_TessStrength", Range(0,1)) = 1
        [HideInInspector] _TessPidStart ("_TessPidStart", Float) = 0
        [HideInInspector] _TessOutlineZOffset ("_TessOutlineZOffset", Range(0,0.00999999978)) = 0
        _Color ("_Color", Color) = (1,1,1,1)
        [HideInInspector] _SingleColorOutputColor ("_SingleColorOutputColor", Color) = (1,1,1,1)
        _ElementViewEleID ("_ElementViewEleID", Float) = 0
        _MainTex ("_MainTex", 2D) = "white" {}
        _MainTexAlphaUse ("_MainTexAlphaUse", Float) = 0
        _MainTexAlphaCutoff ("_MainTexAlphaCutoff", Range(0,1)) = 0.5
        _UseMaterialMasksTex ("_UseMaterialMasksTex", Float) = 0
        _MaterialMasksTex ("_MaterialMasksTex", 2D) = "black" {}
        _UseSaturation ("_UseSaturation", Range(0,1)) = 0
        _UsePVMask1 ("_UsePVMask1", Float) = 0
        [NoScaleOffset] _PVMask1 ("_PVMask1", 2D) = "black" {}
        _UsePVMask2 ("_UsePVMask2", Float) = 0
        [NoScaleOffset] _PVMask2 ("_PVMask2", 2D) = "black" {}
        _UseBumpMap ("_UseBumpMap", Float) = 0
        [NoScaleOffset] _BumpMap ("_BumpMap", 2D) = "black" {}
        _BumpScale ("_BumpScale", Range(0.0000999999975,1)) = 1
        _TextureLineThickness ("_TextureLineThickness", Range(0,1)) = 0.600000024
        _TextureLineSmoothness ("_TextureLineSmoothness", Range(0,0.5)) = 0.100000001
        _TextureLineDistanceControl ("_TextureLineDistanceControl", Vector) = (0.100000001,0.600000024,1,1)
        [HDR] _TextureLineMultiplier ("_TextureLineMultiplier", Color) = (0,0,0,1)
        _MainTexColoring ("_MainTexColoring", Float) = 0
        _MainTexTintColor ("_MainTexTintColor", Color) = (1,1,1,1)
        _UseToonLightMap ("_UseToonLightMap", Float) = 1
        _UseLightMapColorAO ("_UseLightMapColorAO", Float) = 1
        _UseVertexColorAO ("_UseVertexColorAO", Float) = 1
        _UseCoolShadowColorOrTex ("_UseCoolShadowColorOrTex", Float) = 0
        [NoScaleOffset] _LightMapTex ("_LightMapTex", 2D) = "gray" {}
        _LightArea ("_LightArea", Range(0,1)) = 0.5
        _FirstShadowMultColor ("_FirstShadowMultColor", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor ("_CoolShadowMultColor", Color) = (0.899999976,0.699999988,0.75,1)
        _UseShadowRamp ("_UseShadowRamp", Float) = 0
        _PackedShadowRampTex ("_PackedShadowRampTex", 2D) = "grey" {}
        _ShadowRampWidth ("_ShadowRampWidth", Range(0.00999999978,10)) = 1
        _UseVertexRampWidth ("_UseVertexRampWidth", Float) = 0
        _UseShadowTransition ("_UseShadowTransition", Float) = 0
        _ShadowTransitionRange ("_ShadowTransitionRange", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness ("_ShadowTransitionSoftness", Range(0,2)) = 0.5
        _SpecularColor ("_SpecularColor", Color) = (1,1,1,1)
        _Shininess ("_Shininess", Range(0.100000001,100)) = 10
        _SpecMulti ("_SpecMulti", Range(0,1)) = 0.100000001
        _FaceBlushStrength ("_FaceBlushStrength", Range(0,1)) = 0
        _FaceBlushColor ("_FaceBlushColor", Color) = (1,0.800000012,0.699999988,1)
        _UseFaceMapNew ("_UseFaceMapNew", Float) = 0
        [NoScaleOffset] _FaceMapTex ("_FaceMapTex", 2D) = "gray" {}
        _FaceMapRotateOffset ("_FaceMapRotateOffset", Range(-1,1)) = 0
        _FaceMapSoftness ("_FaceMapSoftness", Range(0.000000999999997,1)) = 0.000000999999997
        _EmissionScaler ("_EmissionScaler", Range(0,100)) = 1
        _EmissionScaler1 ("_EmissionScaler1", Range(0,100)) = 1
        _EmissionColor_MHY ("_EmissionColor_MHY", Color) = (1,1,1,1)
        _OutlineType ("_OutlineType", Float) = 2
        _OutlineWidth ("_OutlineWidth", Range(0,100)) = 0.0399999991
        _OutlineColor ("_OutlineColor", Color) = (0,0,0,1)
        _MaxOutlineZOffset ("_MaxOutlineZOffset", Range(0,100)) = 1
        _OutlineWidthAdjustZs ("_OutlineWidthAdjustZs", Vector) = (0.00999999978,2,6,0)
        _OutlineWidthAdjustScales ("_OutlineWidthAdjustScales", Vector) = (0.104999997,0.245000005,0.600000024,0)
        _UseMaterial2 ("_UseMaterial2", Float) = 0
        _Color2 ("_Color2", Color) = (1,1,1,1)
        _EmissionScaler2 ("_EmissionScaler2", Range(0,100)) = 1
        _FirstShadowMultColor2 ("_FirstShadowMultColor2", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor2 ("_CoolShadowMultColor2", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess2 ("_Shininess2", Range(0.100000001,100)) = 10
        _SpecMulti2 ("_SpecMulti2", Range(0,1)) = 0.100000001
        _OutlineColor2 ("_OutlineColor2", Color) = (0,0,0,1)
        _ShadowTransitionRange2 ("_ShadowTransitionRange2", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness2 ("_ShadowTransitionSoftness2", Range(0,2)) = 0.5
        _UseMaterial3 ("_UseMaterial3", Float) = 0
        _Color3 ("_Color3", Color) = (1,1,1,1)
        _EmissionScaler3 ("_EmissionScaler3", Range(0,100)) = 1
        _FirstShadowMultColor3 ("_FirstShadowMultColor3", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor3 ("_CoolShadowMultColor3", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess3 ("_Shininess3", Range(0.100000001,100)) = 10
        _SpecMulti3 ("_SpecMulti3", Range(0,1)) = 0.100000001
        _OutlineColor3 ("_OutlineColor3", Color) = (0,0,0,1)
        _ShadowTransitionRange3 ("_ShadowTransitionRange3", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness3 ("_ShadowTransitionSoftness3", Range(0,2)) = 0.5
        _UseMaterial4 ("_UseMaterial4", Float) = 0
        _Color4 ("_Color4", Color) = (1,1,1,1)
        _EmissionScaler4 ("_EmissionScaler4", Range(0,100)) = 1
        _FirstShadowMultColor4 ("_FirstShadowMultColor4", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor4 ("_CoolShadowMultColor4", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess4 ("_Shininess4", Range(0.100000001,100)) = 10
        _SpecMulti4 ("_SpecMulti4", Range(0,1)) = 0.100000001
        _OutlineColor4 ("_OutlineColor4", Color) = (0,0,0,1)
        _ShadowTransitionRange4 ("_ShadowTransitionRange4", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness4 ("_ShadowTransitionSoftness4", Range(0,2)) = 0.5
        _UseMaterial5 ("_UseMaterial5", Float) = 0
        _Color5 ("_Color5", Color) = (1,1,1,1)
        _EmissionScaler5 ("_EmissionScaler5", Range(0,100)) = 1
        _FirstShadowMultColor5 ("_FirstShadowMultColor5", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor5 ("_CoolShadowMultColor5", Color) = (0.899999976,0.699999988,0.75,1)
        _Shininess5 ("_Shininess5", Range(0.100000001,100)) = 10
        _SpecMulti5 ("_SpecMulti5", Range(0,1)) = 0.100000001
        _OutlineColor5 ("_OutlineColor5", Color) = (0,0,0,1)
        _ShadowTransitionRange5 ("_ShadowTransitionRange5", Range(0.00100000005,0.200000003)) = 0.00999999978
        _ShadowTransitionSoftness5 ("_ShadowTransitionSoftness5", Range(0,2)) = 0.5
        _DrawBackFace ("_DrawBackFace", Float) = 0
        _UseBackFaceUV2 ("_UseBackFaceUV2", Float) = 1
        _UsingDitherAlpha ("_UsingDitherAlpha", Float) = 0
        _DitherAlpha ("_DitherAlpha", Range(0,1)) = 1
        [HideInInspector] _TextureBiasWhenDithering ("_TextureBiasWhenDithering", Float) = -1
        _UseClipPlane ("_UseClipPlane", Float) = 0
        _ClipPlaneWorld ("_ClipPlaneWorld", Float) = 1
        _ClipPlane ("_ClipPlane", Vector) = (0,0,0,0)
        _FlareType ("_FlareType", Float) = 0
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
        _AnimTextureQ ("_AnimTextureQ", 2D) = "white" {}
        _AnimTextureT ("_AnimTextureT", 2D) = "white" {}
        _AnimBoneOffset ("_AnimBoneOffset", Float) = 0
        _AnimFPS ("_AnimFPS", Float) = 15
        _InstanceData ("_InstanceData", Float) = 0
        _UseClipping ("_UseClipping", Float) = 0
        _ClipMethod ("_ClipMethod", Float) = 0
        _ClipBoxPositionOffset ("_ClipBoxPositionOffset", Vector) = (0,0,0,0)
        _ClipBoxScale ("_ClipBoxScale", Vector) = (0.5,0.5,0.5,1)
        _ClipBoxHighLightScale ("_ClipBoxHighLightScale", Range(0,5)) = 0.200000003
        [HDR] _ClipHighLightColor ("_ClipHighLightColor", Color) = (1,1,1,1)
        _ClipAlphaTex ("_ClipAlphaTex", 2D) = "white" {}
        _ClipAlphaUVSet ("_ClipAlphaUVSet", Float) = 0
        _ClipAlphaThreshold ("_ClipAlphaThreshold", Range(0,1)) = 0
        _ClipDissolveDirection ("_ClipDissolveDirection", Float) = 0
        _ClipDissolveValue ("_ClipDissolveValue", Range(0,1)) = 1
        _ClipDissolveHightlightScale ("_ClipDissolveHightlightScale", Float) = 1
        _ClipAlphaHighLightScale ("_ClipAlphaHighLightScale", Range(0,1)) = 0
        _ToonPerspectiveEnable ("_ToonPerspectiveEnable", Float) = 0
        _ToonPerspectiveScale ("_ToonPerspectiveScale", Range(0,5)) = 0
        _ToonPerspectiveRadius ("_ToonPerspectiveRadius", Range(0.00100000005,5)) = 0.100000001
        _ToonPerspectiveSmooth ("_ToonPerspectiveSmooth", Range(0.00100000005,5)) = 0.0500000007
        _ToonPerspectiveUseCamDistScale ("_ToonPerspectiveUseCamDistScale", Float) = 0
        _ToonPerspectiveCamBeginDistance ("_ToonPerspectiveCamBeginDistance", Float) = 1
        _ToonPerspectiveCamEndDistance ("_ToonPerspectiveCamEndDistance", Float) = 2
        _ToonPerspectiveBeginScale ("_ToonPerspectiveBeginScale", Range(0,5)) = 0.100000001
        _ToonPerspectiveEndScale ("_ToonPerspectiveEndScale", Range(0,5)) = 1
        [HideInInspector] _ToonPerspectiveRootPosIndex ("_ToonPerspectiveRootPosIndex", Float) = 0
        _CullMode ("_CullMode", Float) = 2
        _OutlineMotionVectorsCull ("_OutlineMotionVectorsCull", Float) = 1
        _PolygonOffsetFactor ("_PolygonOffsetFactor", Float) = 0
        _PolygonOffsetUnit ("_PolygonOffsetUnit", Float) = 0
        _OutlinePolygonOffsetFactor ("_OutlinePolygonOffsetFactor", Float) = 0
        _OutlinePolygonOffsetUnit ("_OutlinePolygonOffsetUnit", Float) = 0
        [HideInInspector] _CharacterAmbientSensorShadowOn ("_CharacterAmbientSensorShadowOn", Float) = 0
        [HideInInspector] _CharacterAmbientSensorForceShadowOn ("_CharacterAmbientSensorForceShadowOn", Float) = 0
        [HideInInspector] _CharacterAmbientSensorColorOn ("_CharacterAmbientSensorColorOn", Float) = 0
        _HitColor ("_HitColor", Color) = (0,0,0,0)
        _ElementRimColor ("_ElementRimColor", Color) = (0,0,0,0)
        _HitColorScaler ("_HitColorScaler", Float) = 6
        _HitColorFresnelPower ("_HitColorFresnelPower", Float) = 1.5
        _EmissionStrengthLerp ("_EmissionStrengthLerp", Range(0,1)) = 0
        [HideInInspector] _ASEHeader ("_ASEHeader", Float) = 0
}
SubShader {
Tags {"DebugView"="On" "Distortion"="None" "EntityUseType"="Character" "IgnoreProjector"="true" "OutlineType"="Complex" "Queue"="Geometry" "Reflected"="Reflected" "RenderType"="Opaque" "TessellationOptional"="true" "tex2DOverride"="CharacterTex2D"}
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
float4 _AmbientSensorUVs;
float _AutoExposureScale;
float _CharacterAmbientSensorForceShadowOn;
float _CharacterAmbientSensorShadowOn;
float4 _ClipPlane;
float _ClipPlaneWorld;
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
float _DitherAlpha;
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
float _EmissionScaler;
float _EmissionScaler1;
float _EmissionScaler2;
float _EmissionScaler3;
float _EmissionScaler4;
float _EmissionScaler5;
float _EmissionStrengthLerp;
float3 _FaceBlushColor;
float _FaceBlushStrength;
float _FaceMapRotateOffset;
float _FaceMapSoftness;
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
float _LightArea;
float _MainTexAlphaCutoff;
float _MainTexAlphaUse;
float4 _MainTex_ST;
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
float4 _SourceCharacterAmbientSHW;
float _SpecMulti;
float _SpecMulti2;
float _SpecMulti3;
float _SpecMulti4;
float _SpecMulti5;
float3 _SpecularColor;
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
float _UseClipPlane;
float _UseCoolShadowColorOrTex;
float _UseLightMapColorAO;
float _UseMaterial2;
float _UseMaterial3;
float _UseMaterial4;
float _UseMaterial5;
float _UseSaturation;
float _UseShadowTransition;
float _UseVertexColorAO;
float _UsingDitherAlpha;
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
Texture2D<float4> _FaceMapTex;
Texture2D<float4> _CameraDepthTexture;
Texture3D<float4> _LightListMaskLookupTexture;
Texture2D<float4> _PrevExposureTex;
SamplerState sampler_CameraDepthTexture;
SamplerState sampler_CharacterAmbientSensorTex;
SamplerState sampler_FaceMapTex;
SamplerState sampler_LightMapTex;
SamplerState sampler_MainTex;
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

struct Input {float4 v0:POSITION0;float4 v1:NORMAL0;float4 v2:TANGENT0;float4 v3:TEXCOORD0;float4 v4:TEXCOORD1;float4 v5:COLOR0;};
struct Output {float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD2;float4 o5:TEXCOORD3;float4 o6:TEXCOORD4;float4 o7:TEXCOORD5;float4 o8:TEXCOORD6;};
struct SourceGBuffer {float4 value0:SV_Target0;float4 value1:SV_Target1;float4 value2:SV_Target2;float4 value3:SV_Target3;float4 value4:SV_Target4;float4 value5:SV_Target5;};
Output vert(Input input) {
float4 v0=input.v0;
float4 v1=input.v1;
float4 v2=input.v2;
float4 v3=input.v3;
float4 v4=input.v4;
float4 v5=input.v5;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0,o6=0,o7=0,o8=0;
// ilt r0.x, l(0x00000000), cb0[118].x
r0.x=(uint4(asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))<asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex)))))*0xffffffffu).x;
// lt r0.y, l(0x00000000), cb0[115].w
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable)))*0xffffffffu).y;
// and r0.x, r0.y, r0.x
r0.x=((r0.yyyy)&(r0.xxxx)).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// iadd r0.x, cb0[118].x, l(0xffffffff)
r0.x=(asuint(asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex))))+asint(uint4(0xffffffffu,0xffffffffu,0xffffffffu,0xffffffffu)))).x;
// imax r0.x, r0.x, l(0x00000000)
r0.x=(asuint(max(asint(r0.xxxx),asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).x;
// imin r0.x, r0.x, l(0x00000007)
r0.x=(asuint(min(asint(r0.xxxx),asint(uint4(0x00000007u,0x00000007u,0x00000007u,0x00000007u))))).x;
// lt r0.y, l(0x00000000), cb0[116].w
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale)))*0xffffffffu).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// add r0.yzw, cb1[5].xxyz, -cb0[r0.x + 119].xxyz
r0.yzw=(asuint((float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxyz)))).yzw;
// dp3 r0.y, r0.yzwy, r0.yzwy
r0.y=(asuint(dot((asfloat(r0.yzwy)).xyz,(asfloat(r0.yzwy)).xyz).xxxx)).y;
// sqrt r0.w, r0.y
r0.w=(asuint(sqrt(asfloat(r0.yyyy)))).w;
// add r1.xy, -cb0[117].xzxx, cb0[117].ywyy
r1.xy=(asuint((-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveBeginScale,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance)))+(float4(_ToonPerspectiveCamEndDistance,_ToonPerspectiveEndScale,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance)))).xy;
// add r0.w, r0.w, -cb0[117].x
r0.w=(asuint((asfloat(r0.wwww))+(-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance))))).w;
// div r1.x, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r1.x
r1.x=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r1.xxxx)))).x;
// mul_sat r0.w, r0.w, r1.x
r0.w=(asuint(saturate((asfloat(r0.wwww))*(asfloat(r1.xxxx))))).w;
// mad r1.x, r0.w, l(0xc0000000), l(0x40400000)
r1.x=(asuint(mad(asfloat(r0.wwww),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r0.w, r0.w, r0.w
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r0.wwww)))).w;
// mul r0.w, r0.w, r1.x
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r1.xxxx)))).w;
// rsq r0.y, r0.y
r0.y=(asuint(rsqrt(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r0.z
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.zzzz)))).y;
// mul r0.y, |r0.y|, l(0x3f8e38e4)
r0.y=(asuint((abs(asfloat(r0.yyyy)))*(asfloat(uint4(0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u))))).y;
// min r0.y, r0.y, l(0x3f800000)
r0.y=(asuint(min(asfloat(r0.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r0.z, r0.y, l(0xc0000000), l(0x40400000)
r0.z=(asuint(mad(asfloat(r0.yyyy),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r0.y, r0.y, r0.y
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r0.z
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.zzzz)))).y;
// mad r0.z, r0.w, r1.y, cb0[117].z
r0.z=(asuint(mad(asfloat(r0.wwww),asfloat(r1.yyyy),float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))).z;
// add r0.w, -r0.z, l(0x3f800000)
r0.w=(asuint((-(asfloat(r0.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.y, r0.y, r0.w, r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r0.wwww),asfloat(r0.zzzz)))).y;
// mul r0.zw, cb3[18].yyyw, cb0[r0.x + 119].yyyy
r0.zw=(asuint((float4(unity_MatrixVP[1][1],unity_MatrixVP[1][1],unity_MatrixVP[1][1],unity_MatrixVP[3][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].yyyy))).zw;
// mad r0.zw, cb3[17].yyyw, cb0[r0.x + 119].xxxx, r0.zzzw
r0.zw=(asuint(mad(float4(unity_MatrixVP[1][0],unity_MatrixVP[1][0],unity_MatrixVP[1][0],unity_MatrixVP[3][0]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxxx,asfloat(r0.zzzw)))).zw;
// mad r0.zw, cb3[19].yyyw, cb0[r0.x + 119].zzzz, r0.zzzw
r0.zw=(asuint(mad(float4(unity_MatrixVP[1][2],unity_MatrixVP[1][2],unity_MatrixVP[1][2],unity_MatrixVP[3][2]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].zzzz,asfloat(r0.zzzw)))).zw;
// add r0.zw, r0.zzzw, cb3[20].yyyw
r0.zw=(asuint((asfloat(r0.zzzw))+(float4(unity_MatrixVP[1][3],unity_MatrixVP[1][3],unity_MatrixVP[1][3],unity_MatrixVP[3][3])))).zw;
// div r0.z, r0.z, r0.w
r0.z=(asuint((asfloat(r0.zzzz))/(asfloat(r0.wwww)))).z;
// add r0.z, |r0.z|, l(0xbf800000)
r0.z=(asuint((abs(asfloat(r0.zzzz)))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).z;
// max r0.z, r0.z, l(0x00000000)
r0.z=(asuint(max(asfloat(r0.zzzz),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).z;
// mul r0.z, r0.z, l(0x3f000000)
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// min r0.z, r0.z, l(0x3f800000)
r0.z=(asuint(min(asfloat(r0.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// mad r0.w, r0.z, l(0xc0000000), l(0x40400000)
r0.w=(asuint(mad(asfloat(r0.zzzz),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).w;
// mul r0.z, r0.z, r0.z
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(r0.zzzz)))).z;
// mul r0.z, r0.z, r0.w
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(r0.wwww)))).z;
// add r0.w, -r0.y, l(0x3f800000)
r0.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.y, r0.z, r0.w, r0.y
r0.y=(asuint(mad(asfloat(r0.zzzz),asfloat(r0.wwww),asfloat(r0.yyyy)))).y;
// else
} else {
// mov r0.y, cb0[116].x
r0.y=(asuint(float4(_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale))).y;
// endif
}
// lt r0.z, l(0x3a83126f), r0.y
r0.z=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))<(asfloat(r0.yyyy)))*0xffffffffu).z;
// ne r0.w, r0.y, l(0x3f800000)
r0.w=(uint4((asfloat(r0.yyyy))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// and r0.z, r0.w, r0.z
r0.z=((r0.wwww)&(r0.zzzz)).z;
// if_nz r0.z
if((r0.zzzz).x!=0u) {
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
// mul r0.z, cb3[10].z, cb0[r0.x + 119].y
r0.z=(asuint((float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].yyyy))).z;
// mad r0.z, cb3[9].z, cb0[r0.x + 119].x, r0.z
r0.z=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxxx,asfloat(r0.zzzz)))).z;
// mad r0.z, cb3[11].z, cb0[r0.x + 119].z, r0.z
r0.z=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].zzzz,asfloat(r0.zzzz)))).z;
// add r0.z, r0.z, cb3[12].z
r0.z=(asuint((asfloat(r0.zzzz))+(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3])))).z;
// add r0.w, -r0.z, r2.z
r0.w=(asuint((-(asfloat(r0.zzzz)))+(asfloat(r2.zzzz)))).w;
// add r1.w, -cb0[116].z, cb0[116].y
r1.w=(asuint((-(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth)))+(float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius)))).w;
// add r2.z, cb0[116].z, cb0[116].y
r2.z=(asuint((float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth))+(float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius)))).z;
// add r3.xyz, r1.xyzx, -cb0[r0.x + 119].xyzx
r3.xyz=(asuint((asfloat(r1.xyzx))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xyzx)))).xyz;
// dp3 r0.x, r3.xyzx, r3.xyzx
r0.x=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).x;
// sqrt r0.x, r0.x
r0.x=(asuint(sqrt(asfloat(r0.xxxx)))).x;
// add r2.z, -r1.w, r2.z
r2.z=(asuint((-(asfloat(r1.wwww)))+(asfloat(r2.zzzz)))).z;
// add r0.x, -r1.w, r0.x
r0.x=(asuint((-(asfloat(r1.wwww)))+(asfloat(r0.xxxx)))).x;
// div r1.w, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r2.z
r1.w=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r2.zzzz)))).w;
// mul_sat r0.x, r0.x, r1.w
r0.x=(asuint(saturate((asfloat(r0.xxxx))*(asfloat(r1.wwww))))).x;
// mad r1.w, r0.x, l(0xc0000000), l(0x40400000)
r1.w=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).w;
// mul r0.x, r0.x, r0.x
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r0.xxxx)))).x;
// mul r0.x, r0.x, r1.w
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r1.wwww)))).x;
// add r1.w, -r0.y, l(0x3f800000)
r1.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.x, r0.x, r1.w, r0.y
r0.x=(asuint(mad(asfloat(r0.xxxx),asfloat(r1.wwww),asfloat(r0.yyyy)))).x;
// mad r0.x, r0.w, r0.x, r0.z
r0.x=(asuint(mad(asfloat(r0.wwww),asfloat(r0.xxxx),asfloat(r0.zzzz)))).x;
// mul r0.yzw, r2.yyyy, cb3[14].xxyz
r0.yzw=(asuint((asfloat(r2.yyyy))*(float4(unity_MatrixInvV[0][1],unity_MatrixInvV[0][1],unity_MatrixInvV[1][1],unity_MatrixInvV[2][1])))).yzw;
// mad r0.yzw, cb3[13].xxyz, r2.xxxx, r0.yyzw
r0.yzw=(asuint(mad(float4(unity_MatrixInvV[0][0],unity_MatrixInvV[0][0],unity_MatrixInvV[1][0],unity_MatrixInvV[2][0]),asfloat(r2.xxxx),asfloat(r0.yyzw)))).yzw;
// mad r0.xyz, cb3[15].xyzx, r0.xxxx, r0.yzwy
r0.xyz=(asuint(mad(float4(unity_MatrixInvV[0][2],unity_MatrixInvV[1][2],unity_MatrixInvV[2][2],unity_MatrixInvV[0][2]),asfloat(r0.xxxx),asfloat(r0.yzwy)))).xyz;
// add r0.xyz, r0.xyzx, cb3[16].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(float4(unity_MatrixInvV[0][3],unity_MatrixInvV[1][3],unity_MatrixInvV[2][3],unity_MatrixInvV[0][3])))).xyz;
// add r0.xyz, r0.xyzx, -cb1[5].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r0.w, r0.xyzx, r0.xyzx
r0.w=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).w;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul r0.xyz, r0.wwww, r0.xyzx
r0.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r0.xyzx)))).xyz;
// add r1.xyz, r1.xyzx, -cb1[5].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r0.w, r1.xyzx, r0.xyzx
r0.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).w;
// mad r0.xyz, r0.wwww, r0.xyzx, cb1[5].xyzx
r0.xyz=(asuint(mad(asfloat(r0.wwww),asfloat(r0.xyzx),float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// mul r1.xyz, r0.yyyy, cb2[5].xyzx
r1.xyz=(asuint((asfloat(r0.yyyy))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])))).xyz;
// mad r0.xyw, cb2[4].xyxz, r0.xxxx, r1.xyxz
r0.xyw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[0][0],unity_WorldToObject[2][0]),asfloat(r0.xxxx),asfloat(r1.xyxz)))).xyw;
// mad r0.xyz, cb2[6].xyzx, r0.zzzz, r0.xywx
r0.xyz=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2]),asfloat(r0.zzzz),asfloat(r0.xywx)))).xyz;
// add r0.xyz, r0.xyzx, cb2[7].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3],unity_WorldToObject[0][3])))).xyz;
// else
} else {
// mov r0.xyz, v0.xyzx
r0.xyz=(asuint(v0.xyzx)).xyz;
// endif
}
// else
} else {
// mov r0.xyz, v0.xyzx
r0.xyz=(asuint(v0.xyzx)).xyz;
// endif
}
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[47].w
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn)))*0xffffffffu).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// sample_l_indexable(texture2d)(float,float,float,float) r1.x, cb0[49].xyxx, t0.xyzw, s0, l(0x00000000)
r1.x=(asuint((_CharacterAmbientSensorTex.SampleLevel(sampler_CharacterAmbientSensorTex,(float4(_AmbientSensorUVs.x,_AmbientSensorUVs.y,_AmbientSensorUVs.x,_AmbientSensorUVs.x)).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xyzw)).x;
// lt r1.x, l(0x3f000000), r1.x
r1.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(asfloat(r1.xxxx)))*0xffffffffu).x;
// and r1.x, r1.x, l(0x3f800000)
r1.x=((r1.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// else
} else {
// ne r1.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[48].x
r1.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn)))*0xffffffffu).y;
// and r1.x, r1.y, l(0x3f800000)
r1.x=((r1.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// endif
}
// lt r1.y, l(0x3f000000), cb0[96].w
r1.y=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w)))*0xffffffffu).y;
// movc r1.x, r1.y, l(0x3f800000), r1.x
r1.x=(uint4((r1.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r1.xxxx).x,(r1.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r1.xxxx).y,(r1.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r1.xxxx).z,(r1.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r1.xxxx).w)).x;
// lt r1.yz, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[95].wwww
r1.yz=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).yz;
// lt r1.w, l(0x3f000000), cb0[37].w
r1.w=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow)))*0xffffffffu).w;
// or r1.y, r1.w, r1.y
r1.y=((r1.wwww)|(r1.yyyy)).y;
// movc o6.x, r1.y, l(0x00000000), r1.x
o6.x=(uint4((r1.yyyy).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r1.xxxx).x,(r1.yyyy).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r1.xxxx).y,(r1.yyyy).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r1.xxxx).z,(r1.yyyy).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r1.xxxx).w)).x;
// ne r1.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r1.x
r1.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r1.xxxx)))*0xffffffffu).y;
// movc r2.xyz, r1.yyyy, cb0[96].xyzx, cb0[95].xyzx
r2.xyz=(uint4((r1.yyyy).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).x,(r1.yyyy).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).y,(r1.yyyy).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).z,(r1.yyyy).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).w)).xyz;
// movc r1.yzw, r1.zzzz, r2.xxyz, cb0[91].xxyz
r1.yzw=(uint4((r1.zzzz).x!=0u?(r2.xxyz).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).x,(r1.zzzz).y!=0u?(r2.xxyz).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).y,(r1.zzzz).z!=0u?(r2.xxyz).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).z,(r1.zzzz).w!=0u?(r2.xxyz).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).w)).yzw;
// dp3 r2.x, r1.yzwy, cb2[1].xyzx
r2.x=(asuint(dot((asfloat(r1.yzwy)).xyz,(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])).xyz).xxxx)).x;
// dp3 r2.y, r1.yzwy, cb2[2].xyzx
r2.y=(asuint(dot((asfloat(r1.yzwy)).xyz,(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2])).xyz).xxxx)).y;
// ne r2.zw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[76].wwwx
r2.zw=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseClipPlane,_UseClipPlane,_UseClipPlane,_UsingDitherAlpha)))*0xffffffffu).zw;
// ne r3.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[77].x
r3.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ClipPlaneWorld,_ClipPlaneWorld,_ClipPlaneWorld,_ClipPlaneWorld)))*0xffffffffu).x;
// lt r3.y, |cb0[78].w|, l(0x3a83126f)
r3.y=(uint4((abs(float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w)))<(asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))*0xffffffffu).y;
// mul r4.xyz, cb0[78].wwww, cb0[78].xyzx
r4.xyz=(asuint((float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w))*(float4(_ClipPlane.x,_ClipPlane.y,_ClipPlane.z,_ClipPlane.x)))).xyz;
// movc r3.yzw, r3.yyyy, l(0x00000000,0x00000000,0x00000000,0x00000000), r4.xxyz
r3.yzw=(uint4((r3.yyyy).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r4.xxyz).x,(r3.yyyy).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r4.xxyz).y,(r3.yyyy).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r4.xxyz).z,(r3.yyyy).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r4.xxyz).w)).yzw;
// mul r4.xyzw, r3.zzzz, cb2[5].xyzw
r4.xyzw=(asuint((asfloat(r3.zzzz))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])))).xyzw;
// mad r4.xyzw, cb2[4].xyzw, r3.yyyy, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0]),asfloat(r3.yyyy),asfloat(r4.xyzw)))).xyzw;
// mad r4.xyzw, cb2[6].xyzw, r3.wwww, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2]),asfloat(r3.wwww),asfloat(r4.xyzw)))).xyzw;
// add r4.xyzw, r4.xyzw, cb2[7].xyzw
r4.xyzw=(asuint((asfloat(r4.xyzw))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3],unity_WorldToObject[3][3])))).xyzw;
// div r3.yzw, r4.xxyz, r4.wwww
r3.yzw=(asuint((asfloat(r4.xxyz))/(asfloat(r4.wwww)))).yzw;
// mul r4.xyz, cb0[78].yyyy, cb2[5].xyzx
r4.xyz=(asuint((float4(_ClipPlane.y,_ClipPlane.y,_ClipPlane.y,_ClipPlane.y))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])))).xyz;
// mad r4.xyz, cb2[4].xyzx, cb0[78].xxxx, r4.xyzx
r4.xyz=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0]),float4(_ClipPlane.x,_ClipPlane.x,_ClipPlane.x,_ClipPlane.x),asfloat(r4.xyzx)))).xyz;
// mad r4.xyz, cb2[6].xyzx, cb0[78].zzzz, r4.xyzx
r4.xyz=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2]),float4(_ClipPlane.z,_ClipPlane.z,_ClipPlane.z,_ClipPlane.z),asfloat(r4.xyzx)))).xyz;
// dp3 r3.y, r3.yzwy, r4.xyzx
r3.y=(asuint(dot((asfloat(r3.yzwy)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).y;
// dp3 r3.z, r0.xyzx, r4.xyzx
r3.z=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).z;
// lt r3.w, r3.z, r3.y
r3.w=(uint4((asfloat(r3.zzzz))<(asfloat(r3.yyyy)))*0xffffffffu).w;
// add r3.y, -r3.y, r3.z
r3.y=(asuint((-(asfloat(r3.yyyy)))+(asfloat(r3.zzzz)))).y;
// mad r4.xyz, -r3.yyyy, r4.xyzx, r0.xyzx
r4.xyz=(asuint(mad(-(asfloat(r3.yyyy)),asfloat(r4.xyzx),asfloat(r0.xyzx)))).xyz;
// mov r4.w, l(0x00000000)
r4.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov r0.w, v5.w
r0.w=(asuint(v5.wwww)).w;
// movc r4.xyzw, r3.wwww, r4.xyzw, r0.xyzw
r4.xyzw=(uint4((r3.wwww).x!=0u?(r4.xyzw).x:(r0.xyzw).x,(r3.wwww).y!=0u?(r4.xyzw).y:(r0.xyzw).y,(r3.wwww).z!=0u?(r4.xyzw).z:(r0.xyzw).z,(r3.wwww).w!=0u?(r4.xyzw).w:(r0.xyzw).w)).xyzw;
// dp3 r3.y, r0.xyzx, cb0[78].xyzx
r3.y=(asuint(dot((asfloat(r0.xyzx)).xyz,(float4(_ClipPlane.x,_ClipPlane.y,_ClipPlane.z,_ClipPlane.x)).xyz).xxxx)).y;
// add r3.z, cb0[78].w, l(0xbc23d70a)
r3.z=(asuint((float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w))+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).z;
// lt r3.z, r3.y, r3.z
r3.z=(uint4((asfloat(r3.yyyy))<(asfloat(r3.zzzz)))*0xffffffffu).z;
// add r3.y, r3.y, -cb0[78].w
r3.y=(asuint((asfloat(r3.yyyy))+(-(float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w))))).y;
// mad r5.xyz, -r3.yyyy, cb0[78].xyzx, r0.xyzx
r5.xyz=(asuint(mad(-(asfloat(r3.yyyy)),float4(_ClipPlane.x,_ClipPlane.y,_ClipPlane.z,_ClipPlane.x),asfloat(r0.xyzx)))).xyz;
// mov r5.w, l(0x00000000)
r5.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// movc r5.xyzw, r3.zzzz, r5.xyzw, r0.xyzw
r5.xyzw=(uint4((r3.zzzz).x!=0u?(r5.xyzw).x:(r0.xyzw).x,(r3.zzzz).y!=0u?(r5.xyzw).y:(r0.xyzw).y,(r3.zzzz).z!=0u?(r5.xyzw).z:(r0.xyzw).z,(r3.zzzz).w!=0u?(r5.xyzw).w:(r0.xyzw).w)).xyzw;
// movc r3.xyzw, r3.xxxx, r4.xyzw, r5.xyzw
r3.xyzw=(uint4((r3.xxxx).x!=0u?(r4.xyzw).x:(r5.xyzw).x,(r3.xxxx).y!=0u?(r4.xyzw).y:(r5.xyzw).y,(r3.xxxx).z!=0u?(r4.xyzw).z:(r5.xyzw).z,(r3.xxxx).w!=0u?(r4.xyzw).w:(r5.xyzw).w)).xyzw;
// movc r0.xyzw, r2.zzzz, r3.xyzw, r0.xyzw
r0.xyzw=(uint4((r2.zzzz).x!=0u?(r3.xyzw).x:(r0.xyzw).x,(r2.zzzz).y!=0u?(r3.xyzw).y:(r0.xyzw).y,(r2.zzzz).z!=0u?(r3.xyzw).z:(r0.xyzw).z,(r2.zzzz).w!=0u?(r3.xyzw).w:(r0.xyzw).w)).xyzw;
// add r3.xyw, -cb1[5].xyxz, cb2[3].xyxz
r3.xyw=(asuint((-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// mov r4.x, cb2[0].x
r4.x=(asuint(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0]))).x;
// mov r4.y, cb2[1].x
r4.y=(asuint(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1]))).y;
// mov r4.z, cb2[2].x
r4.z=(asuint(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2]))).z;
// mov r4.w, r3.x
r4.w=(r3.xxxx).w;
// mov r5.xyz, r0.xyzx
r5.xyz=(r0.xyzx).xyz;
// mov r5.w, l(0x3f800000)
r5.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// dp4 r0.x, r4.xyzw, r5.xyzw
r0.x=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx)).x;
// mov r4.x, cb2[0].y
r4.x=(asuint(float4(unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0]))).x;
// mov r4.y, cb2[1].y
r4.y=(asuint(float4(unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1]))).y;
// mov r4.z, cb2[2].y
r4.z=(asuint(float4(unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2]))).z;
// mov r4.w, r3.y
r4.w=(r3.yyyy).w;
// dp4 r0.y, r4.xyzw, r5.xyzw
r0.y=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx)).y;
// mov r3.x, cb2[0].z
r3.x=(asuint(float4(unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0]))).x;
// mov r3.y, cb2[1].z
r3.y=(asuint(float4(unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1]))).y;
// mov r3.z, cb2[2].z
r3.z=(asuint(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2]))).z;
// dp4 r0.z, r3.xyzw, r5.xyzw
r0.z=(asuint(dot((asfloat(r3.xyzw)).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx)).z;
// mov r3.x, cb2[0].w
r3.x=(asuint(float4(unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0]))).x;
// mov r3.y, cb2[1].w
r3.y=(asuint(float4(unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1]))).y;
// mov r3.z, cb2[2].w
r3.z=(asuint(float4(unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2]))).z;
// mov r3.w, cb2[3].w
r3.w=(asuint(float4(unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3]))).w;
// dp4 r2.z, r3.xyzw, r5.xyzw
r2.z=(asuint(dot((asfloat(r3.xyzw)).xyzw,(asfloat(r5.xyzw)).xyzw).xxxx)).z;
// mul r3.xyzw, r0.yyyy, cb3[22].xyzw
r3.xyzw=(asuint((asfloat(r0.yyyy))*(float4(unity_MatrixVPZero[0][1],unity_MatrixVPZero[1][1],unity_MatrixVPZero[2][1],unity_MatrixVPZero[3][1])))).xyzw;
// mad r3.xyzw, cb3[21].xyzw, r0.xxxx, r3.xyzw
r3.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][0],unity_MatrixVPZero[1][0],unity_MatrixVPZero[2][0],unity_MatrixVPZero[3][0]),asfloat(r0.xxxx),asfloat(r3.xyzw)))).xyzw;
// mad r3.xyzw, cb3[23].xyzw, r0.zzzz, r3.xyzw
r3.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][2],unity_MatrixVPZero[1][2],unity_MatrixVPZero[2][2],unity_MatrixVPZero[3][2]),asfloat(r0.zzzz),asfloat(r3.xyzw)))).xyzw;
// mad r3.xyzw, cb3[24].xyzw, r2.zzzz, r3.xyzw
r3.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][3],unity_MatrixVPZero[1][3],unity_MatrixVPZero[2][3],unity_MatrixVPZero[3][3]),asfloat(r2.zzzz),asfloat(r3.xyzw)))).xyzw;
// lt r0.x, cb0[76].y, l(0x3f733333)
r0.x=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).x;
// and r0.x, r0.x, r2.w
r0.x=((r0.xxxx)&(r2.wwww)).x;
// mul r0.y, cb0[107].w, cb1[6].x
r0.y=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).y;
// mul r4.x, r3.w, cb0[107].z
r4.x=(asuint((asfloat(r3.wwww))*(float4(_mhyJittered.z,_mhyJittered.z,_mhyJittered.z,_mhyJittered.z)))).x;
// mul r4.y, r3.w, r0.y
r4.y=(asuint((asfloat(r3.wwww))*(asfloat(r0.yyyy)))).y;
// mad r0.yz, r4.xxyx, l(0x00000000, 0x40000000, 0x40000000, 0x00000000), r3.xxyx
r0.yz=(asuint(mad(asfloat(r4.xxyx),asfloat(uint4(0x00000000u,0x40000000u,0x40000000u,0x00000000u)),asfloat(r3.xxyx)))).yz;
// movc r3.xy, r0.xxxx, r0.yzyy, r3.xyxx
r3.xy=(uint4((r0.xxxx).x!=0u?(r0.yzyy).x:(r3.xyxx).x,(r0.xxxx).y!=0u?(r0.yzyy).y:(r3.xyxx).y,(r0.xxxx).z!=0u?(r0.yzyy).z:(r3.xyxx).z,(r0.xxxx).w!=0u?(r0.yzyy).w:(r3.xyxx).w)).xy;
// mul r4.xyzw, r5.yyyy, cb2[1].xyzw
r4.xyzw=(asuint((asfloat(r5.yyyy))*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])))).xyzw;
// mad r4.xyzw, cb2[0].xyzw, r5.xxxx, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0]),asfloat(r5.xxxx),asfloat(r4.xyzw)))).xyzw;
// mad r4.xyzw, cb2[2].xyzw, r5.zzzz, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2]),asfloat(r5.zzzz),asfloat(r4.xyzw)))).xyzw;
// mad r4.xyzw, cb2[3].xyzw, v0.wwww, r4.xyzw
r4.xyzw=(asuint(mad(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3]),v0.wwww,asfloat(r4.xyzw)))).xyzw;
// div r0.xyz, r4.xyzx, r4.wwww
r0.xyz=(asuint((asfloat(r4.xyzx))/(asfloat(r4.wwww)))).xyz;
// add o5.xyz, -r0.xyzx, cb1[5].xyzx
o5.xyz=(asuint((-(asfloat(r0.xyzx)))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// mad o2.xy, v3.xyxx, cb0[26].xyxx, cb0[26].zwzz
o2.xy=(asuint(mad(v3.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mad o2.zw, v4.xxxy, cb0[26].xxxy, cb0[26].zzzw
o2.zw=(asuint(mad(v4.xxxy,float4(_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.x,_MainTex_ST.y),float4(_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.z,_MainTex_ST.w)))).zw;
// mul r4.xyz, r3.xywx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
r4.xyz=(asuint((asfloat(r3.xywx))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// mul r4.w, r4.y, cb1[6].x
r4.w=(asuint((asfloat(r4.yyyy))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).w;
// add o4.xy, r4.zzzz, r4.xwxx
o4.xy=(asuint((asfloat(r4.zzzz))+(asfloat(r4.xwxx)))).xy;
// dp3 r0.x, v1.xyzx, cb2[4].xyzx
r0.x=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0])).xyz).xxxx)).x;
// dp3 r0.y, v1.xyzx, cb2[5].xyzx
r0.y=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])).xyz).xxxx)).y;
// dp3 r0.z, v1.xyzx, cb2[6].xyzx
r0.z=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2])).xyz).xxxx)).z;
// dp3 r2.z, r0.xyzx, r0.xyzx
r2.z=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).z;
// rsq r2.z, r2.z
r2.z=(asuint(rsqrt(asfloat(r2.zzzz)))).z;
// mul r0.xyz, r0.xyzx, r2.zzzz
r0.xyz=(asuint((asfloat(r0.xyzx))*(asfloat(r2.zzzz)))).xyz;
// dp3 r1.y, r0.xyzx, r1.yzwy
r1.y=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r1.yzwy)).xyz).xxxx)).y;
// mad o3.w, r1.y, l(0x3efeb852), l(0x3f000000)
o3.w=(asuint(mad(asfloat(r1.yyyy),asfloat(uint4(0x3efeb852u,0x3efeb852u,0x3efeb852u,0x3efeb852u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// dp3 r4.x, r5.xyzx, cb2[4].xyzx
r4.x=(asuint(dot((asfloat(r5.xyzx)).xyz,(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0])).xyz).xxxx)).x;
// dp3 r4.y, r5.xyzx, cb2[5].xyzx
r4.y=(asuint(dot((asfloat(r5.xyzx)).xyz,(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])).xyz).xxxx)).y;
// dp3 r4.z, r5.xyzx, cb2[6].xyzx
r4.z=(asuint(dot((asfloat(r5.xyzx)).xyz,(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2])).xyz).xxxx)).z;
// dp3 r1.y, r4.xyzx, r4.xyzx
r1.y=(asuint(dot((asfloat(r4.xyzx)).xyz,(asfloat(r4.xyzx)).xyz).xxxx)).y;
// rsq r1.y, r1.y
r1.y=(asuint(rsqrt(asfloat(r1.yyyy)))).y;
// mul o3.xyz, r1.yyyy, r4.xyzx
o3.xyz=(asuint((asfloat(r1.yyyy))*(asfloat(r4.xyzx)))).xyz;
// min r1.y, |r2.x|, |r2.y|
r1.y=(asuint(min(abs(asfloat(r2.xxxx)),abs(asfloat(r2.yyyy))))).y;
// max r1.z, |r2.x|, |r2.y|
r1.z=(asuint(max(abs(asfloat(r2.xxxx)),abs(asfloat(r2.yyyy))))).z;
// div r1.z, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r1.z
r1.z=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r1.zzzz)))).z;
// mul r1.y, r1.z, r1.y
r1.y=(asuint((asfloat(r1.zzzz))*(asfloat(r1.yyyy)))).y;
// mul r1.z, r1.y, r1.y
r1.z=(asuint((asfloat(r1.yyyy))*(asfloat(r1.yyyy)))).z;
// mad r1.w, r1.z, l(0x3caaae5f), l(0xbdae5a36)
r1.w=(asuint(mad(asfloat(r1.zzzz),asfloat(uint4(0x3caaae5fu,0x3caaae5fu,0x3caaae5fu,0x3caaae5fu)),asfloat(uint4(0xbdae5a36u,0xbdae5a36u,0xbdae5a36u,0xbdae5a36u))))).w;
// mad r1.w, r1.z, r1.w, l(0x3e3876e2)
r1.w=(asuint(mad(asfloat(r1.zzzz),asfloat(r1.wwww),asfloat(uint4(0x3e3876e2u,0x3e3876e2u,0x3e3876e2u,0x3e3876e2u))))).w;
// mad r1.w, r1.z, r1.w, l(0xbea91d04)
r1.w=(asuint(mad(asfloat(r1.zzzz),asfloat(r1.wwww),asfloat(uint4(0xbea91d04u,0xbea91d04u,0xbea91d04u,0xbea91d04u))))).w;
// mad r1.z, r1.z, r1.w, l(0x3f7ff738)
r1.z=(asuint(mad(asfloat(r1.zzzz),asfloat(r1.wwww),asfloat(uint4(0x3f7ff738u,0x3f7ff738u,0x3f7ff738u,0x3f7ff738u))))).z;
// mul r1.w, r1.z, r1.y
r1.w=(asuint((asfloat(r1.zzzz))*(asfloat(r1.yyyy)))).w;
// lt r2.z, |r2.x|, |r2.y|
r2.z=(uint4((abs(asfloat(r2.xxxx)))<(abs(asfloat(r2.yyyy))))*0xffffffffu).z;
// mad r1.w, r1.w, l(0xc0000000), l(0x3fc90fdb)
r1.w=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x3fc90fdbu,0x3fc90fdbu,0x3fc90fdbu,0x3fc90fdbu))))).w;
// and r1.w, r2.z, r1.w
r1.w=((r2.zzzz)&(r1.wwww)).w;
// mad r1.y, r1.y, r1.z, r1.w
r1.y=(asuint(mad(asfloat(r1.yyyy),asfloat(r1.zzzz),asfloat(r1.wwww)))).y;
// lt r1.z, r2.x, -r2.x
r1.z=(uint4((asfloat(r2.xxxx))<(-(asfloat(r2.xxxx))))*0xffffffffu).z;
// and r1.z, r1.z, l(0xc0490fdb)
r1.z=((r1.zzzz)&(uint4(0xc0490fdbu,0xc0490fdbu,0xc0490fdbu,0xc0490fdbu))).z;
// add r1.y, r1.z, r1.y
r1.y=(asuint((asfloat(r1.zzzz))+(asfloat(r1.yyyy)))).y;
// min r1.z, r2.x, r2.y
r1.z=(asuint(min(asfloat(r2.xxxx),asfloat(r2.yyyy)))).z;
// max r1.w, r2.x, r2.y
r1.w=(asuint(max(asfloat(r2.xxxx),asfloat(r2.yyyy)))).w;
// lt r1.z, r1.z, -r1.z
r1.z=(uint4((asfloat(r1.zzzz))<(-(asfloat(r1.zzzz))))*0xffffffffu).z;
// ge r1.w, r1.w, -r1.w
r1.w=(uint4((asfloat(r1.wwww))>=(-(asfloat(r1.wwww))))*0xffffffffu).w;
// and r1.z, r1.w, r1.z
r1.z=((r1.wwww)&(r1.zzzz)).z;
// movc r1.y, r1.z, -r1.y, r1.y
r1.y=(uint4((r1.zzzz).x!=0u?((r1.yyyy^0x80000000u)).x:(r1.yyyy).x,(r1.zzzz).y!=0u?((r1.yyyy^0x80000000u)).y:(r1.yyyy).y,(r1.zzzz).z!=0u?((r1.yyyy^0x80000000u)).z:(r1.yyyy).z,(r1.zzzz).w!=0u?((r1.yyyy^0x80000000u)).w:(r1.yyyy).w)).y;
// lt r1.z, l(0x00000000), -r1.y
r1.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(-(asfloat(r1.yyyy))))*0xffffffffu).z;
// mul r1.y, r1.y, l(0xbea2f984)
r1.y=(asuint((asfloat(r1.yyyy))*(asfloat(uint4(0xbea2f984u,0xbea2f984u,0xbea2f984u,0xbea2f984u))))).y;
// max r1.w, cb0[45].x, l(0x00000000)
r1.w=(asuint(max(float4(_FaceMapRotateOffset,_FaceMapRotateOffset,_FaceMapRotateOffset,_FaceMapRotateOffset),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).w;
// add r2.x, cb0[45].x, l(0x3f800000)
r2.x=(asuint((float4(_FaceMapRotateOffset,_FaceMapRotateOffset,_FaceMapRotateOffset,_FaceMapRotateOffset))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// min r2.x, r2.x, l(0x3f800000)
r2.x=(asuint(min(asfloat(r2.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// add r2.x, -r1.w, r2.x
r2.x=(asuint((-(asfloat(r1.wwww)))+(asfloat(r2.xxxx)))).x;
// add r1.y, -r1.w, |r1.y|
r1.y=(asuint((-(asfloat(r1.wwww)))+(abs(asfloat(r1.yyyy))))).y;
// div r1.w, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r2.x
r1.w=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r2.xxxx)))).w;
// mul_sat r1.y, r1.w, r1.y
r1.y=(asuint(saturate((asfloat(r1.wwww))*(asfloat(r1.yyyy))))).y;
// mad r1.w, r1.y, l(0xc0000000), l(0x40400000)
r1.w=(asuint(mad(asfloat(r1.yyyy),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).w;
// mul r1.y, r1.y, r1.y
r1.y=(asuint((asfloat(r1.yyyy))*(asfloat(r1.yyyy)))).y;
// mul r1.y, r1.y, r1.w
r1.y=(asuint((asfloat(r1.yyyy))*(asfloat(r1.wwww)))).y;
// max r1.y, r1.y, l(0x38d1b717)
r1.y=(asuint(max(asfloat(r1.yyyy),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).y;
// min o7.z, r1.y, l(0x3f7ff972)
o7.z=(asuint(min(asfloat(r1.yyyy),asfloat(uint4(0x3f7ff972u,0x3f7ff972u,0x3f7ff972u,0x3f7ff972u))))).z;
// mad r1.yw, v3.xxxy, l(0x00000000, 0xbf800000, 0x00000000, 0x3f800000), l(0x00000000, 0x3f800000, 0x00000000, 0x00000000)
r1.yw=(asuint(mad(v3.xxxy,asfloat(uint4(0x00000000u,0xbf800000u,0x00000000u,0x3f800000u)),asfloat(uint4(0x00000000u,0x3f800000u,0x00000000u,0x00000000u))))).yw;
// movc o7.xy, r1.zzzz, r1.ywyy, v3.xyxx
o7.xy=(uint4((r1.zzzz).x!=0u?(r1.ywyy).x:(asuint(v3.xyxx)).x,(r1.zzzz).y!=0u?(r1.ywyy).y:(asuint(v3.xyxx)).y,(r1.zzzz).z!=0u?(r1.ywyy).z:(asuint(v3.xyxx)).z,(r1.zzzz).w!=0u?(r1.ywyy).w:(asuint(v3.xyxx)).w)).xy;
// mov o0.xyzw, r3.xyzw
o0.xyzw=(r3.xyzw).xyzw;
// mov o1.xyz, v5.xyzx
o1.xyz=(asuint(v5.xyzx)).xyz;
// mov o1.w, r0.w
o1.w=(r0.wwww).w;
// mov o4.zw, r3.zzzw
o4.zw=(r3.zzzw).zw;
// mov o8.xyz, r0.xyzx
o8.xyz=(r0.xyzx).xyz;
// mov o6.y, r1.x
o6.y=(r1.xxxx).y;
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
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,r8=0,r9=0,r10=0,r11=0,r12=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// ne r0.xy, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[76].wxww
r0.xy=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseClipPlane,_UsingDitherAlpha,_UseClipPlane,_UseClipPlane)))*0xffffffffu).xy;
// add r0.z, v1.w, l(0xbc23d70a)
r0.z=(asuint((v1.wwww)+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).z;
// lt r0.z, r0.z, l(0x00000000)
r0.z=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).z;
// and r0.x, r0.x, r0.z
r0.x=((r0.xxxx)&(r0.zzzz)).x;
// discard_nz r0.x
if((r0.xxxx).x!=0u) discard;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// lt r0.x, cb0[76].y, l(0x3f733333)
r0.x=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// div r0.xy, v4.yxyy, v4.wwww
r0.xy=(asuint((v4.yxyy)/(v4.wwww))).xy;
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
// dp4 r1.x, cb0[8].xyzw, icb[r0.y + 0].xyzw
r1.x=(asuint(dot((float4(_DITHERMATRIX[0][0],_DITHERMATRIX[1][0],_DITHERMATRIX[2][0],_DITHERMATRIX[3][0])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).x;
// dp4 r1.y, cb0[9].xyzw, icb[r0.y + 0].xyzw
r1.y=(asuint(dot((float4(_DITHERMATRIX[0][1],_DITHERMATRIX[1][1],_DITHERMATRIX[2][1],_DITHERMATRIX[3][1])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).y;
// dp4 r1.z, cb0[10].xyzw, icb[r0.y + 0].xyzw
r1.z=(asuint(dot((float4(_DITHERMATRIX[0][2],_DITHERMATRIX[1][2],_DITHERMATRIX[2][2],_DITHERMATRIX[3][2])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).z;
// dp4 r1.w, cb0[11].xyzw, icb[r0.y + 0].xyzw
r1.w=(asuint(dot((float4(_DITHERMATRIX[0][3],_DITHERMATRIX[1][3],_DITHERMATRIX[2][3],_DITHERMATRIX[3][3])).xyzw,(NativeIdentity[r0.y+0].xyzw).xyzw).xxxx)).w;
// dp4 r0.x, r1.xyzw, icb[r0.x + 0].xyzw
r0.x=(asuint(dot((asfloat(r1.xyzw)).xyzw,(NativeIdentity[r0.x+0].xyzw).xyzw).xxxx)).x;
// mad r0.x, cb0[76].y, l(0x41880000), -r0.x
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
// dp3 r0.x, v5.xyzx, v5.xyzx
r0.x=(asuint(dot((v5.xyzx).xyz,(v5.xyzx).xyz).xxxx)).x;
// rsq r0.x, r0.x
r0.x=(asuint(rsqrt(asfloat(r0.xxxx)))).x;
// mul r0.yzw, r0.xxxx, v5.xxyz
r0.yzw=(asuint((asfloat(r0.xxxx))*(v5.xxyz))).yzw;
// lt r1.xy, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb0[95].wwww
r1.xy=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).xy;
// ne r1.zw, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v6.yyyx
r1.zw=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v6.yyyx))*0xffffffffu).zw;
// movc r2.xyz, r1.zzzz, cb0[96].xyzx, cb0[95].xyzx
r2.xyz=(uint4((r1.zzzz).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).x,(r1.zzzz).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).y,(r1.zzzz).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).z,(r1.zzzz).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).w)).xyz;
// movc r2.xyz, r1.xxxx, r2.xyzx, cb0[91].xyzx
r2.xyz=(uint4((r1.xxxx).x!=0u?(r2.xyzx).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).x,(r1.xxxx).y!=0u?(r2.xyzx).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).y,(r1.xxxx).z!=0u?(r2.xyzx).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).z,(r1.xxxx).w!=0u?(r2.xyzx).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z,mhy_AvatarLightDir.x))).w)).xyz;
// mad r2.xyz, v5.xyzx, r0.xxxx, r2.xyzx
r2.xyz=(asuint(mad(v5.xyzx,asfloat(r0.xxxx),asfloat(r2.xyzx)))).xyz;
// dp3 r0.x, r2.xyzx, r2.xyzx
r0.x=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).x;
// rsq r0.x, r0.x
r0.x=(asuint(rsqrt(asfloat(r0.xxxx)))).x;
// mul r2.xyz, r0.xxxx, r2.xyzx
r2.xyz=(asuint((asfloat(r0.xxxx))*(asfloat(r2.xyzx)))).xyz;
// add r0.x, cb0[76].z, l(0xbf800000)
r0.x=(asuint((float4(_TextureBiasWhenDithering,_TextureBiasWhenDithering,_TextureBiasWhenDithering,_TextureBiasWhenDithering))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).x;
// sample_b_indexable(texture2d)(float,float,float,float) r3.xyzw, v2.xyxx, t0.xyzw, s0, r0.x
r3.xyzw=(asuint((_MainTex.SampleBias(sampler_MainTex,(v2.xyxx).xy,(asfloat(r0.xxxx)).x)).xyzw)).xyzw;
// eq r4.xyz, cb0[28].xxxx, l(0x40400000, 0x3f800000, 0x40000000, 0x00000000)
r4.xyz=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x40400000u,0x3f800000u,0x40000000u,0x00000000u))))*0xffffffffu).xyz;
// mul r1.x, r3.w, cb0[41].w
r1.x=(asuint((asfloat(r3.wwww))*(float4(_FaceBlushStrength,_FaceBlushStrength,_FaceBlushStrength,_FaceBlushStrength)))).x;
// add r5.xyz, -r3.xyzx, cb0[42].xyzx
r5.xyz=(asuint((-(asfloat(r3.xyzx)))+(float4(_FaceBlushColor.x,_FaceBlushColor.y,_FaceBlushColor.z,_FaceBlushColor.x)))).xyz;
// mad r5.xyz, r1.xxxx, r5.xyzx, r3.xyzx
r5.xyz=(asuint(mad(asfloat(r1.xxxx),asfloat(r5.xyzx),asfloat(r3.xyzx)))).xyz;
// movc r3.xyz, r4.xxxx, r5.xyzx, r3.xyzx
r3.xyz=(uint4((r4.xxxx).x!=0u?(r5.xyzx).x:(r3.xyzx).x,(r4.xxxx).y!=0u?(r5.xyzx).y:(r3.xyzx).y,(r4.xxxx).z!=0u?(r5.xyzx).z:(r3.xyzx).z,(r4.xxxx).w!=0u?(r5.xyzx).w:(r3.xyzx).w)).xyz;
// add r1.x, r3.w, -cb0[28].y
r1.x=(asuint((asfloat(r3.wwww))+(-(float4(_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff))))).x;
// lt r1.x, r1.x, l(0x00000000)
r1.x=(uint4((asfloat(r1.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// and r1.x, r4.y, r1.x
r1.x=((r4.yyyy)&(r1.xxxx)).x;
// discard_nz r1.x
if((r1.xxxx).x!=0u) discard;
// sample_b_indexable(texture2d)(float,float,float,float) r5.xyzw, v2.xyxx, t1.xyzw, s1, r0.x
r5.xyzw=(asuint((_LightMapTex.SampleBias(sampler_LightMapTex,(v2.xyxx).xy,(asfloat(r0.xxxx)).x)).xyzw)).xyzw;
// ne r1.xz, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[35].xxyx
r1.xz=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseLightMapColorAO,_UseLightMapColorAO,_UseVertexColorAO,_UseLightMapColorAO)))*0xffffffffu).xz;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[52].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2)))*0xffffffffu).x;
// ge r6.xyzw, r5.wwww, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r6.xyzw=(uint4((asfloat(r5.wwww))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r0.x, r0.x, r6.x
r0.x=((r0.xxxx)&(r6.xxxx)).x;
// movc r0.x, r0.x, l(0x40000000), l(0x3f800000)
r0.x=(uint4((r0.xxxx).x!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r0.xxxx).y!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r0.xxxx).z!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r0.xxxx).w!=0u?(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u)).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).x;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[57].w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)))*0xffffffffu).w;
// and r2.w, r6.y, r2.w
r2.w=((r6.yyyy)&(r2.wwww)).w;
// lt r4.xyw, r5.wwww, l(0x3f19999a, 0x3ecccccd, 0x00000000, 0x3f4ccccd)
r4.xyw=(uint4((asfloat(r5.wwww))<(asfloat(uint4(0x3f19999au,0x3ecccccdu,0x00000000u,0x3f4ccccdu))))*0xffffffffu).xyw;
// and r2.w, r2.w, r4.x
r2.w=((r2.wwww)&(r4.xxxx)).w;
// movc r0.x, r2.w, l(0x40400000), r0.x
r0.x=(uint4((r2.wwww).x!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).x:(r0.xxxx).x,(r2.wwww).y!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).y:(r0.xxxx).y,(r2.wwww).z!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).z:(r0.xxxx).z,(r2.wwww).w!=0u?(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)).w:(r0.xxxx).w)).x;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[63].w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))*0xffffffffu).w;
// and r2.w, r6.z, r2.w
r2.w=((r6.zzzz)&(r2.wwww)).w;
// and r2.w, r4.y, r2.w
r2.w=((r4.yyyy)&(r2.wwww)).w;
// movc r0.x, r2.w, l(0x40800000), r0.x
r0.x=(uint4((r2.wwww).x!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).x:(r0.xxxx).x,(r2.wwww).y!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).y:(r0.xxxx).y,(r2.wwww).z!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).z:(r0.xxxx).z,(r2.wwww).w!=0u?(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)).w:(r0.xxxx).w)).x;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[69].w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))*0xffffffffu).w;
// and r2.w, r6.w, r2.w
r2.w=((r6.wwww)&(r2.wwww)).w;
// and r2.w, r4.w, r2.w
r2.w=((r4.wwww)&(r2.wwww)).w;
// movc r0.x, r2.w, l(0x40a00000), r0.x
r0.x=(uint4((r2.wwww).x!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).x:(r0.xxxx).x,(r2.wwww).y!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).y:(r0.xxxx).y,(r2.wwww).z!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).z:(r0.xxxx).z,(r2.wwww).w!=0u?(uint4(0x40a00000u,0x40a00000u,0x40a00000u,0x40a00000u)).w:(r0.xxxx).w)).x;
// eq r6.xyzw, r0.xxxx, l(0x40000000, 0x40400000, 0x40800000, 0x40a00000)
r6.xyzw=(uint4((asfloat(r0.xxxx))==(asfloat(uint4(0x40000000u,0x40400000u,0x40800000u,0x40a00000u))))*0xffffffffu).xyzw;
// movc r4.xyw, r6.xxxx, cb0[52].yzyw, cb0[25].xyxz
r4.xyw=(uint4((r6.xxxx).x!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).x:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).x,(r6.xxxx).y!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).y:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).y,(r6.xxxx).z!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).z:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).z,(r6.xxxx).w!=0u?(asuint(float4(_Color2.x,_Color2.y,_Color2.x,_Color2.z))).w:(asuint(float4(_Color.x,_Color.y,_Color.x,_Color.z))).w)).xyw;
// movc r4.xyw, r6.yyyy, cb0[58].xyxz, r4.xyxw
r4.xyw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).x:(r4.xyxw).x,(r6.yyyy).y!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).y:(r4.xyxw).y,(r6.yyyy).z!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).z:(r4.xyxw).z,(r6.yyyy).w!=0u?(asuint(float4(_Color3.x,_Color3.y,_Color3.x,_Color3.z))).w:(r4.xyxw).w)).xyw;
// movc r4.xyw, r6.zzzz, cb0[64].xyxz, r4.xyxw
r4.xyw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).x:(r4.xyxw).x,(r6.zzzz).y!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).y:(r4.xyxw).y,(r6.zzzz).z!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).z:(r4.xyxw).z,(r6.zzzz).w!=0u?(asuint(float4(_Color4.x,_Color4.y,_Color4.x,_Color4.z))).w:(r4.xyxw).w)).xyw;
// movc r4.xyw, r6.wwww, cb0[70].xyxz, r4.xyxw
r4.xyw=(uint4((r6.wwww).x!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).x:(r4.xyxw).x,(r6.wwww).y!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).y:(r4.xyxw).y,(r6.wwww).z!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).z:(r4.xyxw).z,(r6.wwww).w!=0u?(asuint(float4(_Color5.x,_Color5.y,_Color5.x,_Color5.z))).w:(r4.xyxw).w)).xyw;
// mul r3.xyz, r3.xyzx, r4.xywx
r3.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r4.xywx)))).xyz;
// lt r2.w, l(0x3c23d70a), r3.w
r2.w=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r3.wwww)))*0xffffffffu).w;
// and r2.w, r2.w, r4.z
r2.w=((r2.wwww)&(r4.zzzz)).w;
// and r3.w, r3.w, r2.w
r3.w=((r3.wwww)&(r2.wwww)).w;
// sample_indexable(texture2d)(float,float,float,float) r4.x, v7.xyxx, t2.wxyz, s2
r4.x=(asuint((_FaceMapTex.Sample(sampler_FaceMapTex,(v7.xyxx).xy)).wxyz)).x;
// max r4.y, cb0[45].y, l(0x358637bd)
r4.y=(asuint(max(float4(_FaceMapSoftness,_FaceMapSoftness,_FaceMapSoftness,_FaceMapSoftness),asfloat(uint4(0x358637bdu,0x358637bdu,0x358637bdu,0x358637bdu))))).y;
// add r4.z, -r4.y, v7.z
r4.z=(asuint((-(asfloat(r4.yyyy)))+(v7.zzzz))).z;
// max r4.z, r4.z, l(0x38d1b717)
r4.z=(asuint(max(asfloat(r4.zzzz),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).z;
// add r4.y, r4.y, v7.z
r4.y=(asuint((asfloat(r4.yyyy))+(v7.zzzz))).y;
// min r4.yz, r4.yyzy, l(0x00000000, 0x3f7ff972, 0x3f7fb7e9, 0x00000000)
r4.yz=(asuint(min(asfloat(r4.yyzy),asfloat(uint4(0x00000000u,0x3f7ff972u,0x3f7fb7e9u,0x00000000u))))).yz;
// add r4.xy, -r4.zzzz, r4.xyxx
r4.xy=(asuint((-(asfloat(r4.zzzz)))+(asfloat(r4.xyxx)))).xy;
// div r4.y, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r4.y
r4.y=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r4.yyyy)))).y;
// mul_sat r4.x, r4.y, r4.x
r4.x=(asuint(saturate((asfloat(r4.yyyy))*(asfloat(r4.xxxx))))).x;
// mad r4.y, r4.x, l(0xc0000000), l(0x40400000)
r4.y=(asuint(mad(asfloat(r4.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).y;
// mul r4.x, r4.x, r4.x
r4.x=(asuint((asfloat(r4.xxxx))*(asfloat(r4.xxxx)))).x;
// mul r4.z, r4.x, r4.y
r4.z=(asuint((asfloat(r4.xxxx))*(asfloat(r4.yyyy)))).z;
// add r4.w, r5.y, l(0xbf000000)
r4.w=(asuint((asfloat(r5.yyyy))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).w;
// movc r1.x, r1.x, r4.w, l(0x3f000000)
r1.x=(uint4((r1.xxxx).x!=0u?(r4.wwww).x:(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).x,(r1.xxxx).y!=0u?(r4.wwww).y:(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).y,(r1.xxxx).z!=0u?(r4.wwww).z:(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).z,(r1.xxxx).w!=0u?(r4.wwww).w:(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)).w)).x;
// dp2 r1.x, r1.xxxx, |r1.xxxx|
r1.x=(asuint(dot((asfloat(r1.xxxx)).xy,(abs(asfloat(r1.xxxx))).xy).xxxx)).x;
// add r1.x, r1.x, l(0x3f000000)
r1.x=(asuint((asfloat(r1.xxxx))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// mul r4.w, r1.x, v1.x
r4.w=(asuint((asfloat(r1.xxxx))*(v1.xxxx))).w;
// movc r1.x, r1.z, r4.w, r1.x
r1.x=(uint4((r1.zzzz).x!=0u?(r4.wwww).x:(r1.xxxx).x,(r1.zzzz).y!=0u?(r4.wwww).y:(r1.xxxx).y,(r1.zzzz).z!=0u?(r4.wwww).z:(r1.xxxx).z,(r1.zzzz).w!=0u?(r4.wwww).w:(r1.xxxx).w)).x;
// lt r1.z, r1.x, l(0x3d4ccccd)
r1.z=(uint4((asfloat(r1.xxxx))<(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))*0xffffffffu).z;
// lt r4.w, l(0x3f733333), r1.x
r4.w=(uint4((asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u)))<(asfloat(r1.xxxx)))*0xffffffffu).w;
// add r1.x, r1.x, v3.w
r1.x=(asuint((asfloat(r1.xxxx))+(v3.wwww))).x;
// mul r1.x, r1.x, l(0x3f000000)
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// movc r1.x, r4.w, l(0x3f800000), r1.x
r1.x=(uint4((r4.wwww).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r1.xxxx).x,(r4.wwww).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r1.xxxx).y,(r4.wwww).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r1.xxxx).z,(r4.wwww).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r1.xxxx).w)).x;
// movc r1.x, r1.z, l(0x00000000), r1.x
r1.x=(uint4((r1.zzzz).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r1.xxxx).x,(r1.zzzz).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r1.xxxx).y,(r1.zzzz).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r1.xxxx).z,(r1.zzzz).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r1.xxxx).w)).x;
// lt r1.z, r1.x, cb0[35].z
r1.z=(uint4((asfloat(r1.xxxx))<(float4(_LightArea,_LightArea,_LightArea,_LightArea)))*0xffffffffu).z;
// if_nz r1.z
if((r1.zzzz).x!=0u) {
// ne r1.z, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[38].z
r1.z=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).z;
// movc r7.x, r6.x, cb0[57].y, cb0[38].w
r7.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).x:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).x,(r6.xxxx).y!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).y:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).y,(r6.xxxx).z!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).z:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).z,(r6.xxxx).w!=0u?(asuint(float4(_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2,_ShadowTransitionRange2))).w:(asuint(float4(_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange,_ShadowTransitionRange))).w)).x;
// movc r7.y, r6.x, cb0[57].z, cb0[39].x
r7.y=(uint4((r6.xxxx).x!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).x:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).x,(r6.xxxx).y!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).y:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).y,(r6.xxxx).z!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).z:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).z,(r6.xxxx).w!=0u?(asuint(float4(_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2,_ShadowTransitionSoftness2))).w:(asuint(float4(_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness,_ShadowTransitionSoftness))).w)).y;
// movc r5.yw, r6.yyyy, cb0[63].yyyz, r7.xxxy
r5.yw=(uint4((r6.yyyy).x!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).x:(r7.xxxy).x,(r6.yyyy).y!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).y:(r7.xxxy).y,(r6.yyyy).z!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).z:(r7.xxxy).z,(r6.yyyy).w!=0u?(asuint(float4(_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionRange3,_ShadowTransitionSoftness3))).w:(r7.xxxy).w)).yw;
// movc r5.yw, r6.zzzz, cb0[69].yyyz, r5.yyyw
r5.yw=(uint4((r6.zzzz).x!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).x:(r5.yyyw).x,(r6.zzzz).y!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).y:(r5.yyyw).y,(r6.zzzz).z!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).z:(r5.yyyw).z,(r6.zzzz).w!=0u?(asuint(float4(_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionRange4,_ShadowTransitionSoftness4))).w:(r5.yyyw).w)).yw;
// movc r5.yw, r6.wwww, cb0[75].yyyz, r5.yyyw
r5.yw=(uint4((r6.wwww).x!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).x:(r5.yyyw).x,(r6.wwww).y!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).y:(r5.yyyw).y,(r6.wwww).z!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).z:(r5.yyyw).z,(r6.wwww).w!=0u?(asuint(float4(_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionRange5,_ShadowTransitionSoftness5))).w:(r5.yyyw).w)).yw;
// add r1.x, -r1.x, cb0[35].z
r1.x=(asuint((-(asfloat(r1.xxxx)))+(float4(_LightArea,_LightArea,_LightArea,_LightArea)))).x;
// div r1.x, r1.x, r5.y
r1.x=(asuint((asfloat(r1.xxxx))/(asfloat(r5.yyyy)))).x;
// ge r4.w, r1.x, l(0x3f800000)
r4.w=(uint4((asfloat(r1.xxxx))>=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// add r1.x, r1.x, l(0x3c23d70a)
r1.x=(asuint((asfloat(r1.xxxx))+(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).x;
// log r1.x, r1.x
r1.x=(asuint(log2(asfloat(r1.xxxx)))).x;
// mul r1.x, r1.x, r5.w
r1.x=(asuint((asfloat(r1.xxxx))*(asfloat(r5.wwww)))).x;
// exp r1.x, r1.x
r1.x=(asuint(exp2(asfloat(r1.xxxx)))).x;
// min r1.x, r1.x, l(0x3f800000)
r1.x=(asuint(min(asfloat(r1.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r1.x, r4.w, l(0x3f800000), r1.x
r1.x=(uint4((r4.wwww).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r1.xxxx).x,(r4.wwww).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r1.xxxx).y,(r4.wwww).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r1.xxxx).z,(r4.wwww).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r1.xxxx).w)).x;
// movc r1.x, r1.z, r1.x, l(0x3f800000)
r1.x=(uint4((r1.zzzz).x!=0u?(r1.xxxx).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r1.zzzz).y!=0u?(r1.xxxx).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r1.zzzz).z!=0u?(r1.xxxx).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r1.zzzz).w!=0u?(r1.xxxx).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).x;
// mov r1.z, l(0x00000000)
r1.z=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z;
// else
} else {
// mov r1.xz, l(0x00000000,0x00000000,0x3f800000,0x00000000)
r1.xz=(uint4(0x00000000u,0x00000000u,0x3f800000u,0x00000000u)).xz;
// endif
}
// lt r4.w, l(0x3f000000), r5.x
r4.w=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(asfloat(r5.xxxx)))*0xffffffffu).w;
// min r4.z, r4.z, r1.z
r4.z=(asuint(min(asfloat(r4.zzzz),asfloat(r1.zzzz)))).z;
// movc r1.z, r4.w, r4.z, r1.z
r1.z=(uint4((r4.wwww).x!=0u?(r4.zzzz).x:(r1.zzzz).x,(r4.wwww).y!=0u?(r4.zzzz).y:(r1.zzzz).y,(r4.wwww).z!=0u?(r4.zzzz).z:(r1.zzzz).z,(r4.wwww).w!=0u?(r4.zzzz).w:(r1.zzzz).w)).z;
// add r1.z, -r1.z, l(0x3f800000)
r1.z=(asuint((-(asfloat(r1.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// lt r4.z, l(0x3727c5ac), v6.x
r4.z=(uint4((asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu)))<(v6.xxxx))*0xffffffffu).z;
// lt r4.w, l(0x3f000000), cb0[91].w
r4.w=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w)))*0xffffffffu).w;
// add r5.y, cb0[90].w, cb0[90].w
r5.y=(asuint((float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w))+(float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w)))).y;
// min r5.y, r5.y, l(0x3f800000)
r5.y=(asuint(min(asfloat(r5.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// movc r4.w, r4.w, r5.y, l(0x3f800000)
r4.w=(uint4((r4.wwww).x!=0u?(r5.yyyy).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r4.wwww).y!=0u?(r5.yyyy).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r4.wwww).z!=0u?(r5.yyyy).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r4.wwww).w!=0u?(r5.yyyy).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// eq r0.x, r0.x, l(0x3f800000)
r0.x=(uint4((asfloat(r0.xxxx))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// ne r5.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[36].w
r5.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).y;
// add r7.xyz, cb0[36].xyzx, -cb0[37].xyzx
r7.xyz=(asuint((float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))+(-(float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x))))).xyz;
// mad r7.xyz, cb0[88].wwww, r7.xyzx, cb0[37].xyzx
r7.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r7.xyzx),float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x)))).xyz;
// movc r7.xyz, r5.yyyy, r7.xyzx, cb0[36].xyzx
r7.xyz=(uint4((r5.yyyy).x!=0u?(r7.xyzx).x:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).x,(r5.yyyy).y!=0u?(r7.xyzx).y:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).y,(r5.yyyy).z!=0u?(r7.xyzx).z:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).z,(r5.yyyy).w!=0u?(r7.xyzx).w:(asuint(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x))).w)).xyz;
// else
} else {
// if_nz r6.x
if((r6.xxxx).x!=0u) {
// ne r5.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[36].w
r5.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).y;
// add r8.xyz, cb0[54].xyzx, -cb0[55].xyzx
r8.xyz=(asuint((float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))+(-(float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x))))).xyz;
// mad r8.xyz, cb0[88].wwww, r8.xyzx, cb0[55].xyzx
r8.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r8.xyzx),float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x)))).xyz;
// movc r7.xyz, r5.yyyy, r8.xyzx, cb0[54].xyzx
r7.xyz=(uint4((r5.yyyy).x!=0u?(r8.xyzx).x:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).x,(r5.yyyy).y!=0u?(r8.xyzx).y:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).y,(r5.yyyy).z!=0u?(r8.xyzx).z:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).z,(r5.yyyy).w!=0u?(r8.xyzx).w:(asuint(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x))).w)).xyz;
// else
} else {
// ne r5.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[36].w
r5.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex,_UseCoolShadowColorOrTex)))*0xffffffffu).y;
// add r8.xyz, cb0[60].xyzx, -cb0[61].xyzx
r8.xyz=(asuint((float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))+(-(float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x))))).xyz;
// mad r8.xyz, cb0[88].wwww, r8.xyzx, cb0[61].xyzx
r8.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r8.xyzx),float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x)))).xyz;
// movc r8.xyz, r5.yyyy, r8.xyzx, cb0[60].xyzx
r8.xyz=(uint4((r5.yyyy).x!=0u?(r8.xyzx).x:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).x,(r5.yyyy).y!=0u?(r8.xyzx).y:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).y,(r5.yyyy).z!=0u?(r8.xyzx).z:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).z,(r5.yyyy).w!=0u?(r8.xyzx).w:(asuint(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x))).w)).xyz;
// add r9.xyz, cb0[66].xyzx, -cb0[67].xyzx
r9.xyz=(asuint((float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))+(-(float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x))))).xyz;
// mad r9.xyz, cb0[88].wwww, r9.xyzx, cb0[67].xyzx
r9.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r9.xyzx),float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x)))).xyz;
// movc r9.xyz, r5.yyyy, r9.xyzx, cb0[66].xyzx
r9.xyz=(uint4((r5.yyyy).x!=0u?(r9.xyzx).x:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).x,(r5.yyyy).y!=0u?(r9.xyzx).y:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).y,(r5.yyyy).z!=0u?(r9.xyzx).z:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).z,(r5.yyyy).w!=0u?(r9.xyzx).w:(asuint(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x))).w)).xyz;
// add r10.xyz, cb0[72].xyzx, -cb0[73].xyzx
r10.xyz=(asuint((float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))+(-(float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x))))).xyz;
// mad r10.xyz, cb0[88].wwww, r10.xyzx, cb0[73].xyzx
r10.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r10.xyzx),float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x)))).xyz;
// movc r10.xyz, r5.yyyy, r10.xyzx, cb0[72].xyzx
r10.xyz=(uint4((r5.yyyy).x!=0u?(r10.xyzx).x:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).x,(r5.yyyy).y!=0u?(r10.xyzx).y:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).y,(r5.yyyy).z!=0u?(r10.xyzx).z:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).z,(r5.yyyy).w!=0u?(r10.xyzx).w:(asuint(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x))).w)).xyz;
// movc r9.xyz, r6.zzzz, r9.xyzx, r10.xyzx
r9.xyz=(uint4((r6.zzzz).x!=0u?(r9.xyzx).x:(r10.xyzx).x,(r6.zzzz).y!=0u?(r9.xyzx).y:(r10.xyzx).y,(r6.zzzz).z!=0u?(r9.xyzx).z:(r10.xyzx).z,(r6.zzzz).w!=0u?(r9.xyzx).w:(r10.xyzx).w)).xyz;
// movc r7.xyz, r6.yyyy, r8.xyzx, r9.xyzx
r7.xyz=(uint4((r6.yyyy).x!=0u?(r8.xyzx).x:(r9.xyzx).x,(r6.yyyy).y!=0u?(r8.xyzx).y:(r9.xyzx).y,(r6.yyyy).z!=0u?(r8.xyzx).z:(r9.xyzx).z,(r6.yyyy).w!=0u?(r8.xyzx).w:(r9.xyzx).w)).xyz;
// endif
}
// endif
}
// lt r5.y, r4.w, l(0x3f800000)
r5.y=(uint4((asfloat(r4.wwww))<(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// and r8.xyz, r7.xyzx, r5.yyyy
r8.xyz=((r7.xyzx)&(r5.yyyy)).xyz;
// ne r5.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[38].z
r5.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseShadowTransition,_UseShadowTransition,_UseShadowTransition,_UseShadowTransition)))*0xffffffffu).w;
// not r7.w, r1.w
r7.w=(~(r1.wwww)).w;
// and r5.w, r5.w, r7.w
r5.w=((r5.wwww)&(r7.wwww)).w;
// add r9.xyz, r7.xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r9.xyz=(asuint((asfloat(r7.xyzx))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r9.xyz, r1.xxxx, r9.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r9.xyz=(asuint(mad(asfloat(r1.xxxx),asfloat(r9.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r9.xyz, r5.wwww, r9.xyzx, r7.xyzx
r9.xyz=(uint4((r5.wwww).x!=0u?(r9.xyzx).x:(r7.xyzx).x,(r5.wwww).y!=0u?(r9.xyzx).y:(r7.xyzx).y,(r5.wwww).z!=0u?(r9.xyzx).z:(r7.xyzx).z,(r5.wwww).w!=0u?(r9.xyzx).w:(r7.xyzx).w)).xyz;
// mad r1.x, -r4.y, r4.x, l(0x3f800000)
r1.x=(asuint(mad(-(asfloat(r4.yyyy)),asfloat(r4.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// add r10.xyz, r9.xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r10.xyz=(asuint((asfloat(r9.xyzx))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r10.xyz, r1.xxxx, r10.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r10.xyz=(asuint(mad(asfloat(r1.xxxx),asfloat(r10.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r9.xyz, r1.wwww, r9.xyzx, r10.xyzx
r9.xyz=(uint4((r1.wwww).x!=0u?(r9.xyzx).x:(r10.xyzx).x,(r1.wwww).y!=0u?(r9.xyzx).y:(r10.xyzx).y,(r1.wwww).z!=0u?(r9.xyzx).z:(r10.xyzx).z,(r1.wwww).w!=0u?(r9.xyzx).w:(r10.xyzx).w)).xyz;
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), r1.z
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(asfloat(r1.zzzz)))*0xffffffffu).x;
// or r1.x, r1.x, r4.z
r1.x=((r1.xxxx)|(r4.zzzz)).x;
// mul r4.xyz, r3.xyzx, r9.xyzx
r4.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r9.xyzx)))).xyz;
// mul r9.xyz, r3.xyzx, cb0[87].xxxx
r9.xyz=(asuint((asfloat(r3.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// movc r1.xzw, r1.xxxx, r4.xxyz, r9.xxyz
r1.xzw=(uint4((r1.xxxx).x!=0u?(r4.xxyz).x:(r9.xxyz).x,(r1.xxxx).y!=0u?(r4.xxyz).y:(r9.xxyz).y,(r1.xxxx).z!=0u?(r4.xxyz).z:(r9.xxyz).z,(r1.xxxx).w!=0u?(r4.xxyz).w:(r9.xxyz).w)).xzw;
// dp3 r4.x, r1.xzwx, l(0x3e991687, 0x3f1645a2, 0x3de978d5, 0x00000000)
r4.x=(asuint(dot((asfloat(r1.xzwx)).xyz,(asfloat(uint4(0x3e991687u,0x3f1645a2u,0x3de978d5u,0x00000000u))).xyz).xxxx)).x;
// add r4.xyz, -r1.xzwx, r4.xxxx
r4.xyz=(asuint((-(asfloat(r1.xzwx)))+(asfloat(r4.xxxx)))).xyz;
// mad r1.xzw, cb0[135].xxxx, r4.xxyz, r1.xxzw
r1.xzw=(asuint(mad(float4(_UseSaturation,_UseSaturation,_UseSaturation,_UseSaturation),asfloat(r4.xxyz),asfloat(r1.xxzw)))).xzw;
// mul r4.xyz, r3.xyzx, r8.xyzx
r4.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r8.xyzx)))).xyz;
// mad r8.xyz, -r3.xyzx, r8.xyzx, r1.xzwx
r8.xyz=(asuint(mad(-(asfloat(r3.xyzx)),asfloat(r8.xyzx),asfloat(r1.xzwx)))).xyz;
// mad r4.xyz, r4.wwww, r8.xyzx, r4.xyzx
r4.xyz=(asuint(mad(asfloat(r4.wwww),asfloat(r8.xyzx),asfloat(r4.xyzx)))).xyz;
// movc r1.xzw, r5.yyyy, r4.xxyz, r1.xxzw
r1.xzw=(uint4((r5.yyyy).x!=0u?(r4.xxyz).x:(r1.xxzw).x,(r5.yyyy).y!=0u?(r4.xxyz).y:(r1.xxzw).y,(r5.yyyy).z!=0u?(r4.xxyz).z:(r1.xxzw).z,(r5.yyyy).w!=0u?(r4.xxyz).w:(r1.xxzw).w)).xzw;
// movc r4.x, r6.z, cb0[67].w, cb0[73].w
r4.x=(uint4((r6.zzzz).x!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).x:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).x,(r6.zzzz).y!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).y:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).y,(r6.zzzz).z!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).z:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).z,(r6.zzzz).w!=0u?(asuint(float4(_Shininess4,_Shininess4,_Shininess4,_Shininess4))).w:(asuint(float4(_Shininess5,_Shininess5,_Shininess5,_Shininess5))).w)).x;
// movc r4.y, r6.z, cb0[68].x, cb0[74].x
r4.y=(uint4((r6.zzzz).x!=0u?(asuint(float4(_SpecMulti4,_SpecMulti4,_SpecMulti4,_SpecMulti4))).x:(asuint(float4(_SpecMulti5,_SpecMulti5,_SpecMulti5,_SpecMulti5))).x,(r6.zzzz).y!=0u?(asuint(float4(_SpecMulti4,_SpecMulti4,_SpecMulti4,_SpecMulti4))).y:(asuint(float4(_SpecMulti5,_SpecMulti5,_SpecMulti5,_SpecMulti5))).y,(r6.zzzz).z!=0u?(asuint(float4(_SpecMulti4,_SpecMulti4,_SpecMulti4,_SpecMulti4))).z:(asuint(float4(_SpecMulti5,_SpecMulti5,_SpecMulti5,_SpecMulti5))).z,(r6.zzzz).w!=0u?(asuint(float4(_SpecMulti4,_SpecMulti4,_SpecMulti4,_SpecMulti4))).w:(asuint(float4(_SpecMulti5,_SpecMulti5,_SpecMulti5,_SpecMulti5))).w)).y;
// movc r4.x, r6.y, cb0[61].w, r4.x
r4.x=(uint4((r6.yyyy).x!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).x:(r4.xxxx).x,(r6.yyyy).y!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).y:(r4.xxxx).y,(r6.yyyy).z!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).z:(r4.xxxx).z,(r6.yyyy).w!=0u?(asuint(float4(_Shininess3,_Shininess3,_Shininess3,_Shininess3))).w:(r4.xxxx).w)).x;
// movc r4.y, r6.y, cb0[62].x, r4.y
r4.y=(uint4((r6.yyyy).x!=0u?(asuint(float4(_SpecMulti3,_SpecMulti3,_SpecMulti3,_SpecMulti3))).x:(r4.yyyy).x,(r6.yyyy).y!=0u?(asuint(float4(_SpecMulti3,_SpecMulti3,_SpecMulti3,_SpecMulti3))).y:(r4.yyyy).y,(r6.yyyy).z!=0u?(asuint(float4(_SpecMulti3,_SpecMulti3,_SpecMulti3,_SpecMulti3))).z:(r4.yyyy).z,(r6.yyyy).w!=0u?(asuint(float4(_SpecMulti3,_SpecMulti3,_SpecMulti3,_SpecMulti3))).w:(r4.yyyy).w)).y;
// movc r8.x, r6.x, cb0[55].w, r4.x
r8.x=(uint4((r6.xxxx).x!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).x:(r4.xxxx).x,(r6.xxxx).y!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).y:(r4.xxxx).y,(r6.xxxx).z!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).z:(r4.xxxx).z,(r6.xxxx).w!=0u?(asuint(float4(_Shininess2,_Shininess2,_Shininess2,_Shininess2))).w:(r4.xxxx).w)).x;
// movc r8.y, r6.x, cb0[56].x, r4.y
r8.y=(uint4((r6.xxxx).x!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).x:(r4.yyyy).x,(r6.xxxx).y!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).y:(r4.yyyy).y,(r6.xxxx).z!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).z:(r4.yyyy).z,(r6.xxxx).w!=0u?(asuint(float4(_SpecMulti2,_SpecMulti2,_SpecMulti2,_SpecMulti2))).w:(r4.yyyy).w)).y;
// movc r4.xy, r0.xxxx, cb0[41].xyxx, r8.xyxx
r4.xy=(uint4((r0.xxxx).x!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).x:(r8.xyxx).x,(r0.xxxx).y!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).y:(r8.xyxx).y,(r0.xxxx).z!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).z:(r8.xyxx).z,(r0.xxxx).w!=0u?(asuint(float4(_Shininess,_SpecMulti,_Shininess,_Shininess))).w:(r8.xyxx).w)).xy;
// dp3 r2.x, v3.xyzx, r2.xyzx
r2.x=(asuint(dot((v3.xyzx).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).x;
// max r2.x, r2.x, l(0x3a83126f)
r2.x=(asuint(max(asfloat(r2.xxxx),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).x;
// log r2.x, r2.x
r2.x=(asuint(log2(asfloat(r2.xxxx)))).x;
// mul r2.x, r2.x, r4.x
r2.x=(asuint((asfloat(r2.xxxx))*(asfloat(r4.xxxx)))).x;
// exp r2.x, r2.x
r2.x=(asuint(exp2(asfloat(r2.xxxx)))).x;
// add r2.y, -r5.z, l(0x3f800000)
r2.y=(asuint((-(asfloat(r5.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// lt r2.x, r2.y, r2.x
r2.x=(uint4((asfloat(r2.yyyy))<(asfloat(r2.xxxx)))*0xffffffffu).x;
// mul r4.xyz, r4.yyyy, cb0[39].yzwy
r4.xyz=(asuint((asfloat(r4.yyyy))*(float4(_SpecularColor.x,_SpecularColor.y,_SpecularColor.z,_SpecularColor.x)))).xyz;
// mul r4.xyz, r5.xxxx, r4.xyzx
r4.xyz=(asuint((asfloat(r5.xxxx))*(asfloat(r4.xyzx)))).xyz;
// and r4.xyz, r2.xxxx, r4.xyzx
r4.xyz=((r2.xxxx)&(r4.xyzx)).xyz;
// mul r4.xyz, r4.xyzx, cb0[87].xxxx
r4.xyz=(asuint((asfloat(r4.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// and r2.xyz, r2.xxxx, r4.xyzx
r2.xyz=((r2.xxxx)&(r4.xyzx)).xyz;
// mul r4.xyz, r3.xyzx, cb0[46].xyzx
r4.xyz=(asuint((asfloat(r3.xyzx))*(float4(_EmissionColor_MHY.x,_EmissionColor_MHY.y,_EmissionColor_MHY.z,_EmissionColor_MHY.x)))).xyz;
// mul r4.xyz, r4.xyzx, cb0[45].zzzz
r4.xyz=(asuint((asfloat(r4.xyzx))*(float4(_EmissionScaler,_EmissionScaler,_EmissionScaler,_EmissionScaler)))).xyz;
// mul r8.xyz, r4.xyzx, cb0[45].wwww
r8.xyz=(asuint((asfloat(r4.xyzx))*(float4(_EmissionScaler1,_EmissionScaler1,_EmissionScaler1,_EmissionScaler1)))).xyz;
// mul r9.xyz, r4.xyzx, cb0[53].xxxx
r9.xyz=(asuint((asfloat(r4.xyzx))*(float4(_EmissionScaler2,_EmissionScaler2,_EmissionScaler2,_EmissionScaler2)))).xyz;
// mul r10.xyz, r4.xyzx, cb0[58].wwww
r10.xyz=(asuint((asfloat(r4.xyzx))*(float4(_EmissionScaler3,_EmissionScaler3,_EmissionScaler3,_EmissionScaler3)))).xyz;
// mul r11.xyz, r4.xyzx, cb0[64].wwww
r11.xyz=(asuint((asfloat(r4.xyzx))*(float4(_EmissionScaler4,_EmissionScaler4,_EmissionScaler4,_EmissionScaler4)))).xyz;
// mul r12.xyz, r4.xyzx, cb0[70].wwww
r12.xyz=(asuint((asfloat(r4.xyzx))*(float4(_EmissionScaler5,_EmissionScaler5,_EmissionScaler5,_EmissionScaler5)))).xyz;
// movc r4.xyz, r6.wwww, r12.xyzx, r4.xyzx
r4.xyz=(uint4((r6.wwww).x!=0u?(r12.xyzx).x:(r4.xyzx).x,(r6.wwww).y!=0u?(r12.xyzx).y:(r4.xyzx).y,(r6.wwww).z!=0u?(r12.xyzx).z:(r4.xyzx).z,(r6.wwww).w!=0u?(r12.xyzx).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r6.zzzz, r11.xyzx, r4.xyzx
r4.xyz=(uint4((r6.zzzz).x!=0u?(r11.xyzx).x:(r4.xyzx).x,(r6.zzzz).y!=0u?(r11.xyzx).y:(r4.xyzx).y,(r6.zzzz).z!=0u?(r11.xyzx).z:(r4.xyzx).z,(r6.zzzz).w!=0u?(r11.xyzx).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r6.yyyy, r10.xyzx, r4.xyzx
r4.xyz=(uint4((r6.yyyy).x!=0u?(r10.xyzx).x:(r4.xyzx).x,(r6.yyyy).y!=0u?(r10.xyzx).y:(r4.xyzx).y,(r6.yyyy).z!=0u?(r10.xyzx).z:(r4.xyzx).z,(r6.yyyy).w!=0u?(r10.xyzx).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r6.xxxx, r9.xyzx, r4.xyzx
r4.xyz=(uint4((r6.xxxx).x!=0u?(r9.xyzx).x:(r4.xyzx).x,(r6.xxxx).y!=0u?(r9.xyzx).y:(r4.xyzx).y,(r6.xxxx).z!=0u?(r9.xyzx).z:(r4.xyzx).z,(r6.xxxx).w!=0u?(r9.xyzx).w:(r4.xyzx).w)).xyz;
// movc r4.xyz, r0.xxxx, r8.xyzx, r4.xyzx
r4.xyz=(uint4((r0.xxxx).x!=0u?(r8.xyzx).x:(r4.xyzx).x,(r0.xxxx).y!=0u?(r8.xyzx).y:(r4.xyzx).y,(r0.xxxx).z!=0u?(r8.xyzx).z:(r4.xyzx).z,(r0.xxxx).w!=0u?(r8.xyzx).w:(r4.xyzx).w)).xyz;
// mul r6.xyz, r4.wwww, r2.xyzx
r6.xyz=(asuint((asfloat(r4.wwww))*(asfloat(r2.xyzx)))).xyz;
// movc r2.xyz, r5.yyyy, r6.xyzx, r2.xyzx
r2.xyz=(uint4((r5.yyyy).x!=0u?(r6.xyzx).x:(r2.xyzx).x,(r5.yyyy).y!=0u?(r6.xyzx).y:(r2.xyzx).y,(r5.yyyy).z!=0u?(r6.xyzx).z:(r2.xyzx).z,(r5.yyyy).w!=0u?(r6.xyzx).w:(r2.xyzx).w)).xyz;
// add r1.xzw, r1.xxzw, r2.xxyz
r1.xzw=(asuint((asfloat(r1.xxzw))+(asfloat(r2.xxyz)))).xzw;
// add r2.xyz, -r1.xzwx, r4.xyzx
r2.xyz=(asuint((-(asfloat(r1.xzwx)))+(asfloat(r4.xyzx)))).xyz;
// mad r2.xyz, r3.wwww, r2.xyzx, r1.xzwx
r2.xyz=(asuint(mad(asfloat(r3.wwww),asfloat(r2.xyzx),asfloat(r1.xzwx)))).xyz;
// movc r1.xzw, r2.wwww, r2.xxyz, r1.xxzw
r1.xzw=(uint4((r2.wwww).x!=0u?(r2.xxyz).x:(r1.xxzw).x,(r2.wwww).y!=0u?(r2.xxyz).y:(r1.xxzw).y,(r2.wwww).z!=0u?(r2.xxyz).z:(r1.xxzw).z,(r2.wwww).w!=0u?(r2.xxyz).w:(r1.xxzw).w)).xzw;
// dp3 r0.x, v3.xyzx, v3.xyzx
r0.x=(asuint(dot((v3.xyzx).xyz,(v3.xyzx).xyz).xxxx)).x;
// rsq r0.x, r0.x
r0.x=(asuint(rsqrt(asfloat(r0.xxxx)))).x;
// mul r2.xyz, r0.xxxx, v3.xyzx
r2.xyz=(asuint((asfloat(r0.xxxx))*(v3.xyzx))).xyz;
// dp3_sat r0.x, r0.yzwy, r2.xyzx
r0.x=(asuint(saturate(dot((asfloat(r0.yzwy)).xyz,(asfloat(r2.xyzx)).xyz).xxxx))).x;
// add r0.x, -r0.x, l(0x3f800000)
r0.x=(asuint((-(asfloat(r0.xxxx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// max r0.x, r0.x, l(0x38d1b717)
r0.x=(asuint(max(asfloat(r0.xxxx),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).x;
// log r0.x, r0.x
r0.x=(asuint(log2(asfloat(r0.xxxx)))).x;
// mul r0.x, r0.x, cb0[115].x
r0.x=(asuint((asfloat(r0.xxxx))*(float4(_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower)))).x;
// exp r0.x, r0.x
r0.x=(asuint(exp2(asfloat(r0.xxxx)))).x;
// max r0.yzw, cb0[113].xxyz, cb0[114].xxyz
r0.yzw=(asuint(max(float4(_ElementRimColor.x,_ElementRimColor.x,_ElementRimColor.y,_ElementRimColor.z),float4(_HitColor.x,_HitColor.x,_HitColor.y,_HitColor.z)))).yzw;
// mul r0.xyz, r0.xxxx, r0.yzwy
r0.xyz=(asuint((asfloat(r0.xxxx))*(asfloat(r0.yzwy)))).xyz;
// mul r2.xyz, r0.xyzx, cb0[115].yyyy
r2.xyz=(asuint((asfloat(r0.xyzx))*(float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler)))).xyz;
// mad r0.xyz, r0.xyzx, cb0[115].yyyy, r1.xzwx
r0.xyz=(asuint(mad(asfloat(r0.xyzx),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r1.xzwx)))).xyz;
// add r1.x, -r3.w, l(0x3f800000)
r1.x=(asuint((-(asfloat(r3.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// mad r1.x, cb0[115].z, r1.x, r3.w
r1.x=(asuint(mad(float4(_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp),asfloat(r1.xxxx),asfloat(r3.wwww)))).x;
// mad r2.xyz, r3.xyzx, r7.xyzx, r2.xyzx
r2.xyz=(asuint(mad(asfloat(r3.xyzx),asfloat(r7.xyzx),asfloat(r2.xyzx)))).xyz;
// lt r1.z, l(0x3c23d70a), r1.x
r1.z=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r1.xxxx)))*0xffffffffu).z;
// max r1.w, r0.z, r0.y
r1.w=(asuint(max(asfloat(r0.zzzz),asfloat(r0.yyyy)))).w;
// max r3.w, r0.x, r1.w
r3.w=(asuint(max(asfloat(r0.xxxx),asfloat(r1.wwww)))).w;
// lt r1.w, l(0x3f800000), r3.w
r1.w=(uint4((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))<(asfloat(r3.wwww)))*0xffffffffu).w;
// div r3.xyz, r0.xyzx, r3.wwww
r3.xyz=(asuint((asfloat(r0.xyzx))/(asfloat(r3.wwww)))).xyz;
// mov r0.w, l(0x3f800000)
r0.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r0.xyzw, r1.wwww, r3.xyzw, r0.xyzw
r0.xyzw=(uint4((r1.wwww).x!=0u?(r3.xyzw).x:(r0.xyzw).x,(r1.wwww).y!=0u?(r3.xyzw).y:(r0.xyzw).y,(r1.wwww).z!=0u?(r3.xyzw).z:(r0.xyzw).z,(r1.wwww).w!=0u?(r3.xyzw).w:(r0.xyzw).w)).xyzw;
// dp3 r1.w, r2.xyzx, l(0x3e991687, 0x3f1645a2, 0x3de978d5, 0x00000000)
r1.w=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(uint4(0x3e991687u,0x3f1645a2u,0x3de978d5u,0x00000000u))).xyz).xxxx)).w;
// add r3.xyz, -r2.xyzx, r1.wwww
r3.xyz=(asuint((-(asfloat(r2.xyzx)))+(asfloat(r1.wwww)))).xyz;
// mad r2.xyz, cb0[135].xxxx, r3.xyzx, r2.xyzx
r2.xyz=(asuint(mad(float4(_UseSaturation,_UseSaturation,_UseSaturation,_UseSaturation),asfloat(r3.xyzx),asfloat(r2.xyzx)))).xyz;
// ne r1.w, cb0[106].y, l(0x3f800000)
r1.w=(uint4((float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// if_nz r1.w
if((r1.wwww).x!=0u) {
// add r3.xyz, -v5.xyzx, cb1[5].xyzx
r3.xyz=(asuint((-(v5.xyzx))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// mov_sat r1.w, cb0[106].y
r1.w=(asuint(saturate(asfloat(asuint(float4(mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha,mhy_CharacterMainLocalLightClipPlaneAlpha)))))).w;
// mov r3.w, l(0x3f800000)
r3.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov r2.w, l(0x3f800000)
r2.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// mov r4.x, l(0x00000000)
r4.x=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x;
// loop
while(true) {
// uge r4.y, r4.x, cb0[106].x
r4.y=(uint4((r4.xxxx)>=(asuint(float4(asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount),asfloat(mhy_CharacterMainLocalLightClipPlaneCount)))))*0xffffffffu).y;
// breakc_nz r4.y
if((r4.yyyy).x!=0u) break;
// dp4_sat r4.y, cb0[r4.x + 98].xyzw, r3.xyzw
r4.y=(asuint(saturate(dot((mhy_CharacterMainLocalLightClipPlanes[asint(r4.x)+0].xyzw).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx))).y;
// mad r4.z, r4.y, l(0xc0000000), l(0x40400000)
r4.z=(asuint(mad(asfloat(r4.yyyy),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r4.y, r4.y, r4.y
r4.y=(asuint((asfloat(r4.yyyy))*(asfloat(r4.yyyy)))).y;
// mul r4.w, r4.y, r4.z
r4.w=(asuint((asfloat(r4.yyyy))*(asfloat(r4.zzzz)))).w;
// mad r4.y, -r4.z, r4.y, l(0x3f800000)
r4.y=(asuint(mad(-(asfloat(r4.zzzz)),asfloat(r4.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r4.y, r1.w, r4.y, r4.w
r4.y=(asuint(mad(asfloat(r1.wwww),asfloat(r4.yyyy),asfloat(r4.wwww)))).y;
// mul r2.w, r2.w, r4.y
r2.w=(asuint((asfloat(r2.wwww))*(asfloat(r4.yyyy)))).w;
// iadd r4.x, r4.x, l(0x00000001)
r4.x=(asuint(asint(r4.xxxx)+asint(uint4(0x00000001u,0x00000001u,0x00000001u,0x00000001u)))).x;
// endloop
}
// else
} else {
// mov r2.w, l(0x3f800000)
r2.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// endif
}
// movc r1.z, r1.z, l(0x3f800000), r2.w
r1.z=(uint4((r1.zzzz).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r2.wwww).x,(r1.zzzz).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r2.wwww).y,(r1.zzzz).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r2.wwww).z,(r1.zzzz).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r2.wwww).w)).z;
// add r0.xyz, r0.xyzx, -r2.xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(-(asfloat(r2.xyzx))))).xyz;
// mad r0.xyz, r1.zzzz, r0.xyzx, r2.xyzx
r0.xyz=(asuint(mad(asfloat(r1.zzzz),asfloat(r0.xyzx),asfloat(r2.xyzx)))).xyz;
// add r3.xyz, -r0.xyzx, r2.xyzx
r3.xyz=(asuint((-(asfloat(r0.xyzx)))+(asfloat(r2.xyzx)))).xyz;
// mad r3.xyz, cb0[97].xxxx, r3.xyzx, r0.xyzx
r3.xyz=(asuint(mad(float4(mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight),asfloat(r3.xyzx),asfloat(r0.xyzx)))).xyz;
// movc r1.yzw, r1.yyyy, r3.xxyz, r2.xxyz
r1.yzw=(uint4((r1.yyyy).x!=0u?(r3.xxyz).x:(r2.xxyz).x,(r1.yyyy).y!=0u?(r3.xxyz).y:(r2.xxyz).y,(r1.yyyy).z!=0u?(r3.xxyz).z:(r2.xxyz).z,(r1.yyyy).w!=0u?(r3.xxyz).w:(r2.xxyz).w)).yzw;
// add r2.xyz, v3.xyzx, -v8.xyzx
r2.xyz=(asuint((v3.xyzx)+(-(v8.xyzx)))).xyz;
// mad r2.xyz, r5.zzzz, r2.xyzx, v8.xyzx
r2.xyz=(asuint(mad(asfloat(r5.zzzz),asfloat(r2.xyzx),v8.xyzx))).xyz;
// dp3 r2.w, r2.xyzx, r2.xyzx
r2.w=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).w;
// rsq r2.w, r2.w
r2.w=(asuint(rsqrt(asfloat(r2.wwww)))).w;
// mul r2.xyz, r2.wwww, r2.xyzx
r2.xyz=(asuint((asfloat(r2.wwww))*(asfloat(r2.xyzx)))).xyz;
// mul_sat r0.w, r0.w, l(0x3d4ccccd)
r0.w=(asuint(saturate((asfloat(r0.wwww))*(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu)))))).w;
// sqrt o1.w, r0.w
o1.w=(asuint(sqrt(asfloat(r0.wwww)))).w;
// ftou r0.w, cb0[79].x
r0.w=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).w;
// mad o0.xyz, r2.xyzx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(asfloat(r2.xyzx),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// and r0.w, r0.w, l(0x0000000f)
r0.w=((r0.wwww)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).w;
// utof r0.w, r0.w
r0.w=(asuint(float4(r0.wwww))).w;
// mul o5.x, r0.w, l(0x3b808081)
o5.x=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[24].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).w;
// mul r2.x, cb0[24].y, l(0x3b808081)
r2.x=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// movc o2.z, r0.w, r2.x, r1.w
o2.z=(uint4((r0.wwww).x!=0u?(r2.xxxx).x:(r1.wwww).x,(r0.wwww).y!=0u?(r2.xxxx).y:(r1.wwww).y,(r0.wwww).z!=0u?(r2.xxxx).z:(r1.wwww).z,(r0.wwww).w!=0u?(r2.xxxx).w:(r1.wwww).w)).z;
// mov o0.w, l(0x3eaa7efa)
o0.w=(uint4(0x3eaa7efau,0x3eaa7efau,0x3eaa7efau,0x3eaa7efau)).w;
// mov o1.xyz, r0.xyzx
o1.xyz=(r0.xyzx).xyz;
// mov o2.xyw, r1.yzyx
o2.xyw=(r1.yzyx).xyw;
// mov o3.x, l(0x3c808081)
o3.x=(uint4(0x3c808081u,0x3c808081u,0x3c808081u,0x3c808081u)).x;
// mov o4.x, r1.x
o4.x=(r1.xxxx).x;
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
    SourceGBuffer g=SourceBody(input);
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o4.xy/input.o4.w,input.o0.xy);
    float3 sourceRay=-input.o5.xyz/linear01;
    return SourceDeferred(g,sourceScreen,sourceRay,depth);
}
float4 depthFrag(Output input):SV_Target { SourceBody(input); return 0; }
SourceGBuffer bodyProbe(Output input) { return SourceBody(input); }

// Original OUTLINE pass starts here. Existing BODY declarations/functions above are unchanged.
float _DeferredLightThreshold;
float _MaxOutlineZOffset;
float4 _OutlineColor;
float3 _OutlineColor2;
float3 _OutlineColor3;
float3 _OutlineColor4;
float3 _OutlineColor5;
float _OutlineCorrectionWidth;
float _OutlineType;
float _OutlineWidth;
float3 _OutlineWidthAdjustScales;
float3 _OutlineWidthAdjustZs;
float _Scale;
struct OutlineInput {float4 v0:POSITION0;float4 v1:COLOR0;float4 v2:NORMAL0;float4 v3:TANGENT0;float4 v4:TEXCOORD0;float4 v5:TEXCOORD1;};
struct OutlineOutput {float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD2;};
OutlineOutput outlineVert(OutlineInput input) {
float4 v0=input.v0;
float4 v1=input.v1;
float4 v2=input.v2;
float4 v3=input.v3;
float4 v4=input.v4;
float4 v5=input.v5;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,o0=0,o1=0,o2=0,o3=0,o4=0;
// ilt r0.x, l(0x00000000), cb0[68].y
r0.x=(uint4(asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))<asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex)))))*0xffffffffu).x;
// lt r0.y, l(0x00000000), cb0[66].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable,_ToonPerspectiveEnable)))*0xffffffffu).y;
// and r0.x, r0.y, r0.x
r0.x=((r0.yyyy)&(r0.xxxx)).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// iadd r0.x, cb0[68].y, l(0xffffffff)
r0.x=(asuint(asint(asuint(float4(asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex),asfloat(_ToonPerspectiveRootPosIndex))))+asint(uint4(0xffffffffu,0xffffffffu,0xffffffffu,0xffffffffu)))).x;
// imax r0.x, r0.x, l(0x00000000)
r0.x=(asuint(max(asint(r0.xxxx),asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).x;
// imin r0.x, r0.x, l(0x00000007)
r0.x=(asuint(min(asint(r0.xxxx),asint(uint4(0x00000007u,0x00000007u,0x00000007u,0x00000007u))))).x;
// lt r0.y, l(0x00000000), cb0[67].x
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))<(float4(_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale,_ToonPerspectiveUseCamDistScale)))*0xffffffffu).y;
// if_nz r0.y
if((r0.yyyy).x!=0u) {
// add r0.yzw, cb1[5].xxyz, -cb0[r0.x + 69].xxyz
r0.yzw=(asuint((float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxyz)))).yzw;
// dp3 r0.y, r0.yzwy, r0.yzwy
r0.y=(asuint(dot((asfloat(r0.yzwy)).xyz,(asfloat(r0.yzwy)).xyz).xxxx)).y;
// sqrt r0.w, r0.y
r0.w=(asuint(sqrt(asfloat(r0.yyyy)))).w;
// add r1.x, -cb0[67].y, cb0[67].z
r1.x=(asuint((-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance)))+(float4(_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance,_ToonPerspectiveCamEndDistance)))).x;
// add r0.w, r0.w, -cb0[67].y
r0.w=(asuint((asfloat(r0.wwww))+(-(float4(_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance,_ToonPerspectiveCamBeginDistance))))).w;
// div r1.x, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r1.x
r1.x=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r1.xxxx)))).x;
// mul_sat r0.w, r0.w, r1.x
r0.w=(asuint(saturate((asfloat(r0.wwww))*(asfloat(r1.xxxx))))).w;
// mad r1.x, r0.w, l(0xc0000000), l(0x40400000)
r1.x=(asuint(mad(asfloat(r0.wwww),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).x;
// mul r0.w, r0.w, r0.w
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r0.wwww)))).w;
// mul r0.w, r0.w, r1.x
r0.w=(asuint((asfloat(r0.wwww))*(asfloat(r1.xxxx)))).w;
// rsq r0.y, r0.y
r0.y=(asuint(rsqrt(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r0.z
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.zzzz)))).y;
// mul r0.y, |r0.y|, l(0x3f8e38e4)
r0.y=(asuint((abs(asfloat(r0.yyyy)))*(asfloat(uint4(0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u,0x3f8e38e4u))))).y;
// min r0.y, r0.y, l(0x3f800000)
r0.y=(asuint(min(asfloat(r0.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// mad r0.z, r0.y, l(0xc0000000), l(0x40400000)
r0.z=(asuint(mad(asfloat(r0.yyyy),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).z;
// mul r0.y, r0.y, r0.y
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r0.z
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r0.zzzz)))).y;
// add r0.z, -cb0[67].w, cb0[68].x
r0.z=(asuint((-(float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))+(float4(_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale,_ToonPerspectiveEndScale)))).z;
// mad r0.z, r0.w, r0.z, cb0[67].w
r0.z=(asuint(mad(asfloat(r0.wwww),asfloat(r0.zzzz),float4(_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale,_ToonPerspectiveBeginScale)))).z;
// add r0.w, -r0.z, l(0x3f800000)
r0.w=(asuint((-(asfloat(r0.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.y, r0.y, r0.w, r0.z
r0.y=(asuint(mad(asfloat(r0.yyyy),asfloat(r0.wwww),asfloat(r0.zzzz)))).y;
// mul r0.zw, cb4[18].yyyw, cb0[r0.x + 69].yyyy
r0.zw=(asuint((float4(unity_MatrixVP[1][1],unity_MatrixVP[1][1],unity_MatrixVP[1][1],unity_MatrixVP[3][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].yyyy))).zw;
// mad r0.zw, cb4[17].yyyw, cb0[r0.x + 69].xxxx, r0.zzzw
r0.zw=(asuint(mad(float4(unity_MatrixVP[1][0],unity_MatrixVP[1][0],unity_MatrixVP[1][0],unity_MatrixVP[3][0]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxxx,asfloat(r0.zzzw)))).zw;
// mad r0.zw, cb4[19].yyyw, cb0[r0.x + 69].zzzz, r0.zzzw
r0.zw=(asuint(mad(float4(unity_MatrixVP[1][2],unity_MatrixVP[1][2],unity_MatrixVP[1][2],unity_MatrixVP[3][2]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].zzzz,asfloat(r0.zzzw)))).zw;
// add r0.zw, r0.zzzw, cb4[20].yyyw
r0.zw=(asuint((asfloat(r0.zzzw))+(float4(unity_MatrixVP[1][3],unity_MatrixVP[1][3],unity_MatrixVP[1][3],unity_MatrixVP[3][3])))).zw;
// div r0.z, r0.z, r0.w
r0.z=(asuint((asfloat(r0.zzzz))/(asfloat(r0.wwww)))).z;
// add r0.z, |r0.z|, l(0xbf800000)
r0.z=(asuint((abs(asfloat(r0.zzzz)))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0xbf800000u))))).z;
// max r0.z, r0.z, l(0x00000000)
r0.z=(asuint(max(asfloat(r0.zzzz),asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))).z;
// mul r0.z, r0.z, l(0x3f000000)
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// min r0.z, r0.z, l(0x3f800000)
r0.z=(asuint(min(asfloat(r0.zzzz),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).z;
// mad r0.w, r0.z, l(0xc0000000), l(0x40400000)
r0.w=(asuint(mad(asfloat(r0.zzzz),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).w;
// mul r0.z, r0.z, r0.z
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(r0.zzzz)))).z;
// mul r0.z, r0.z, r0.w
r0.z=(asuint((asfloat(r0.zzzz))*(asfloat(r0.wwww)))).z;
// add r0.w, -r0.y, l(0x3f800000)
r0.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.y, r0.z, r0.w, r0.y
r0.y=(asuint(mad(asfloat(r0.zzzz),asfloat(r0.wwww),asfloat(r0.yyyy)))).y;
// else
} else {
// mov r0.y, cb0[66].y
r0.y=(asuint(float4(_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale,_ToonPerspectiveScale))).y;
// endif
}
// lt r0.z, l(0x3a83126f), r0.y
r0.z=(uint4((asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu)))<(asfloat(r0.yyyy)))*0xffffffffu).z;
// ne r0.w, r0.y, l(0x3f800000)
r0.w=(uint4((asfloat(r0.yyyy))!=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).w;
// and r0.z, r0.w, r0.z
r0.z=((r0.wwww)&(r0.zzzz)).z;
// if_nz r0.z
if((r0.zzzz).x!=0u) {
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
// mul r0.z, cb4[10].z, cb0[r0.x + 69].y
r0.z=(asuint((float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))*(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].yyyy))).z;
// mad r0.z, cb4[9].z, cb0[r0.x + 69].x, r0.z
r0.z=(asuint(mad(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xxxx,asfloat(r0.zzzz)))).z;
// mad r0.z, cb4[11].z, cb0[r0.x + 69].z, r0.z
r0.z=(asuint(mad(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]),_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].zzzz,asfloat(r0.zzzz)))).z;
// add r0.z, r0.z, cb4[12].z
r0.z=(asuint((asfloat(r0.zzzz))+(float4(unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3],unity_MatrixV[2][3])))).z;
// add r0.w, -r0.z, r2.z
r0.w=(asuint((-(asfloat(r0.zzzz)))+(asfloat(r2.zzzz)))).w;
// add r1.w, -cb0[66].w, cb0[66].z
r1.w=(asuint((-(float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth)))+(float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius)))).w;
// add r2.z, cb0[66].w, cb0[66].z
r2.z=(asuint((float4(_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth,_ToonPerspectiveSmooth))+(float4(_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius,_ToonPerspectiveRadius)))).z;
// add r3.xyz, r1.xyzx, -cb0[r0.x + 69].xyzx
r3.xyz=(asuint((asfloat(r1.xyzx))+(-(_ToonPerspectiveRootPosWSArray[asint(r0.x)+0].xyzx)))).xyz;
// dp3 r0.x, r3.xyzx, r3.xyzx
r0.x=(asuint(dot((asfloat(r3.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).x;
// sqrt r0.x, r0.x
r0.x=(asuint(sqrt(asfloat(r0.xxxx)))).x;
// add r2.z, -r1.w, r2.z
r2.z=(asuint((-(asfloat(r1.wwww)))+(asfloat(r2.zzzz)))).z;
// add r0.x, -r1.w, r0.x
r0.x=(asuint((-(asfloat(r1.wwww)))+(asfloat(r0.xxxx)))).x;
// div r1.w, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000), r2.z
r1.w=(asuint((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))/(asfloat(r2.zzzz)))).w;
// mul_sat r0.x, r0.x, r1.w
r0.x=(asuint(saturate((asfloat(r0.xxxx))*(asfloat(r1.wwww))))).x;
// mad r1.w, r0.x, l(0xc0000000), l(0x40400000)
r1.w=(asuint(mad(asfloat(r0.xxxx),asfloat(uint4(0xc0000000u,0xc0000000u,0xc0000000u,0xc0000000u)),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u))))).w;
// mul r0.x, r0.x, r0.x
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r0.xxxx)))).x;
// mul r0.x, r0.x, r1.w
r0.x=(asuint((asfloat(r0.xxxx))*(asfloat(r1.wwww)))).x;
// add r1.w, -r0.y, l(0x3f800000)
r1.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.x, r0.x, r1.w, r0.y
r0.x=(asuint(mad(asfloat(r0.xxxx),asfloat(r1.wwww),asfloat(r0.yyyy)))).x;
// mad r0.x, r0.w, r0.x, r0.z
r0.x=(asuint(mad(asfloat(r0.wwww),asfloat(r0.xxxx),asfloat(r0.zzzz)))).x;
// mul r0.yzw, r2.yyyy, cb4[14].xxyz
r0.yzw=(asuint((asfloat(r2.yyyy))*(float4(unity_MatrixInvV[0][1],unity_MatrixInvV[0][1],unity_MatrixInvV[1][1],unity_MatrixInvV[2][1])))).yzw;
// mad r0.yzw, cb4[13].xxyz, r2.xxxx, r0.yyzw
r0.yzw=(asuint(mad(float4(unity_MatrixInvV[0][0],unity_MatrixInvV[0][0],unity_MatrixInvV[1][0],unity_MatrixInvV[2][0]),asfloat(r2.xxxx),asfloat(r0.yyzw)))).yzw;
// mad r0.xyz, cb4[15].xyzx, r0.xxxx, r0.yzwy
r0.xyz=(asuint(mad(float4(unity_MatrixInvV[0][2],unity_MatrixInvV[1][2],unity_MatrixInvV[2][2],unity_MatrixInvV[0][2]),asfloat(r0.xxxx),asfloat(r0.yzwy)))).xyz;
// add r0.xyz, r0.xyzx, cb4[16].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(float4(unity_MatrixInvV[0][3],unity_MatrixInvV[1][3],unity_MatrixInvV[2][3],unity_MatrixInvV[0][3])))).xyz;
// add r0.xyz, r0.xyzx, -cb1[5].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r0.w, r0.xyzx, r0.xyzx
r0.w=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).w;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul r0.xyz, r0.wwww, r0.xyzx
r0.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r0.xyzx)))).xyz;
// add r1.xyz, r1.xyzx, -cb1[5].xyzx
r1.xyz=(asuint((asfloat(r1.xyzx))+(-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x))))).xyz;
// dp3 r0.w, r1.xyzx, r0.xyzx
r0.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).w;
// mad r0.xyz, r0.wwww, r0.xyzx, cb1[5].xyzx
r0.xyz=(asuint(mad(asfloat(r0.wwww),asfloat(r0.xyzx),float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// mul r1.xyz, r0.yyyy, cb3[5].xyzx
r1.xyz=(asuint((asfloat(r0.yyyy))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])))).xyz;
// mad r0.xyw, cb3[4].xyxz, r0.xxxx, r1.xyxz
r0.xyw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[0][0],unity_WorldToObject[2][0]),asfloat(r0.xxxx),asfloat(r1.xyxz)))).xyw;
// mad r0.xyz, cb3[6].xyzx, r0.zzzz, r0.xywx
r0.xyz=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2]),asfloat(r0.zzzz),asfloat(r0.xywx)))).xyz;
// add r0.xyz, r0.xyzx, cb3[7].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3],unity_WorldToObject[0][3])))).xyz;
// else
} else {
// mov r0.xyz, v0.xyzx
r0.xyz=(asuint(v0.xyzx)).xyz;
// endif
}
// else
} else {
// mov r0.xyz, v0.xyzx
r0.xyz=(asuint(v0.xyzx)).xyz;
// endif
}
// eq r1.x, cb0[24].x, l(0x00000000)
r1.x=(uint4((float4(_OutlineType,_OutlineType,_OutlineType,_OutlineType))==(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// if_nz r1.x
if((r1.xxxx).x!=0u) {
// mov o0.xyzw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o0.xyzw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyzw;
// mov o1.xyzw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o1.xyzw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyzw;
// mov o4.xyzw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o4.xyzw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyzw;
// mov o3.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
o3.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// mov o2.xy, l(0x00000000,0x00000000,0x00000000,0x00000000)
o2.xy=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xy;
// endif
}
// if_z r1.x
if((r1.xxxx).x==0u) {
// ne r1.xy, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[36].yzyy
r1.xy=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseClipPlane,_ClipPlaneWorld,_UseClipPlane,_UseClipPlane)))*0xffffffffu).xy;
// lt r1.z, |cb0[37].w|, l(0x3a83126f)
r1.z=(uint4((abs(float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w)))<(asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))*0xffffffffu).z;
// mul r2.xyz, cb0[37].wwww, cb0[37].xyzx
r2.xyz=(asuint((float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w))*(float4(_ClipPlane.x,_ClipPlane.y,_ClipPlane.z,_ClipPlane.x)))).xyz;
// movc r2.xyz, r1.zzzz, l(0x00000000,0x00000000,0x00000000,0x00000000), r2.xyzx
r2.xyz=(uint4((r1.zzzz).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r2.xyzx).x,(r1.zzzz).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r2.xyzx).y,(r1.zzzz).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r2.xyzx).z,(r1.zzzz).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r2.xyzx).w)).xyz;
// mul r3.xyzw, r2.yyyy, cb3[5].xyzw
r3.xyzw=(asuint((asfloat(r2.yyyy))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])))).xyzw;
// mad r3.xyzw, cb3[4].xyzw, r2.xxxx, r3.xyzw
r3.xyzw=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0]),asfloat(r2.xxxx),asfloat(r3.xyzw)))).xyzw;
// mad r2.xyzw, cb3[6].xyzw, r2.zzzz, r3.xyzw
r2.xyzw=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2]),asfloat(r2.zzzz),asfloat(r3.xyzw)))).xyzw;
// add r2.xyzw, r2.xyzw, cb3[7].xyzw
r2.xyzw=(asuint((asfloat(r2.xyzw))+(float4(unity_WorldToObject[0][3],unity_WorldToObject[1][3],unity_WorldToObject[2][3],unity_WorldToObject[3][3])))).xyzw;
// div r2.xyz, r2.xyzx, r2.wwww
r2.xyz=(asuint((asfloat(r2.xyzx))/(asfloat(r2.wwww)))).xyz;
// mul r3.xyz, cb0[37].yyyy, cb3[5].xyzx
r3.xyz=(asuint((float4(_ClipPlane.y,_ClipPlane.y,_ClipPlane.y,_ClipPlane.y))*(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])))).xyz;
// mad r3.xyz, cb3[4].xyzx, cb0[37].xxxx, r3.xyzx
r3.xyz=(asuint(mad(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0]),float4(_ClipPlane.x,_ClipPlane.x,_ClipPlane.x,_ClipPlane.x),asfloat(r3.xyzx)))).xyz;
// mad r3.xyz, cb3[6].xyzx, cb0[37].zzzz, r3.xyzx
r3.xyz=(asuint(mad(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2]),float4(_ClipPlane.z,_ClipPlane.z,_ClipPlane.z,_ClipPlane.z),asfloat(r3.xyzx)))).xyz;
// dp3 r1.z, r2.xyzx, r3.xyzx
r1.z=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).z;
// dp3 r1.w, r0.xyzx, r3.xyzx
r1.w=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r3.xyzx)).xyz).xxxx)).w;
// lt r2.x, r1.w, r1.z
r2.x=(uint4((asfloat(r1.wwww))<(asfloat(r1.zzzz)))*0xffffffffu).x;
// add r1.z, -r1.z, r1.w
r1.z=(asuint((-(asfloat(r1.zzzz)))+(asfloat(r1.wwww)))).z;
// mad r3.xyz, -r1.zzzz, r3.xyzx, r0.xyzx
r3.xyz=(asuint(mad(-(asfloat(r1.zzzz)),asfloat(r3.xyzx),asfloat(r0.xyzx)))).xyz;
// mov r3.w, l(0x00000000)
r3.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov r0.w, l(0x3f800000)
r0.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r2.xyzw, r2.xxxx, r3.xyzw, r0.xyzw
r2.xyzw=(uint4((r2.xxxx).x!=0u?(r3.xyzw).x:(r0.xyzw).x,(r2.xxxx).y!=0u?(r3.xyzw).y:(r0.xyzw).y,(r2.xxxx).z!=0u?(r3.xyzw).z:(r0.xyzw).z,(r2.xxxx).w!=0u?(r3.xyzw).w:(r0.xyzw).w)).xyzw;
// dp3 r1.z, r0.xyzx, cb0[37].xyzx
r1.z=(asuint(dot((asfloat(r0.xyzx)).xyz,(float4(_ClipPlane.x,_ClipPlane.y,_ClipPlane.z,_ClipPlane.x)).xyz).xxxx)).z;
// add r1.w, cb0[37].w, l(0xbc23d70a)
r1.w=(asuint((float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w))+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).w;
// lt r1.w, r1.z, r1.w
r1.w=(uint4((asfloat(r1.zzzz))<(asfloat(r1.wwww)))*0xffffffffu).w;
// add r1.z, r1.z, -cb0[37].w
r1.z=(asuint((asfloat(r1.zzzz))+(-(float4(_ClipPlane.w,_ClipPlane.w,_ClipPlane.w,_ClipPlane.w))))).z;
// mad r3.xyz, -r1.zzzz, cb0[37].xyzx, r0.xyzx
r3.xyz=(asuint(mad(-(asfloat(r1.zzzz)),float4(_ClipPlane.x,_ClipPlane.y,_ClipPlane.z,_ClipPlane.x),asfloat(r0.xyzx)))).xyz;
// mov r3.w, l(0x00000000)
r3.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// movc r3.xyzw, r1.wwww, r3.xyzw, r0.xyzw
r3.xyzw=(uint4((r1.wwww).x!=0u?(r3.xyzw).x:(r0.xyzw).x,(r1.wwww).y!=0u?(r3.xyzw).y:(r0.xyzw).y,(r1.wwww).z!=0u?(r3.xyzw).z:(r0.xyzw).z,(r1.wwww).w!=0u?(r3.xyzw).w:(r0.xyzw).w)).xyzw;
// movc r2.xyzw, r1.yyyy, r2.xyzw, r3.xyzw
r2.xyzw=(uint4((r1.yyyy).x!=0u?(r2.xyzw).x:(r3.xyzw).x,(r1.yyyy).y!=0u?(r2.xyzw).y:(r3.xyzw).y,(r1.yyyy).z!=0u?(r2.xyzw).z:(r3.xyzw).z,(r1.yyyy).w!=0u?(r2.xyzw).w:(r3.xyzw).w)).xyzw;
// movc r0.xyzw, r1.xxxx, r2.xyzw, r0.xyzw
r0.xyzw=(uint4((r1.xxxx).x!=0u?(r2.xyzw).x:(r0.xyzw).x,(r1.xxxx).y!=0u?(r2.xyzw).y:(r0.xyzw).y,(r1.xxxx).z!=0u?(r2.xyzw).z:(r0.xyzw).z,(r1.xxxx).w!=0u?(r2.xyzw).w:(r0.xyzw).w)).xyzw;
// add r1.xyw, -cb1[5].xyxz, cb3[3].xyxz
r1.xyw=(asuint((-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// mov r2.x, cb3[0].x
r2.x=(asuint(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0]))).x;
// mov r2.y, cb3[1].x
r2.y=(asuint(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1]))).y;
// mov r2.z, cb3[2].x
r2.z=(asuint(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2]))).z;
// mov r2.w, r1.x
r2.w=(r1.xxxx).w;
// mov r3.xyz, r0.xyzx
r3.xyz=(r0.xyzx).xyz;
// mov r3.w, v0.w
r3.w=(asuint(v0.wwww)).w;
// dp4 r2.x, r2.xyzw, r3.xyzw
r2.x=(asuint(dot((asfloat(r2.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).x;
// mov r4.x, cb3[0].y
r4.x=(asuint(float4(unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0]))).x;
// mov r4.y, cb3[1].y
r4.y=(asuint(float4(unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1]))).y;
// mov r4.z, cb3[2].y
r4.z=(asuint(float4(unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2]))).z;
// mov r4.w, r1.y
r4.w=(r1.yyyy).w;
// dp4 r2.y, r4.xyzw, r3.xyzw
r2.y=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).y;
// mov r1.x, cb3[0].z
r1.x=(asuint(float4(unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0]))).x;
// mov r1.y, cb3[1].z
r1.y=(asuint(float4(unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1]))).y;
// mov r1.z, cb3[2].z
r1.z=(asuint(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2]))).z;
// dp4 r2.z, r1.xyzw, r3.xyzw
r2.z=(asuint(dot((asfloat(r1.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).z;
// mov r1.x, cb3[0].w
r1.x=(asuint(float4(unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0]))).x;
// mov r1.y, cb3[1].w
r1.y=(asuint(float4(unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1]))).y;
// mov r1.z, cb3[2].w
r1.z=(asuint(float4(unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2]))).z;
// mov r1.w, cb3[3].w
r1.w=(asuint(float4(unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3]))).w;
// dp4 r2.w, r1.xyzw, r3.xyzw
r2.w=(asuint(dot((asfloat(r1.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).w;
// mov r0.x, cb4[9].x
r0.x=(asuint(float4(unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[0][0]))).x;
// mov r0.y, cb4[10].x
r0.y=(asuint(float4(unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1]))).y;
// mov r0.z, cb4[11].x
r0.z=(asuint(float4(unity_MatrixV[0][2],unity_MatrixV[0][2],unity_MatrixV[0][2],unity_MatrixV[0][2]))).z;
// dp3 r0.x, r0.xyzx, r2.xyzx
r0.x=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).x;
// mov r1.x, cb4[9].y
r1.x=(asuint(float4(unity_MatrixV[1][0],unity_MatrixV[1][0],unity_MatrixV[1][0],unity_MatrixV[1][0]))).x;
// mov r1.y, cb4[10].y
r1.y=(asuint(float4(unity_MatrixV[1][1],unity_MatrixV[1][1],unity_MatrixV[1][1],unity_MatrixV[1][1]))).y;
// mov r1.z, cb4[11].y
r1.z=(asuint(float4(unity_MatrixV[1][2],unity_MatrixV[1][2],unity_MatrixV[1][2],unity_MatrixV[1][2]))).z;
// dp3 r0.y, r1.xyzx, r2.xyzx
r0.y=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).y;
// mov r1.x, cb4[9].z
r1.x=(asuint(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]))).x;
// mov r1.y, cb4[10].z
r1.y=(asuint(float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))).y;
// mov r1.z, cb4[11].z
r1.z=(asuint(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]))).z;
// dp3 r0.z, r1.xyzx, r2.xyzx
r0.z=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).z;
// mov r1.x, cb4[9].w
r1.x=(asuint(float4(unity_MatrixV[3][0],unity_MatrixV[3][0],unity_MatrixV[3][0],unity_MatrixV[3][0]))).x;
// mov r1.y, cb4[10].w
r1.y=(asuint(float4(unity_MatrixV[3][1],unity_MatrixV[3][1],unity_MatrixV[3][1],unity_MatrixV[3][1]))).y;
// mov r1.z, cb4[11].w
r1.z=(asuint(float4(unity_MatrixV[3][2],unity_MatrixV[3][2],unity_MatrixV[3][2],unity_MatrixV[3][2]))).z;
// mov r1.w, cb4[12].w
r1.w=(asuint(float4(unity_MatrixV[3][3],unity_MatrixV[3][3],unity_MatrixV[3][3],unity_MatrixV[3][3]))).w;
// dp4 r1.x, r1.xyzw, r2.xyzw
r1.x=(asuint(dot((asfloat(r1.xyzw)).xyzw,(asfloat(r2.xyzw)).xyzw).xxxx)).x;
// eq r1.y, cb0[24].x, l(0x3f800000)
r1.y=(uint4((float4(_OutlineType,_OutlineType,_OutlineType,_OutlineType))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// movc r1.yzw, r1.yyyy, v2.xxyz, v3.xxyz
r1.yzw=(uint4((r1.yyyy).x!=0u?(asuint(v2.xxyz)).x:(asuint(v3.xxyz)).x,(r1.yyyy).y!=0u?(asuint(v2.xxyz)).y:(asuint(v3.xxyz)).y,(r1.yyyy).z!=0u?(asuint(v2.xxyz)).z:(asuint(v3.xxyz)).z,(r1.yyyy).w!=0u?(asuint(v2.xxyz)).w:(asuint(v3.xxyz)).w)).yzw;
// mul r2.xyz, r1.zzzz, cb3[1].xyzx
r2.xyz=(asuint((asfloat(r1.zzzz))*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r2.xyz, cb3[0].xyzx, r1.yyyy, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),asfloat(r1.yyyy),asfloat(r2.xyzx)))).xyz;
// mad r1.yzw, cb3[2].xxyz, r1.wwww, r2.xxyz
r1.yzw=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2]),asfloat(r1.wwww),asfloat(r2.xxyz)))).yzw;
// mul r2.xy, r1.zzzz, cb4[10].xyxx
r2.xy=(asuint((asfloat(r1.zzzz))*(float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[0][1],unity_MatrixV[0][1])))).xy;
// mad r1.yz, cb4[9].xxyx, r1.yyyy, r2.xxyx
r1.yz=(asuint(mad(float4(unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[0][0]),asfloat(r1.yyyy),asfloat(r2.xxyx)))).yz;
// mad r2.xy, cb4[11].xyxx, r1.wwww, r1.yzyy
r2.xy=(asuint(mad(float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[0][2],unity_MatrixV[0][2]),asfloat(r1.wwww),asfloat(r1.yzyy)))).xy;
// mov r2.z, l(0x3c23d70a)
r2.z=(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)).z;
// dp3 r1.y, r2.xyzx, r2.xyzx
r1.y=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).y;
// rsq r1.y, r1.y
r1.y=(asuint(rsqrt(asfloat(r1.yyyy)))).y;
// mul r1.yz, r1.yyyy, r2.xxyx
r1.yz=(asuint((asfloat(r1.yyyy))*(asfloat(r2.xxyx)))).yz;
// sample_l_indexable(texture2d)(float,float,float,float) r1.w, v4.xyxx, t0.xywz, s0, l(0x00000000)
r1.w=(asuint((_FaceMapTex.SampleLevel(sampler_FaceMapTex,(v4.xyxx).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xywz)).w;
// div r2.x, l(0x401a7efa), cb2[7].y
r2.x=(asuint((asfloat(uint4(0x401a7efau,0x401a7efau,0x401a7efau,0x401a7efau)))/(float4(unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1])))).x;
// mul r2.y, -r0.z, r2.x
r2.y=(asuint((-(asfloat(r0.zzzz)))*(asfloat(r2.xxxx)))).y;
// lt r2.y, r2.y, cb0[30].y
r2.y=(uint4((asfloat(r2.yyyy))<(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y)))*0xffffffffu).y;
// movc r3.xy, r2.yyyy, cb0[30].xyxx, cb0[30].yzyy
r3.xy=(uint4((r2.yyyy).x!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).x:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).x,(r2.yyyy).y!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).y:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).y,(r2.yyyy).z!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).z:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).z,(r2.yyyy).w!=0u?(asuint(float4(_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.x,_OutlineWidthAdjustZs.x))).w:(asuint(float4(_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.z,_OutlineWidthAdjustZs.y,_OutlineWidthAdjustZs.y))).w)).xy;
// movc r3.zw, r2.yyyy, cb0[31].xxxy, cb0[31].yyyz
r3.zw=(uint4((r2.yyyy).x!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).x:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).x,(r2.yyyy).y!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).y:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).y,(r2.yyyy).z!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).z:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).z,(r2.yyyy).w!=0u?(asuint(float4(_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.x,_OutlineWidthAdjustScales.y))).w:(asuint(float4(_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.y,_OutlineWidthAdjustScales.z))).w)).zw;
// mad r2.x, -r0.z, r2.x, -r3.x
r2.x=(asuint(mad(-(asfloat(r0.zzzz)),asfloat(r2.xxxx),-(asfloat(r3.xxxx))))).x;
// add r2.yz, -r3.xxzx, r3.yywy
r2.yz=(asuint((-(asfloat(r3.xxzx)))+(asfloat(r3.yywy)))).yz;
// max r2.y, r2.y, l(0x3a83126f)
r2.y=(asuint(max(asfloat(r2.yyyy),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).y;
// div_sat r2.x, r2.x, r2.y
r2.x=(asuint(saturate((asfloat(r2.xxxx))/(asfloat(r2.yyyy))))).x;
// mad r2.x, r2.x, r2.z, r3.z
r2.x=(asuint(mad(asfloat(r2.xxxx),asfloat(r2.zzzz),asfloat(r3.zzzz)))).x;
// mul r2.y, cb0[26].x, cb0[62].w
r2.y=(asuint((float4(_OutlineWidth,_OutlineWidth,_OutlineWidth,_OutlineWidth))*(float4(_OutlineCorrectionWidth,_OutlineCorrectionWidth,_OutlineCorrectionWidth,_OutlineCorrectionWidth)))).y;
// mul r2.x, r2.x, r2.y
r2.x=(asuint((asfloat(r2.xxxx))*(asfloat(r2.yyyy)))).x;
// mul r2.x, r2.x, l(0x42c80000)
r2.x=(asuint((asfloat(r2.xxxx))*(asfloat(uint4(0x42c80000u,0x42c80000u,0x42c80000u,0x42c80000u))))).x;
// mul r2.x, r2.x, cb0[28].w
r2.x=(asuint((asfloat(r2.xxxx))*(float4(_Scale,_Scale,_Scale,_Scale)))).x;
// mul r2.x, r2.x, l(0x3ed4189a)
r2.x=(asuint((asfloat(r2.xxxx))*(asfloat(uint4(0x3ed4189au,0x3ed4189au,0x3ed4189au,0x3ed4189au))))).x;
// mul r2.x, r2.x, v1.w
r2.x=(asuint((asfloat(r2.xxxx))*(v1.wwww))).x;
// mul r1.w, r1.w, r2.x
r1.w=(asuint((asfloat(r1.wwww))*(asfloat(r2.xxxx)))).w;
// dp3 r2.x, r0.xyzx, r0.xyzx
r2.x=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).x;
// rsq r2.x, r2.x
r2.x=(asuint(rsqrt(asfloat(r2.xxxx)))).x;
// mul r2.xyz, r0.xyzx, r2.xxxx
r2.xyz=(asuint((asfloat(r0.xyzx))*(asfloat(r2.xxxx)))).xyz;
// mul r2.xyz, r2.xyzx, cb0[28].xxxx
r2.xyz=(asuint((asfloat(r2.xyzx))*(float4(_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset,_MaxOutlineZOffset)))).xyz;
// mul r2.xyz, r2.xyzx, cb0[28].wwww
r2.xyz=(asuint((asfloat(r2.xyzx))*(float4(_Scale,_Scale,_Scale,_Scale)))).xyz;
// add r2.w, v1.z, l(0xbf000000)
r2.w=(asuint((v1.zzzz)+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).w;
// mad r0.xyz, r2.xyzx, r2.wwww, r0.xyzx
r0.xyz=(asuint(mad(asfloat(r2.xyzx),asfloat(r2.wwww),asfloat(r0.xyzx)))).xyz;
// mad r0.xy, r1.yzyy, r1.wwww, r0.xyxx
r0.xy=(asuint(mad(asfloat(r1.yzyy),asfloat(r1.wwww),asfloat(r0.xyxx)))).xy;
// mul r2.xyzw, r0.yyyy, cb4[6].xyzw
r2.xyzw=(asuint((asfloat(r0.yyyy))*(float4(UNITY_MATRIX_P[0][1],UNITY_MATRIX_P[1][1],UNITY_MATRIX_P[2][1],UNITY_MATRIX_P[3][1])))).xyzw;
// mad r2.xyzw, cb4[5].xyzw, r0.xxxx, r2.xyzw
r2.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][0],UNITY_MATRIX_P[1][0],UNITY_MATRIX_P[2][0],UNITY_MATRIX_P[3][0]),asfloat(r0.xxxx),asfloat(r2.xyzw)))).xyzw;
// mad r2.xyzw, cb4[7].xyzw, r0.zzzz, r2.xyzw
r2.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][2],UNITY_MATRIX_P[1][2],UNITY_MATRIX_P[2][2],UNITY_MATRIX_P[3][2]),asfloat(r0.zzzz),asfloat(r2.xyzw)))).xyzw;
// mad r1.xyzw, cb4[8].xyzw, r1.xxxx, r2.xyzw
r1.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][3],UNITY_MATRIX_P[1][3],UNITY_MATRIX_P[2][3],UNITY_MATRIX_P[3][3]),asfloat(r1.xxxx),asfloat(r2.xyzw)))).xyzw;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[41].y
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).x;
// lt r0.y, cb0[41].z, l(0x3f733333)
r0.y=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).y;
// and r0.y, r0.y, r0.x
r0.y=((r0.yyyy)&(r0.xxxx)).y;
// mul r0.z, cb0[64].w, cb1[6].x
r0.z=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).z;
// mul r2.x, r1.w, cb0[64].z
r2.x=(asuint((asfloat(r1.wwww))*(float4(_mhyJittered.z,_mhyJittered.z,_mhyJittered.z,_mhyJittered.z)))).x;
// mul r2.y, r1.w, r0.z
r2.y=(asuint((asfloat(r1.wwww))*(asfloat(r0.zzzz)))).y;
// mad r2.xy, r2.xyxx, l(0x40000000, 0x40000000, 0x00000000, 0x00000000), r1.xyxx
r2.xy=(asuint(mad(asfloat(r2.xyxx),asfloat(uint4(0x40000000u,0x40000000u,0x00000000u,0x00000000u)),asfloat(r1.xyxx)))).xy;
// movc r1.xy, r0.yyyy, r2.xyxx, r1.xyxx
r1.xy=(uint4((r0.yyyy).x!=0u?(r2.xyxx).x:(r1.xyxx).x,(r0.yyyy).y!=0u?(r2.xyxx).y:(r1.xyxx).y,(r0.yyyy).z!=0u?(r2.xyxx).z:(r1.xyxx).z,(r0.yyyy).w!=0u?(r2.xyxx).w:(r1.xyxx).w)).xy;
// mov r2.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r2.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r2.y, cb1[6].x
r2.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r2.xyz, r1.xywx, r2.xyzx
r2.xyz=(asuint((asfloat(r1.xywx))*(asfloat(r2.xyzx)))).xyz;
// mul r2.w, r2.y, l(0x3f000000)
r2.w=(asuint((asfloat(r2.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add r2.xy, r2.zzzz, r2.xwxx
r2.xy=(asuint((asfloat(r2.zzzz))+(asfloat(r2.xwxx)))).xy;
// mov r2.z, cb0[41].z
r2.z=(asuint(float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))).z;
// mov r2.w, r1.w
r2.w=(r1.wwww).w;
// and o4.xyzw, r0.xxxx, r2.xyzw
o4.xyzw=((r0.xxxx)&(r2.xyzw)).xyzw;
// mad o2.xy, v4.xyxx, cb0[40].xyxx, cb0[40].zwzz
o2.xy=(asuint(mad(v4.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mov o0.xyzw, r1.xyzw
o0.xyzw=(r1.xyzw).xyzw;
// mov o1.xyz, cb0[27].xyzx
o1.xyz=(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).xyz;
// mov o1.w, r0.w
o1.w=(r0.wwww).w;
// mov o3.xyz, l(0x00000000,0x00000000,0x00000000,0x00000000)
o3.xyz=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).xyz;
// endif
}
// ret
OutlineOutput output;
output.o0=asfloat(o0);
output.o1=asfloat(o1);
output.o2=asfloat(o2);
output.o3=asfloat(o3);
output.o4=asfloat(o4);
return output;
}
SourceGBuffer SourceOutlineBody(OutlineOutput input) {
float4 v0=input.o0;
float4 v1=input.o1;
float4 v2=input.o2;
float4 v3=input.o3;
float4 v4=input.o4;
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[36].y
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseClipPlane,_UseClipPlane,_UseClipPlane,_UseClipPlane)))*0xffffffffu).x;
// add r0.y, v1.w, l(0xbc23d70a)
r0.y=(asuint((v1.wwww)+(asfloat(uint4(0xbc23d70au,0xbc23d70au,0xbc23d70au,0xbc23d70au))))).y;
// lt r0.y, r0.y, l(0x00000000)
r0.y=(uint4((asfloat(r0.yyyy))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).y;
// and r0.x, r0.x, r0.y
r0.x=((r0.xxxx)&(r0.yyyy)).x;
// discard_nz r0.x
if((r0.xxxx).x!=0u) discard;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[41].y
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// lt r0.x, cb0[41].z, l(0x3f733333)
r0.x=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// div r0.xy, v4.yxyy, v4.wwww
r0.xy=(asuint((v4.yxyy)/(v4.wwww))).xy;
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
// mad r0.x, cb0[41].z, l(0x41880000), -r0.x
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
// sample_indexable(texture2d)(float,float,float,float) r0.x, v2.xyxx, t0.wxyz, s0
r0.x=(asuint((_MainTex.Sample(sampler_MainTex,(v2.xyxx).xy)).wxyz)).x;
// eq r0.y, cb0[39].x, l(0x3f800000)
r0.y=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).y;
// add r0.x, r0.x, -cb0[39].y
r0.x=(asuint((asfloat(r0.xxxx))+(-(float4(_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff))))).x;
// lt r0.x, r0.x, l(0x00000000)
r0.x=(uint4((asfloat(r0.xxxx))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).x;
// and r0.x, r0.y, r0.x
r0.x=((r0.yyyy)&(r0.xxxx)).x;
// discard_nz r0.x
if((r0.xxxx).x!=0u) discard;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[85].x
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2)))*0xffffffffu).x;
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[86].w
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)))*0xffffffffu).y;
// or r0.z, r0.y, r0.x
r0.z=((r0.yyyy)|(r0.xxxx)).z;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[88].w
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))*0xffffffffu).w;
// or r0.z, r0.w, r0.z
r0.z=((r0.wwww)|(r0.zzzz)).z;
// ne r1.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[90].w
r1.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))*0xffffffffu).x;
// or r0.z, r0.z, r1.x
r0.z=((r0.zzzz)|(r1.xxxx)).z;
// if_nz r0.z
if((r0.zzzz).x!=0u) {
// sample_indexable(texture2d)(float,float,float,float) r0.z, v2.xyxx, t1.xywz, s1
r0.z=(asuint((_LightMapTex.Sample(sampler_LightMapTex,(v2.xyxx).xy)).xywz)).z;
// ge r2.xyzw, r0.zzzz, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r2.xyzw=(uint4((asfloat(r0.zzzz))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// mul r1.yzw, cb0[85].yyzw, cb0[86].xxyz
r1.yzw=(asuint((float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z))*(float4(_OutlineColor2.x,_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z)))).yzw;
// and r0.xy, r0.xyxx, r2.xyxx
r0.xy=((r0.xyxx)&(r2.xyxx)).xy;
// lt r3.xyz, r0.zzzz, l(0x3f19999a, 0x3ecccccd, 0x3f4ccccd, 0x00000000)
r3.xyz=(uint4((asfloat(r0.zzzz))<(asfloat(uint4(0x3f19999au,0x3ecccccdu,0x3f4ccccdu,0x00000000u))))*0xffffffffu).xyz;
// mul r4.xyz, cb0[87].xyzx, cb0[88].xyzx
r4.xyz=(asuint((float4(_Color3.x,_Color3.y,_Color3.z,_Color3.x))*(float4(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z,_OutlineColor3.x)))).xyz;
// and r0.z, r0.w, r2.z
r0.z=((r0.wwww)&(r2.zzzz)).z;
// mul r2.xyz, cb0[89].xyzx, cb0[90].xyzx
r2.xyz=(asuint((float4(_Color4.x,_Color4.y,_Color4.z,_Color4.x))*(float4(_OutlineColor4.x,_OutlineColor4.y,_OutlineColor4.z,_OutlineColor4.x)))).xyz;
// and r0.w, r1.x, r2.w
r0.w=((r1.xxxx)&(r2.wwww)).w;
// and r0.yzw, r0.yyzw, r3.xxyz
r0.yzw=((r0.yyzw)&(r3.xxyz)).yzw;
// mul r3.xyz, cb0[91].xyzx, cb0[92].xyzx
r3.xyz=(asuint((float4(_Color5.x,_Color5.y,_Color5.z,_Color5.x))*(float4(_OutlineColor5.x,_OutlineColor5.y,_OutlineColor5.z,_OutlineColor5.x)))).xyz;
// mul r5.xyz, cb0[25].xyzx, cb0[27].xyzx
r5.xyz=(asuint((float4(_Color.x,_Color.y,_Color.z,_Color.x))*(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x)))).xyz;
// movc r3.xyz, r0.wwww, r3.xyzx, r5.xyzx
r3.xyz=(uint4((r0.wwww).x!=0u?(r3.xyzx).x:(r5.xyzx).x,(r0.wwww).y!=0u?(r3.xyzx).y:(r5.xyzx).y,(r0.wwww).z!=0u?(r3.xyzx).z:(r5.xyzx).z,(r0.wwww).w!=0u?(r3.xyzx).w:(r5.xyzx).w)).xyz;
// movc r2.xyz, r0.zzzz, r2.xyzx, r3.xyzx
r2.xyz=(uint4((r0.zzzz).x!=0u?(r2.xyzx).x:(r3.xyzx).x,(r0.zzzz).y!=0u?(r2.xyzx).y:(r3.xyzx).y,(r0.zzzz).z!=0u?(r2.xyzx).z:(r3.xyzx).z,(r0.zzzz).w!=0u?(r2.xyzx).w:(r3.xyzx).w)).xyz;
// movc r0.yzw, r0.yyyy, r4.xxyz, r2.xxyz
r0.yzw=(uint4((r0.yyyy).x!=0u?(r4.xxyz).x:(r2.xxyz).x,(r0.yyyy).y!=0u?(r4.xxyz).y:(r2.xxyz).y,(r0.yyyy).z!=0u?(r4.xxyz).z:(r2.xxyz).z,(r0.yyyy).w!=0u?(r4.xxyz).w:(r2.xxyz).w)).yzw;
// movc r0.xyz, r0.xxxx, r1.yzwy, r0.yzwy
r0.xyz=(uint4((r0.xxxx).x!=0u?(r1.yzwy).x:(r0.yzwy).x,(r0.xxxx).y!=0u?(r1.yzwy).y:(r0.yzwy).y,(r0.xxxx).z!=0u?(r1.yzwy).z:(r0.yzwy).z,(r0.xxxx).w!=0u?(r1.yzwy).w:(r0.yzwy).w)).xyz;
// else
} else {
// mov r0.xyz, v1.xyzx
r0.xyz=(asuint(v1.xyzx)).xyz;
// endif
}
// ftou r0.w, cb0[38].x
r0.w=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).w;
// and r0.w, r0.w, l(0x0000000f)
r0.w=((r0.wwww)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).w;
// utof r0.w, r0.w
r0.w=(asuint(float4(r0.wwww))).w;
// mul o5.x, r0.w, l(0x3b808081)
o5.x=(asuint((asfloat(r0.wwww))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[11].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).w;
// mul r1.x, cb0[11].y, l(0x3b808081)
r1.x=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// movc o2.z, r0.w, r1.x, r0.z
o2.z=(uint4((r0.wwww).x!=0u?(r1.xxxx).x:(r0.zzzz).x,(r0.wwww).y!=0u?(r1.xxxx).y:(r0.zzzz).y,(r0.wwww).z!=0u?(r1.xxxx).z:(r0.zzzz).z,(r0.wwww).w!=0u?(r1.xxxx).w:(r0.zzzz).w)).z;
// mad o0.xyz, v3.xyzx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(v3.xyzx,asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// mov o0.w, l(0x00000000)
o0.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov o1.xyz, r0.xyzx
o1.xyz=(r0.xyzx).xyz;
// mov o1.w, l(0x3e64f92e)
o1.w=(uint4(0x3e64f92eu,0x3e64f92eu,0x3e64f92eu,0x3e64f92eu)).w;
// mov o2.xy, r0.xyxx
o2.xy=(r0.xyxx).xy;
// mov o2.w, cb0[63].z
o2.w=(asuint(float4(_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold))).w;
// mov o3.x, l(0x3ca0a0a1)
o3.x=(uint4(0x3ca0a0a1u,0x3ca0a0a1u,0x3ca0a0a1u,0x3ca0a0a1u)).x;
// mov o4.x, cb0[63].z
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
    SourceGBuffer g=SourceOutlineBody(input);
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o4.xy/input.o4.w,input.o0.xy);
    float3 sourceRay=(input.o3.xyz-_WorldSpaceCameraPos)/linear01;
    // Original Outline always emits material ID 5. With no local lights, original
    // Deferred0321 ignores rim/view-ray/offset-depth in this exact material branch.
    return SourceDeferred(g,sourceScreen,sourceRay,depth);
}
SourceGBuffer outlineProbe(OutlineOutput input) { return SourceOutlineBody(input); }

ENDCG

Pass {
Name "SOURCE_BODY_DEFERRED"
Tags {"LightMode"="ForwardBase"}
CGPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment frag
#pragma shader_feature_local FACE_MAP_NEW_ON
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
#pragma shader_feature_local FACE_MAP_NEW_ON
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
#pragma shader_feature_local FACE_MAP_NEW_ON
#pragma shader_feature_local TOON_LIGHTMAP_ON
#pragma shader_feature_local TOON_SPECULAR_ON
ENDCG
}
}
}
