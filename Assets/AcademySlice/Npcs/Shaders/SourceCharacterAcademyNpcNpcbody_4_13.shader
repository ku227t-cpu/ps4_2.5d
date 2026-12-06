// Source BODY + original Deferred0321. Candidate environment limits: CharacterShaders/port-manifest.json.
Shader "PSIV/SourceCharacterAcademyNpcNpcbody_4_13" {
Properties {
        _DummyMainSettings ("_DummyMainSettings", Float) = 0
        _SHADER_LERP_MATERIAL_ID ("_SHADER_LERP_MATERIAL_ID", Float) = 0
        _ElementViewEleID ("_ElementViewEleID", Float) = 0
        _UseMaskInShadowExport ("_UseMaskInShadowExport", Float) = 0
        _UsePVMask1 ("_UsePVMask1", Float) = 0
        [NoScaleOffset] _PVMask1 ("_PVMask1", 2D) = "black" {}
        _UsePVMask2 ("_UsePVMask2", Float) = 0
        [NoScaleOffset] _PVMask2 ("_PVMask2", 2D) = "black" {}
        _FlareType ("_FlareType", Float) = 0
        _CharacterMainTex ("_CharacterMainTex", Float) = 0
        _MainTex ("_MainTex", 2D) = "white" {}
        _MainTexAlphaUse ("_MainTexAlphaUse", Float) = 0
        _MainTexAlphaCutoff ("_MainTexAlphaCutoff", Range(0,1)) = 0.5
        _Color ("_Color", Color) = (1,1,1,1)
        _UseToonLightMap ("_UseToonLightMap", Float) = 0
        [NoScaleOffset] _LightMapTex ("_LightMapTex", 2D) = "gray" {}
        _UseBumpMap ("_UseBumpMap", Float) = 0
        [NoScaleOffset] _BumpMap ("_BumpMap", 2D) = "black" {}
        _BumpScale ("_BumpScale", Range(0.0000999999975,1)) = 1
        _UseMobileBumpCompressSmooth ("_UseMobileBumpCompressSmooth", Float) = 0
        _CharacterShadow ("_CharacterShadow", Float) = 0
        _FirstShadowMultColor ("_FirstShadowMultColor", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor ("_CoolShadowMultColor", Color) = (0.899999976,0.699999988,0.75,1)
        _UseShadowRamp ("_UseShadowRamp", Float) = 0
        _PackedShadowRampTex ("_PackedShadowRampTex", 2D) = "grey" {}
        _UseSpecular ("_UseSpecular", Float) = 0
        _Shininess ("_Shininess", Range(0.100000001,100)) = 10
        _SpecMulti ("_SpecMulti", Range(0,1)) = 0.100000001
        _MetalMaterial ("_MetalMaterial", Float) = 0
        _MTMap ("_MTMap", 2D) = "white" {}
        _MTMapBrightness ("_MTMapBrightness", Float) = 1
        _MTMapTileScale ("_MTMapTileScale", Float) = 1
        [HDR] _MTMapDarkColor ("_MTMapDarkColor", Color) = (0,0,0,0)
        _MTShadowMultiColor ("_MTShadowMultiColor", Color) = (0.800000012,0.800000012,0.800000012,0.800000012)
        _MTShininess ("_MTShininess", Float) = 11
        _MTSpecularScale ("_MTSpecularScale", Float) = 60
        _MTSpecularRamp ("_MTSpecularRamp", 2D) = "grey" {}
        _MTSpecularAO ("_MTSpecularAO", Float) = 0
        _CharacterEmission ("_CharacterEmission", Float) = 0
        [HDR] _EmissionColor_MHY ("_EmissionColor_MHY", Color) = (1,1,1,1)
        _DummyOutline ("_DummyOutline", Float) = 0
        [HDR] _OutlineColor ("_OutlineColor", Color) = (0,0,0,1)
        _OutLineZOffset ("_OutLineZOffset", Range(0,0.100000001)) = 0
        _OutLineIntensity ("_OutLineIntensity", Range(0,1)) = 0
        _DummyMaterial2 ("_DummyMaterial2", Float) = 0
        _UseMaterial2 ("_UseMaterial2", Float) = 0
        _Color2 ("_Color2", Color) = (1,1,1,1)
        _FirstShadowMultColor2 ("_FirstShadowMultColor2", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor2 ("_CoolShadowMultColor2", Color) = (0.899999976,0.699999988,0.75,1)
        [HDR] _SpecularColor2 ("_SpecularColor2", Color) = (1,1,1,1)
        _OutLineIntensity2 ("_OutLineIntensity2", Range(0,1)) = 0
        _OutlineColor2 ("_OutlineColor2", Color) = (0,0,0,1)
        _DummyMaterial3 ("_DummyMaterial3", Float) = 0
        _UseMaterial3 ("_UseMaterial3", Float) = 0
        _Color3 ("_Color3", Color) = (1,1,1,1)
        _FirstShadowMultColor3 ("_FirstShadowMultColor3", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor3 ("_CoolShadowMultColor3", Color) = (0.899999976,0.699999988,0.75,1)
        [HDR] _SpecularColor3 ("_SpecularColor3", Color) = (1,1,1,1)
        _OutLineIntensity3 ("_OutLineIntensity3", Range(0,1)) = 0
        _OutlineColor3 ("_OutlineColor3", Color) = (0,0,0,1)
        _DummyMaterial4 ("_DummyMaterial4", Float) = 0
        _UseMaterial4 ("_UseMaterial4", Float) = 0
        _Color4 ("_Color4", Color) = (1,1,1,1)
        _FirstShadowMultColor4 ("_FirstShadowMultColor4", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor4 ("_CoolShadowMultColor4", Color) = (0.899999976,0.699999988,0.75,1)
        [HDR] _SpecularColor4 ("_SpecularColor4", Color) = (1,1,1,1)
        _OutLineIntensity4 ("_OutLineIntensity4", Range(0,1)) = 0
        _OutlineColor4 ("_OutlineColor4", Color) = (0,0,0,1)
        _DummyMaterial5 ("_DummyMaterial5", Float) = 0
        _UseMaterial5 ("_UseMaterial5", Float) = 0
        _Color5 ("_Color5", Color) = (1,1,1,1)
        _FirstShadowMultColor5 ("_FirstShadowMultColor5", Color) = (0.899999976,0.699999988,0.75,1)
        _CoolShadowMultColor5 ("_CoolShadowMultColor5", Color) = (0.899999976,0.699999988,0.75,1)
        [HDR] _SpecularColor5 ("_SpecularColor5", Color) = (1,1,1,1)
        _OutLineIntensity5 ("_OutLineIntensity5", Range(0,1)) = 0
        _OutlineColor5 ("_OutlineColor5", Color) = (0,0,0,1)
        _UseFaceMapNew ("_UseFaceMapNew", Float) = 0
        [NoScaleOffset] _FaceMapTex ("_FaceMapTex", 2D) = "gray" {}
        _FaceMapRotateOffset ("_FaceMapRotateOffset", Range(-1,1)) = 0
        _FaceMapSoftness ("_FaceMapSoftness", Range(0.000000999999997,1)) = 0.000000999999997
        _DrawBackFace ("_DrawBackFace", Float) = 0
        _BackFaceColorMode ("_BackFaceColorMode", Float) = 0
        _DummyHitColor ("_DummyHitColor", Float) = 0
        _HitColor ("_HitColor", Color) = (0,0,0,0)
        _ElementRimColor ("_ElementRimColor", Color) = (0,0,0,0)
        _HitColorScaler ("_HitColorScaler", Float) = 6
        _HitColorFresnelPower ("_HitColorFresnelPower", Float) = 1.5
        _EmissionStrengthLerp ("_EmissionStrengthLerp", Range(0,1)) = 0
        _DummyUseDither ("_DummyUseDither", Float) = 0
        _UsingDitherAlpha ("_UsingDitherAlpha", Float) = 0
        _DitherAlpha ("_DitherAlpha", Range(0,1)) = 1
        _Dx11ShaderScore ("_Dx11ShaderScore", Float) = 0
        [HideInInspector] _Dx11ShaderVsScore ("_Dx11ShaderVsScore", Float) = 0
        [HideInInspector] _Dx11ShaderPsScore ("_Dx11ShaderPsScore", Float) = 0
        _PolygonOffsetFactor ("_PolygonOffsetFactor", Float) = 0
        _PolygonOffsetUnit ("_PolygonOffsetUnit", Float) = 0
        _OutlinePolygonOffsetFactor ("_OutlinePolygonOffsetFactor", Float) = 0
        _OutlinePolygonOffsetUnit ("_OutlinePolygonOffsetUnit", Float) = 0
        _CullMode ("_CullMode", Float) = 2
        _OutlineMotionVectorsCull ("_OutlineMotionVectorsCull", Float) = 1
        _Zwrite ("_Zwrite", Float) = 1
        _Ztest ("_Ztest", Float) = 4
        _SrcBlendMode ("_SrcBlendMode", Float) = 1
        _DstBlendMode ("_DstBlendMode", Float) = 0
        _BlendOP ("_BlendOP", Float) = 0
        _FlattenState ("_FlattenState", Float) = 0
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
#include "Lighting.cginc"
float4 _AmbientSensorUVs;
float _AutoExposureScale;
float _BackFaceColorMode;
float _CharacterAmbientSensorForceShadowOn;
float _CharacterAmbientSensorShadowOn;
float4 _Color;
float4 _Color2;
float4 _Color3;
float4 _Color4;
float4 _Color5;
float4 _CoolShadowMultColor;
float4 _CoolShadowMultColor2;
float4 _CoolShadowMultColor3;
float4 _CoolShadowMultColor4;
float4 _CoolShadowMultColor5;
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
float4 _EmissionColor_MHY;
float _EmissionStrengthLerp;
float4 _FirstShadowMultColor;
float4 _FirstShadowMultColor2;
float4 _FirstShadowMultColor3;
float4 _FirstShadowMultColor4;
float4 _FirstShadowMultColor5;
float _FlareType;
float4 _HitColor;
float _HitColorFresnelPower;
float _HitColorScaler;
float _IsRenderingHalfResShell;
float _MainTexAlphaCutoff;
float _MainTexAlphaUse;
float4 _MainTex_ST;
float4 _OutlineColor;
float _Shininess;
float4 _SourceCharacterAmbientSHW;
float _SpecMulti;
float4 _SpecularColor2;
float4 _SpecularColor3;
float4 _SpecularColor4;
float4 _SpecularColor5;
float _TextureBiasWhenDithering;
float _UseMaterial2;
float _UseMaterial3;
float _UseMaterial4;
float _UseMaterial5;
float _UsingDitherAlpha;
float4 _mhyJittered;
float4 mhy_AvatarLightDir;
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
Texture2D<float4> _CameraDepthTexture;
Texture3D<float4> _LightListMaskLookupTexture;
Texture2D<float4> _PrevExposureTex;
SamplerState sampler_CameraDepthTexture;
SamplerState sampler_LightMapTex;
SamplerState sampler_MainTex;
SamplerState sampler_Source_point_clamp;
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

struct Input {float4 v0:POSITION0;float4 v1:NORMAL0;float4 v2:TANGENT0;float4 v3:COLOR0;float4 v4:TEXCOORD0;float4 v5:TEXCOORD1;float4 v6:TEXCOORD2;float4 v7:TEXCOORD3;};
struct Output {float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD2;float4 o5:TEXCOORD3;float4 o6:TEXCOORD4;float4 o7:TEXCOORD5;float4 o8:TEXCOORD7;};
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
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0,o6=0,o7=0,o8=0;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb5[0].y
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn,_CharacterAmbientSensorShadowOn)))*0xffffffffu).x;
// if_nz r0.x
if((r0.xxxx).x!=0u) {
// sample_l_indexable(texture2d)(float,float,float,float) r0.x, cb5[10].xyxx, t0.xyzw, s0, l(0x00000000)
r0.x=(asuint((_CharacterAmbientSensorTex.SampleLevel(sampler_Source_point_clamp,(float4(_AmbientSensorUVs.x,_AmbientSensorUVs.y,_AmbientSensorUVs.x,_AmbientSensorUVs.x)).xy,(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))).x)).xyzw)).x;
// lt r0.x, l(0x3f000000), r0.x
r0.x=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(asfloat(r0.xxxx)))*0xffffffffu).x;
// and r0.x, r0.x, l(0x3f800000)
r0.x=((r0.xxxx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// else
} else {
// ne r0.y, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb5[0].z
r0.y=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn,_CharacterAmbientSensorForceShadowOn)))*0xffffffffu).y;
// and r0.x, r0.y, l(0x3f800000)
r0.x=((r0.yyyy)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).x;
// endif
}
// lt r0.y, l(0x3f000000), cb5[12].w
r0.y=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w,mhy_CharacterOverrideLightDirInShadow.w)))*0xffffffffu).y;
// movc r0.x, r0.y, l(0x3f800000), r0.x
r0.x=(uint4((r0.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.xxxx).w)).x;
// lt r0.y, l(0x3f000000), cb5[11].w
r0.y=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).y;
// lt r0.z, l(0x3f000000), cb0[115].x
r0.z=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow,mhy_CharacterReceiveShadow)))*0xffffffffu).z;
// or r0.y, r0.z, r0.y
r0.y=((r0.zzzz)|(r0.yyyy)).y;
// movc o6.w, r0.y, l(0x00000000), r0.x
o6.w=(uint4((r0.yyyy).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r0.xxxx).x,(r0.yyyy).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r0.xxxx).y,(r0.yyyy).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r0.xxxx).z,(r0.yyyy).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r0.xxxx).w)).w;
// mul r0.xyz, v0.yyyy, cb2[1].xyzx
r0.xyz=(asuint((v0.yyyy)*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r0.xyz, cb2[0].xyzx, v0.xxxx, r0.xyzx
r0.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),v0.xxxx,asfloat(r0.xyzx)))).xyz;
// mad r0.xyz, cb2[2].xyzx, v0.zzzz, r0.xyzx
r0.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),v0.zzzz,asfloat(r0.xyzx)))).xyz;
// add r0.xyz, r0.xyzx, cb2[3].xyzx
r0.xyz=(asuint((asfloat(r0.xyzx))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3])))).xyz;
// dp3 r1.x, v1.xyzx, cb2[4].xyzx
r1.x=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[0][0])).xyz).xxxx)).x;
// dp3 r1.y, v1.xyzx, cb2[5].xyzx
r1.y=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[0][1])).xyz).xxxx)).y;
// dp3 r1.z, v1.xyzx, cb2[6].xyzx
r1.z=(asuint(dot((v1.xyzx).xyz,(float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[0][2])).xyz).xxxx)).z;
// dp3 r0.w, r1.xyzx, r1.xyzx
r0.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// rsq r0.w, r0.w
r0.w=(asuint(rsqrt(asfloat(r0.wwww)))).w;
// mul o7.xyz, r0.wwww, r1.xyzx
o7.xyz=(asuint((asfloat(r0.wwww))*(asfloat(r1.xyzx)))).xyz;
// add r1.xyw, -cb1[5].xyxz, cb2[3].xyxz
r1.xyw=(asuint((-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// mov r2.x, cb2[0].x
r2.x=(asuint(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0]))).x;
// mov r2.y, cb2[1].x
r2.y=(asuint(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1]))).y;
// mov r2.z, cb2[2].x
r2.z=(asuint(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2]))).z;
// mov r2.w, r1.x
r2.w=(r1.xxxx).w;
// mov r3.xyz, v0.xyzx
r3.xyz=(asuint(v0.xyzx)).xyz;
// mov r3.w, l(0x3f800000)
r3.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// dp4 r0.w, r2.xyzw, r3.xyzw
r0.w=(asuint(dot((asfloat(r2.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).w;
// mov r2.x, cb2[0].y
r2.x=(asuint(float4(unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0]))).x;
// mov r2.y, cb2[1].y
r2.y=(asuint(float4(unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1]))).y;
// mov r2.z, cb2[2].y
r2.z=(asuint(float4(unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2]))).z;
// mov r2.w, r1.y
r2.w=(r1.yyyy).w;
// dp4 r2.x, r2.xyzw, r3.xyzw
r2.x=(asuint(dot((asfloat(r2.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).x;
// mov r1.x, cb2[0].z
r1.x=(asuint(float4(unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0]))).x;
// mov r1.y, cb2[1].z
r1.y=(asuint(float4(unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1]))).y;
// mov r1.z, cb2[2].z
r1.z=(asuint(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2]))).z;
// dp4 r1.x, r1.xyzw, r3.xyzw
r1.x=(asuint(dot((asfloat(r1.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).x;
// mov r4.x, cb2[0].w
r4.x=(asuint(float4(unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0]))).x;
// mov r4.y, cb2[1].w
r4.y=(asuint(float4(unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1]))).y;
// mov r4.z, cb2[2].w
r4.z=(asuint(float4(unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2]))).z;
// mov r4.w, cb2[3].w
r4.w=(asuint(float4(unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3]))).w;
// dp4 r1.y, r4.xyzw, r3.xyzw
r1.y=(asuint(dot((asfloat(r4.xyzw)).xyzw,(asfloat(r3.xyzw)).xyzw).xxxx)).y;
// mul r2.xyzw, r2.xxxx, cb3[22].xyzw
r2.xyzw=(asuint((asfloat(r2.xxxx))*(float4(unity_MatrixVPZero[0][1],unity_MatrixVPZero[1][1],unity_MatrixVPZero[2][1],unity_MatrixVPZero[3][1])))).xyzw;
// mad r2.xyzw, cb3[21].xyzw, r0.wwww, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][0],unity_MatrixVPZero[1][0],unity_MatrixVPZero[2][0],unity_MatrixVPZero[3][0]),asfloat(r0.wwww),asfloat(r2.xyzw)))).xyzw;
// mad r2.xyzw, cb3[23].xyzw, r1.xxxx, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][2],unity_MatrixVPZero[1][2],unity_MatrixVPZero[2][2],unity_MatrixVPZero[3][2]),asfloat(r1.xxxx),asfloat(r2.xyzw)))).xyzw;
// mad r1.xyzw, cb3[24].xywz, r1.yyyy, r2.xywz
r1.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][3],unity_MatrixVPZero[1][3],unity_MatrixVPZero[3][3],unity_MatrixVPZero[2][3]),asfloat(r1.yyyy),asfloat(r2.xywz)))).xyzw;
// ne r0.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb5[1].x
r0.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).w;
// lt r2.x, cb5[1].y, l(0x3f733333)
r2.x=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).x;
// and r0.w, r0.w, r2.x
r0.w=((r0.wwww)&(r2.xxxx)).w;
// if_nz r0.w
if((r0.wwww).x!=0u) {
// mul r0.w, cb0[99].w, cb1[6].x
r0.w=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).w;
// mul r2.x, r1.z, cb0[99].z
r2.x=(asuint((asfloat(r1.zzzz))*(float4(_mhyJittered.z,_mhyJittered.z,_mhyJittered.z,_mhyJittered.z)))).x;
// mul r2.y, r1.z, r0.w
r2.y=(asuint((asfloat(r1.zzzz))*(asfloat(r0.wwww)))).y;
// mad r1.xy, r2.xyxx, l(0x40000000, 0x40000000, 0x00000000, 0x00000000), r1.xyxx
r1.xy=(asuint(mad(asfloat(r2.xyxx),asfloat(uint4(0x40000000u,0x40000000u,0x00000000u,0x00000000u)),asfloat(r1.xyxx)))).xy;
// mov r2.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r2.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r2.y, cb1[6].x
r2.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r2.xyz, r1.xyzx, r2.xyzx
r2.xyz=(asuint((asfloat(r1.xyzx))*(asfloat(r2.xyzx)))).xyz;
// mul r2.w, r2.y, l(0x3f000000)
r2.w=(asuint((asfloat(r2.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add r2.xy, r2.zzzz, r2.xwxx
r2.xy=(asuint((asfloat(r2.zzzz))+(asfloat(r2.xwxx)))).xy;
// else
} else {
// mov r3.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r3.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r3.y, cb1[6].x
r3.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r3.xyz, r1.xyzx, r3.xyzx
r3.xyz=(asuint((asfloat(r1.xyzx))*(asfloat(r3.xyzx)))).xyz;
// mul r3.w, r3.y, l(0x3f000000)
r3.w=(asuint((asfloat(r3.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add r2.xy, r3.zzzz, r3.xwxx
r2.xy=(asuint((asfloat(r3.zzzz))+(asfloat(r3.xwxx)))).xy;
// endif
}
// mad o2.xy, v4.xyxx, cb4[1].xyxx, cb4[1].zwzz
o2.xy=(asuint(mad(v4.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mad o3.xy, v5.xyxx, cb4[1].xyxx, cb4[1].zwzz
o3.xy=(asuint(mad(v5.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// add o8.xyz, -r0.xyzx, cb2[3].xyzx
o8.xyz=(asuint((-(asfloat(r0.xyzx)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3])))).xyz;
// mov o0.xyzw, r1.xywz
o0.xyzw=(r1.xywz).xyzw;
// mov o1.xyzw, v3.xyzw
o1.xyzw=(asuint(v3.xyzw)).xyzw;
// mov o2.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o2.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o3.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o3.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o4.xy, v6.xyxx
o4.xy=(asuint(v6.xyxx)).xy;
// mov o4.zw, v7.xxxy
o4.zw=(asuint(v7.xxxy)).zw;
// mov r2.zw, r1.wwwz
r2.zw=(r1.wwwz).zw;
// mov o5.xyzw, r2.xyzw
o5.xyzw=(r2.xyzw).xyzw;
// mov o6.xyz, r0.xyzx
o6.xyz=(r0.xyzx).xyz;
// mov o7.w, l(0x3f800000)
o7.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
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
SourceGBuffer SourceBody(Output input,bool sourceFrontFace:SV_IsFrontFace) {
float4 v0=input.o0;
float4 v1=input.o1;
float4 v2=input.o2;
float4 v3=input.o3;
float4 v4=input.o4;
float4 v5=input.o5;
float4 v6=input.o6;
float4 v7=input.o7;
float4 v8=input.o8;
float4 v9=asfloat(sourceFrontFace ? 0xffffffffu : 0u);
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,r6=0,r7=0,r8=0,r9=0,r10=0,r11=0,r12=0,r13=0,r14=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// add r0.xy, cb3[1].yzyy, l(0xbf800000, 0xbf800000, 0x00000000, 0x00000000)
r0.xy=(asuint((float4(_DitherAlpha,_TextureBiasWhenDithering,_DitherAlpha,_DitherAlpha))+(asfloat(uint4(0xbf800000u,0xbf800000u,0x00000000u,0x00000000u))))).xy;
// mad r0.x, cb3[1].x, r0.x, l(0x3f800000)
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
// dp3 r0.x, v7.xyzx, v7.xyzx
r0.x=(asuint(dot((v7.xyzx).xyz,(v7.xyzx).xyz).xxxx)).x;
// rsq r0.x, r0.x
r0.x=(asuint(rsqrt(asfloat(r0.xxxx)))).x;
// mul r0.xzw, r0.xxxx, v7.xxyz
r0.xzw=(asuint((asfloat(r0.xxxx))*(v7.xxyz))).xzw;
// add r1.xyz, -v6.xyzx, cb1[5].xyzx
r1.xyz=(asuint((-(v6.xyzx))+(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,_WorldSpaceCameraPos.x)))).xyz;
// dp3 r1.w, r1.xyzx, r1.xyzx
r1.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r2.xyz, r1.wwww, r1.xyzx
r2.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r1.xyzx)))).xyz;
// lt r3.xy, l(0x00000000, 0x3f000000, 0x00000000, 0x00000000), cb3[11].wwww
r3.xy=(uint4((asfloat(uint4(0x00000000u,0x3f000000u,0x00000000u,0x00000000u)))<(float4(mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w,mhy_CharacterOverrideLightDir.w)))*0xffffffffu).xy;
// ne r2.w, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v7.w
r2.w=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v7.wwww))*0xffffffffu).w;
// movc r4.xyz, r2.wwww, cb3[12].xyzx, cb3[11].xyzx
r4.xyz=(uint4((r2.wwww).x!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).x:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).x,(r2.wwww).y!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).y:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).y,(r2.wwww).z!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).z:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).z,(r2.wwww).w!=0u?(asuint(float4(mhy_CharacterOverrideLightDirInShadow.x,mhy_CharacterOverrideLightDirInShadow.y,mhy_CharacterOverrideLightDirInShadow.z,mhy_CharacterOverrideLightDirInShadow.x))).w:(asuint(float4(mhy_CharacterOverrideLightDir.x,mhy_CharacterOverrideLightDir.y,mhy_CharacterOverrideLightDir.z,mhy_CharacterOverrideLightDir.x))).w)).xyz;
// movc r3.xzw, r3.xxxx, r4.xxyz, cb0[100].xxyz
r3.xzw=(uint4((r3.xxxx).x!=0u?(r4.xxyz).x:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).x,(r3.xxxx).y!=0u?(r4.xxyz).y:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).y,(r3.xxxx).z!=0u?(r4.xxyz).z:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).z,(r3.xxxx).w!=0u?(r4.xxyz).w:(asuint(float4(mhy_AvatarLightDir.x,mhy_AvatarLightDir.x,mhy_AvatarLightDir.y,mhy_AvatarLightDir.z))).w)).xzw;
// lt r2.w, l(0x3f000000), cb0[100].w
r2.w=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))<(float4(mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w,mhy_AvatarLightDir.w)))*0xffffffffu).w;
// add r4.x, cb0[2].w, cb0[2].w
r4.x=(asuint((float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w))+(float4(_LightColor0.w,_LightColor0.w,_LightColor0.w,_LightColor0.w)))).x;
// min r4.x, r4.x, l(0x3f800000)
r4.x=(asuint(min(asfloat(r4.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// movc r2.w, r2.w, r4.x, l(0x3f800000)
r2.w=(uint4((r2.wwww).x!=0u?(r4.xxxx).x:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x,(r2.wwww).y!=0u?(r4.xxxx).y:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y,(r2.wwww).z!=0u?(r4.xxxx).z:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z,(r2.wwww).w!=0u?(r4.xxxx).w:(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w)).w;
// mad r1.xyz, r1.xyzx, r1.wwww, r3.xzwx
r1.xyz=(asuint(mad(asfloat(r1.xyzx),asfloat(r1.wwww),asfloat(r3.xzwx)))).xyz;
// dp3 r1.w, r1.xyzx, r1.xyzx
r1.w=(asuint(dot((asfloat(r1.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).w;
// rsq r1.w, r1.w
r1.w=(asuint(rsqrt(asfloat(r1.wwww)))).w;
// mul r1.xyz, r1.wwww, r1.xyzx
r1.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r1.xyzx)))).xyz;
// eq r4.xy, cb2[37].wwww, l(0x3f800000, 0x40000000, 0x00000000, 0x00000000)
r4.xy=(uint4((float4(_BackFaceColorMode,_BackFaceColorMode,_BackFaceColorMode,_BackFaceColorMode))==(asfloat(uint4(0x3f800000u,0x40000000u,0x00000000u,0x00000000u))))*0xffffffffu).xy;
// movc r4.xz, r4.xxxx, v3.xxyx, v2.xxyx
r4.xz=(uint4((r4.xxxx).x!=0u?(asuint(v3.xxyx)).x:(asuint(v2.xxyx)).x,(r4.xxxx).y!=0u?(asuint(v3.xxyx)).y:(asuint(v2.xxyx)).y,(r4.xxxx).z!=0u?(asuint(v3.xxyx)).z:(asuint(v2.xxyx)).z,(r4.xxxx).w!=0u?(asuint(v3.xxyx)).w:(asuint(v2.xxyx)).w)).xz;
// movc r0.xzw, v9.xxxx, r0.xxzw, -r0.xxzw
r0.xzw=(uint4((asuint(v9.xxxx)).x!=0u?(r0.xxzw).x:((r0.xxzw^0x80000000u)).x,(asuint(v9.xxxx)).y!=0u?(r0.xxzw).y:((r0.xxzw^0x80000000u)).y,(asuint(v9.xxxx)).z!=0u?(r0.xxzw).z:((r0.xxzw^0x80000000u)).z,(asuint(v9.xxxx)).w!=0u?(r0.xxzw).w:((r0.xxzw^0x80000000u)).w)).xzw;
// movc r4.xz, v9.xxxx, v2.xxyx, r4.xxzx
r4.xz=(uint4((asuint(v9.xxxx)).x!=0u?(asuint(v2.xxyx)).x:(r4.xxzx).x,(asuint(v9.xxxx)).y!=0u?(asuint(v2.xxyx)).y:(r4.xxzx).y,(asuint(v9.xxxx)).z!=0u?(asuint(v2.xxyx)).z:(r4.xxzx).z,(asuint(v9.xxxx)).w!=0u?(asuint(v2.xxyx)).w:(r4.xxzx).w)).xz;
// sample_b_indexable(texture2d)(float,float,float,float) r5.xyzw, r4.xzxx, t0.xyzw, s0, r0.y
r5.xyzw=(asuint((_MainTex.SampleBias(sampler_MainTex,(asfloat(r4.xzxx)).xy,(asfloat(r0.yyyy)).x)).xyzw)).xyzw;
// eq r6.xy, cb2[2].xxxx, l(0x3f800000, 0x40000000, 0x00000000, 0x00000000)
r6.xy=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x3f800000u,0x40000000u,0x00000000u,0x00000000u))))*0xffffffffu).xy;
// add r1.w, r5.w, -cb2[2].y
r1.w=(asuint((asfloat(r5.wwww))+(-(float4(_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff))))).w;
// lt r1.w, r1.w, l(0x00000000)
r1.w=(uint4((asfloat(r1.wwww))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// and r1.w, r6.x, r1.w
r1.w=((r6.xxxx)&(r1.wwww)).w;
// discard_nz r1.w
if((r1.wwww).x!=0u) discard;
// sample_b_indexable(texture2d)(float,float,float,float) r7.xyzw, r4.xzxx, t1.xyzw, s1, r0.y
r7.xyzw=(asuint((_LightMapTex.SampleBias(sampler_LightMapTex,(asfloat(r4.xzxx)).xy,(asfloat(r0.yyyy)).x)).xyzw)).xyzw;
// ge r8.xyzw, r7.wwww, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r8.xyzw=(uint4((asfloat(r7.wwww))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r8.xyzw, r8.xyzw, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000)
r8.xyzw=((r8.xyzw)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).xyzw;
// mad r0.y, cb3[6].x, r8.x, l(0x3f800000)
r0.y=(asuint(mad(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2),asfloat(r8.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// ge r4.xzw, l(0x3f19999a, 0x00000000, 0x3ecccccd, 0x3f4ccccd), r7.wwww
r4.xzw=(uint4((asfloat(uint4(0x3f19999au,0x00000000u,0x3ecccccdu,0x3f4ccccdu)))>=(asfloat(r7.wwww)))*0xffffffffu).xzw;
// and r4.xzw, r4.xxzw, l(0x3f800000, 0x00000000, 0x3f800000, 0x3f800000)
r4.xzw=((r4.xxzw)&(uint4(0x3f800000u,0x00000000u,0x3f800000u,0x3f800000u))).xzw;
// mul r4.xzw, r4.xxzw, r8.yyzw
r4.xzw=(asuint((asfloat(r4.xxzw))*(asfloat(r8.yyzw)))).xzw;
// dp2 r1.w, cb3[8].xxxx, r4.xxxx
r1.w=(asuint(dot((float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)).xy,(asfloat(r4.xxxx)).xy).xxxx)).w;
// add r0.y, r0.y, r1.w
r0.y=(asuint((asfloat(r0.yyyy))+(asfloat(r1.wwww)))).y;
// mul r1.w, r4.z, cb2[23].x
r1.w=(asuint((asfloat(r4.zzzz))*(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))).w;
// mad r0.y, r1.w, l(0x40400000), r0.y
r0.y=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)),asfloat(r0.yyyy)))).y;
// mul r1.w, r4.w, cb2[30].x
r1.w=(asuint((asfloat(r4.wwww))*(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))).w;
// mad r0.y, r1.w, l(0x40800000), r0.y
r0.y=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)),asfloat(r0.yyyy)))).y;
// add r8.xyzw, r0.yyyy, l(0xc0000000, 0xc0400000, 0xc0800000, 0xc0a00000)
r8.xyzw=(asuint((asfloat(r0.yyyy))+(asfloat(uint4(0xc0000000u,0xc0400000u,0xc0800000u,0xc0a00000u))))).xyzw;
// ge r8.xyzw, l(0x3f000000, 0x3f000000, 0x3f000000, 0x3f000000), |r8.xyzw|
r8.xyzw=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))>=(abs(asfloat(r8.xyzw))))*0xffffffffu).xyzw;
// and r9.xyzw, r8.xyyz, l(0x3f800000, 0x3f800000, 0x3d75c290, 0x3f800000)
r9.xyzw=((r8.xyyz)&(uint4(0x3f800000u,0x3f800000u,0x3d75c290u,0x3f800000u))).xyzw;
// add r4.xzw, -cb3[4].xxyz, cb3[5].xxyz
r4.xzw=(asuint((-(float4(_Color.x,_Color.x,_Color.y,_Color.z)))+(float4(_Color2.x,_Color2.x,_Color2.y,_Color2.z)))).xzw;
// mad r4.xzw, r9.xxxx, r4.xxzw, cb3[4].xxyz
r4.xzw=(asuint(mad(asfloat(r9.xxxx),asfloat(r4.xxzw),float4(_Color.x,_Color.x,_Color.y,_Color.z)))).xzw;
// add r6.xzw, -cb2[10].xxyz, l(0x3f800000, 0x00000000, 0x3f800000, 0x3f800000)
r6.xzw=(asuint((-(float4(_EmissionColor_MHY.x,_EmissionColor_MHY.x,_EmissionColor_MHY.y,_EmissionColor_MHY.z)))+(asfloat(uint4(0x3f800000u,0x00000000u,0x3f800000u,0x3f800000u))))).xzw;
// mad r6.xzw, r9.xxxx, r6.xxzw, cb2[10].xxyz
r6.xzw=(asuint(mad(asfloat(r9.xxxx),asfloat(r6.xxzw),float4(_EmissionColor_MHY.x,_EmissionColor_MHY.x,_EmissionColor_MHY.y,_EmissionColor_MHY.z)))).xzw;
// add r10.xyz, -cb2[3].xyzx, cb2[13].xyzx
r10.xyz=(asuint((-(float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x)))+(float4(_FirstShadowMultColor2.x,_FirstShadowMultColor2.y,_FirstShadowMultColor2.z,_FirstShadowMultColor2.x)))).xyz;
// mad r10.xyz, r9.xxxx, r10.xyzx, cb2[3].xyzx
r10.xyz=(asuint(mad(asfloat(r9.xxxx),asfloat(r10.xyzx),float4(_FirstShadowMultColor.x,_FirstShadowMultColor.y,_FirstShadowMultColor.z,_FirstShadowMultColor.x)))).xyz;
// add r11.xyz, -cb2[4].xyzx, cb2[14].xyzx
r11.xyz=(asuint((-(float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x)))+(float4(_CoolShadowMultColor2.x,_CoolShadowMultColor2.y,_CoolShadowMultColor2.z,_CoolShadowMultColor2.x)))).xyz;
// mad r11.xyz, r9.xxxx, r11.xyzx, cb2[4].xyzx
r11.xyz=(asuint(mad(asfloat(r9.xxxx),asfloat(r11.xyzx),float4(_CoolShadowMultColor.x,_CoolShadowMultColor.y,_CoolShadowMultColor.z,_CoolShadowMultColor.x)))).xyz;
// add r12.xy, -cb2[5].xyxx, l(0x41200000, 0x3dcccccd, 0x00000000, 0x00000000)
r12.xy=(asuint((-(float4(_Shininess,_SpecMulti,_Shininess,_Shininess)))+(asfloat(uint4(0x41200000u,0x3dcccccdu,0x00000000u,0x00000000u))))).xy;
// mad r12.xy, r9.xxxx, r12.xyxx, cb2[5].xyxx
r12.xy=(asuint(mad(asfloat(r9.xxxx),asfloat(r12.xyxx),float4(_Shininess,_SpecMulti,_Shininess,_Shininess)))).xy;
// add r13.xyz, cb2[15].xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r13.xyz=(asuint((float4(_SpecularColor2.x,_SpecularColor2.y,_SpecularColor2.z,_SpecularColor2.x))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r13.xyz, r9.xxxx, r13.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r13.xyz=(asuint(mad(asfloat(r9.xxxx),asfloat(r13.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// add r14.xyz, -r4.xzwx, cb3[7].xyzx
r14.xyz=(asuint((-(asfloat(r4.xzwx)))+(float4(_Color3.x,_Color3.y,_Color3.z,_Color3.x)))).xyz;
// mad r4.xzw, r9.yyyy, r14.xxyz, r4.xxzw
r4.xzw=(asuint(mad(asfloat(r9.yyyy),asfloat(r14.xxyz),asfloat(r4.xxzw)))).xzw;
// add r14.xyz, -r6.xzwx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r14.xyz=(asuint((-(asfloat(r6.xzwx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mad r6.xzw, r9.yyyy, r14.xxyz, r6.xxzw
r6.xzw=(asuint(mad(asfloat(r9.yyyy),asfloat(r14.xxyz),asfloat(r6.xxzw)))).xzw;
// add r14.xyz, -r10.xyzx, cb2[18].xyzx
r14.xyz=(asuint((-(asfloat(r10.xyzx)))+(float4(_FirstShadowMultColor3.x,_FirstShadowMultColor3.y,_FirstShadowMultColor3.z,_FirstShadowMultColor3.x)))).xyz;
// mad r10.xyz, r9.yyyy, r14.xyzx, r10.xyzx
r10.xyz=(asuint(mad(asfloat(r9.yyyy),asfloat(r14.xyzx),asfloat(r10.xyzx)))).xyz;
// add r14.xyz, -r11.xyzx, cb2[19].xyzx
r14.xyz=(asuint((-(asfloat(r11.xyzx)))+(float4(_CoolShadowMultColor3.x,_CoolShadowMultColor3.y,_CoolShadowMultColor3.z,_CoolShadowMultColor3.x)))).xyz;
// mad r11.xyz, r9.yyyy, r14.xyzx, r11.xyzx
r11.xyz=(asuint(mad(asfloat(r9.yyyy),asfloat(r14.xyzx),asfloat(r11.xyzx)))).xyz;
// add r12.zw, -r12.xxxy, l(0x00000000, 0x00000000, 0x41200000, 0x3dcccccd)
r12.zw=(asuint((-(asfloat(r12.xxxy)))+(asfloat(uint4(0x00000000u,0x00000000u,0x41200000u,0x3dcccccdu))))).zw;
// mad r12.xy, r9.yyyy, r12.zwzz, r12.xyxx
r12.xy=(asuint(mad(asfloat(r9.yyyy),asfloat(r12.zwzz),asfloat(r12.xyxx)))).xy;
// add r14.xyz, -r13.xyzx, cb2[20].xyzx
r14.xyz=(asuint((-(asfloat(r13.xyzx)))+(float4(_SpecularColor3.x,_SpecularColor3.y,_SpecularColor3.z,_SpecularColor3.x)))).xyz;
// mad r13.xyz, r9.yyyy, r14.xyzx, r13.xyzx
r13.xyz=(asuint(mad(asfloat(r9.yyyy),asfloat(r14.xyzx),asfloat(r13.xyzx)))).xyz;
// movc r14.xyz, r8.xxyx, l(0x3c23d70a,0x3f000000,0xbba3d70a,0x00000000), l(0x3c75c28f,0x3ee147ae,0x80000000,0x00000000)
r14.xyz=(uint4((r8.xxyx).x!=0u?(uint4(0x3c23d70au,0x3f000000u,0xbba3d70au,0x00000000u)).x:(uint4(0x3c75c28fu,0x3ee147aeu,0x80000000u,0x00000000u)).x,(r8.xxyx).y!=0u?(uint4(0x3c23d70au,0x3f000000u,0xbba3d70au,0x00000000u)).y:(uint4(0x3c75c28fu,0x3ee147aeu,0x80000000u,0x00000000u)).y,(r8.xxyx).z!=0u?(uint4(0x3c23d70au,0x3f000000u,0xbba3d70au,0x00000000u)).z:(uint4(0x3c75c28fu,0x3ee147aeu,0x80000000u,0x00000000u)).z,(r8.xxyx).w!=0u?(uint4(0x3c23d70au,0x3f000000u,0xbba3d70au,0x00000000u)).w:(uint4(0x3c75c28fu,0x3ee147aeu,0x80000000u,0x00000000u)).w)).xyz;
// movc r0.y, r8.x, l(0x00000000), r14.z
r0.y=(uint4((r8.xxxx).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r14.zzzz).x,(r8.xxxx).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r14.zzzz).y,(r8.xxxx).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r14.zzzz).z,(r8.xxxx).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r14.zzzz).w)).y;
// add r0.y, r0.y, r14.x
r0.y=(asuint((asfloat(r0.yyyy))+(asfloat(r14.xxxx)))).y;
// movc r1.w, r8.x, l(0x00000000), r9.z
r1.w=(uint4((r8.xxxx).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r9.zzzz).x,(r8.xxxx).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r9.zzzz).y,(r8.xxxx).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r9.zzzz).z,(r8.xxxx).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r9.zzzz).w)).w;
// add r1.w, r1.w, r14.y
r1.w=(asuint((asfloat(r1.wwww))+(asfloat(r14.yyyy)))).w;
// add r8.xyz, -r4.xzwx, cb2[24].xyzx
r8.xyz=(asuint((-(asfloat(r4.xzwx)))+(float4(_Color4.x,_Color4.y,_Color4.z,_Color4.x)))).xyz;
// mad r4.xzw, r9.wwww, r8.xxyz, r4.xxzw
r4.xzw=(asuint(mad(asfloat(r9.wwww),asfloat(r8.xxyz),asfloat(r4.xxzw)))).xzw;
// add r8.xyz, -r6.xzwx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r8.xyz=(asuint((-(asfloat(r6.xzwx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mad r6.xzw, r9.wwww, r8.xxyz, r6.xxzw
r6.xzw=(asuint(mad(asfloat(r9.wwww),asfloat(r8.xxyz),asfloat(r6.xxzw)))).xzw;
// add r8.xyz, -r10.xyzx, cb2[25].xyzx
r8.xyz=(asuint((-(asfloat(r10.xyzx)))+(float4(_FirstShadowMultColor4.x,_FirstShadowMultColor4.y,_FirstShadowMultColor4.z,_FirstShadowMultColor4.x)))).xyz;
// mad r8.xyz, r9.wwww, r8.xyzx, r10.xyzx
r8.xyz=(asuint(mad(asfloat(r9.wwww),asfloat(r8.xyzx),asfloat(r10.xyzx)))).xyz;
// add r9.xyz, -r11.xyzx, cb2[26].xyzx
r9.xyz=(asuint((-(asfloat(r11.xyzx)))+(float4(_CoolShadowMultColor4.x,_CoolShadowMultColor4.y,_CoolShadowMultColor4.z,_CoolShadowMultColor4.x)))).xyz;
// mad r9.xyz, r9.wwww, r9.xyzx, r11.xyzx
r9.xyz=(asuint(mad(asfloat(r9.wwww),asfloat(r9.xyzx),asfloat(r11.xyzx)))).xyz;
// add r10.xy, -r12.xyxx, l(0x41200000, 0x3dcccccd, 0x00000000, 0x00000000)
r10.xy=(asuint((-(asfloat(r12.xyxx)))+(asfloat(uint4(0x41200000u,0x3dcccccdu,0x00000000u,0x00000000u))))).xy;
// mad r10.xy, r9.wwww, r10.xyxx, r12.xyxx
r10.xy=(asuint(mad(asfloat(r9.wwww),asfloat(r10.xyxx),asfloat(r12.xyxx)))).xy;
// add r11.xyz, -r13.xyzx, cb2[27].xyzx
r11.xyz=(asuint((-(asfloat(r13.xyzx)))+(float4(_SpecularColor4.x,_SpecularColor4.y,_SpecularColor4.z,_SpecularColor4.x)))).xyz;
// mad r11.xyz, r9.wwww, r11.xyzx, r13.xyzx
r11.xyz=(asuint(mad(asfloat(r9.wwww),asfloat(r11.xyzx),asfloat(r13.xyzx)))).xyz;
// add r7.w, -r0.y, l(0x3c23d70a)
r7.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).w;
// mad r0.y, r9.w, r7.w, r0.y
r0.y=(asuint(mad(asfloat(r9.wwww),asfloat(r7.wwww),asfloat(r0.yyyy)))).y;
// add r7.w, -r1.w, l(0x3f000000)
r7.w=(asuint((-(asfloat(r1.wwww)))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mad r1.w, r9.w, r7.w, r1.w
r1.w=(asuint(mad(asfloat(r9.wwww),asfloat(r7.wwww),asfloat(r1.wwww)))).w;
// and r7.w, r8.w, l(0x3f800000)
r7.w=((r8.wwww)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).w;
// add r12.xyz, -r4.xzwx, cb2[31].xyzx
r12.xyz=(asuint((-(asfloat(r4.xzwx)))+(float4(_Color5.x,_Color5.y,_Color5.z,_Color5.x)))).xyz;
// mad r4.xzw, r7.wwww, r12.xxyz, r4.xxzw
r4.xzw=(asuint(mad(asfloat(r7.wwww),asfloat(r12.xxyz),asfloat(r4.xxzw)))).xzw;
// add r12.xyz, -r6.xzwx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r12.xyz=(asuint((-(asfloat(r6.xzwx)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// mad r6.xzw, r7.wwww, r12.xxyz, r6.xxzw
r6.xzw=(asuint(mad(asfloat(r7.wwww),asfloat(r12.xxyz),asfloat(r6.xxzw)))).xzw;
// add r12.xyz, -r8.xyzx, cb2[32].xyzx
r12.xyz=(asuint((-(asfloat(r8.xyzx)))+(float4(_FirstShadowMultColor5.x,_FirstShadowMultColor5.y,_FirstShadowMultColor5.z,_FirstShadowMultColor5.x)))).xyz;
// mad r8.xyz, r7.wwww, r12.xyzx, r8.xyzx
r8.xyz=(asuint(mad(asfloat(r7.wwww),asfloat(r12.xyzx),asfloat(r8.xyzx)))).xyz;
// add r12.xyz, -r9.xyzx, cb2[33].xyzx
r12.xyz=(asuint((-(asfloat(r9.xyzx)))+(float4(_CoolShadowMultColor5.x,_CoolShadowMultColor5.y,_CoolShadowMultColor5.z,_CoolShadowMultColor5.x)))).xyz;
// mad r9.xyz, r7.wwww, r12.xyzx, r9.xyzx
r9.xyz=(asuint(mad(asfloat(r7.wwww),asfloat(r12.xyzx),asfloat(r9.xyzx)))).xyz;
// add r10.zw, -r10.xxxy, l(0x00000000, 0x00000000, 0x41200000, 0x3dcccccd)
r10.zw=(asuint((-(asfloat(r10.xxxy)))+(asfloat(uint4(0x00000000u,0x00000000u,0x41200000u,0x3dcccccdu))))).zw;
// mad r10.xy, r7.wwww, r10.zwzz, r10.xyxx
r10.xy=(asuint(mad(asfloat(r7.wwww),asfloat(r10.zwzz),asfloat(r10.xyxx)))).xy;
// add r12.xyz, -r11.xyzx, cb2[34].xyzx
r12.xyz=(asuint((-(asfloat(r11.xyzx)))+(float4(_SpecularColor5.x,_SpecularColor5.y,_SpecularColor5.z,_SpecularColor5.x)))).xyz;
// mad r11.xyz, r7.wwww, r12.xyzx, r11.xyzx
r11.xyz=(asuint(mad(asfloat(r7.wwww),asfloat(r12.xyzx),asfloat(r11.xyzx)))).xyz;
// add r8.w, -r0.y, l(0x3c23d70a)
r8.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).w;
// mad r0.y, r7.w, r8.w, r0.y
r0.y=(asuint(mad(asfloat(r7.wwww),asfloat(r8.wwww),asfloat(r0.yyyy)))).y;
// add r8.w, -r1.w, l(0x3f000000)
r8.w=(asuint((-(asfloat(r1.wwww)))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// mad r1.w, r7.w, r8.w, r1.w
r1.w=(asuint(mad(asfloat(r7.wwww),asfloat(r8.wwww),asfloat(r1.wwww)))).w;
// dp3 r3.x, r0.xzwx, r3.xzwx
r3.x=(asuint(dot((asfloat(r0.xzwx)).xyz,(asfloat(r3.xzwx)).xyz).xxxx)).x;
// mad r3.x, r3.x, l(0x3efeb852), l(0x3f000000)
r3.x=(asuint(mad(asfloat(r3.xxxx),asfloat(uint4(0x3efeb852u,0x3efeb852u,0x3efeb852u,0x3efeb852u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// add r3.z, r7.y, l(0xbf000000)
r3.z=(asuint((asfloat(r7.yyyy))+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).z;
// dp2 r3.z, r3.zzzz, |r3.zzzz|
r3.z=(asuint(dot((asfloat(r3.zzzz)).xy,(abs(asfloat(r3.zzzz))).xy).xxxx)).z;
// add r3.z, r3.z, l(0x3f000000)
r3.z=(asuint((asfloat(r3.zzzz))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).z;
// lt r3.w, r3.z, l(0x3d4ccccd)
r3.w=(uint4((asfloat(r3.zzzz))<(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu))))*0xffffffffu).w;
// lt r7.y, l(0x3f733333), r3.z
r7.y=(uint4((asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u)))<(asfloat(r3.zzzz)))*0xffffffffu).y;
// add r3.x, r3.z, r3.x
r3.x=(asuint((asfloat(r3.zzzz))+(asfloat(r3.xxxx)))).x;
// mul r3.x, r3.x, l(0x3f000000)
r3.x=(asuint((asfloat(r3.xxxx))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// movc r3.x, r7.y, l(0x3f800000), r3.x
r3.x=(uint4((r7.yyyy).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r3.xxxx).x,(r7.yyyy).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r3.xxxx).y,(r7.yyyy).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r3.xxxx).z,(r7.yyyy).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r3.xxxx).w)).x;
// movc r3.x, r3.w, l(0x00000000), r3.x
r3.x=(uint4((r3.wwww).x!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).x:(r3.xxxx).x,(r3.wwww).y!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).y:(r3.xxxx).y,(r3.wwww).z!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).z:(r3.xxxx).z,(r3.wwww).w!=0u?(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w:(r3.xxxx).w)).x;
// lt r3.z, r3.x, l(0x3f000000)
r3.z=(uint4((asfloat(r3.xxxx))<(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))*0xffffffffu).z;
// add r3.x, -r3.x, l(0x3f000000)
r3.x=(asuint((-(asfloat(r3.xxxx)))+(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).x;
// div r0.y, r3.x, r0.y
r0.y=(asuint((asfloat(r3.xxxx))/(asfloat(r0.yyyy)))).y;
// ge r3.x, r0.y, l(0x3f800000)
r3.x=(uint4((asfloat(r0.yyyy))>=(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// add r0.y, r0.y, l(0x3c23d70a)
r0.y=(asuint((asfloat(r0.yyyy))+(asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au))))).y;
// log r0.y, r0.y
r0.y=(asuint(log2(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r1.w
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r1.wwww)))).y;
// exp r0.y, r0.y
r0.y=(asuint(exp2(asfloat(r0.yyyy)))).y;
// min r0.y, r0.y, l(0x3f800000)
r0.y=(asuint(min(asfloat(r0.yyyy),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).y;
// movc r0.y, r3.x, l(0x3f800000), r0.y
r0.y=(uint4((r3.xxxx).x!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).x:(r0.yyyy).x,(r3.xxxx).y!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).y:(r0.yyyy).y,(r3.xxxx).z!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).z:(r0.yyyy).z,(r3.xxxx).w!=0u?(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w:(r0.yyyy).w)).y;
// and r0.y, r0.y, r3.z
r0.y=((r0.yyyy)&(r3.zzzz)).y;
// lt r1.w, l(0x3727c5ac), v6.w
r1.w=(uint4((asfloat(uint4(0x3727c5acu,0x3727c5acu,0x3727c5acu,0x3727c5acu)))<(v6.wwww))*0xffffffffu).w;
// mul r4.xzw, r4.xxzw, r5.xxyz
r4.xzw=(asuint((asfloat(r4.xxzw))*(asfloat(r5.xxyz)))).xzw;
// add r5.xyz, r8.xyzx, -r9.xyzx
r5.xyz=(asuint((asfloat(r8.xyzx))+(-(asfloat(r9.xyzx))))).xyz;
// mad r5.xyz, cb0[113].xxxx, r5.xyzx, r9.xyzx
r5.xyz=(asuint(mad(float4(_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone,_ES_CharacterColorTone),asfloat(r5.xyzx),asfloat(r9.xyzx)))).xyz;
// ne r3.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), v6.w
r3.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(v6.wwww))*0xffffffffu).x;
// add r8.xyz, r5.xyzx, l(0xbf800000, 0xbf800000, 0xbf800000, 0x00000000)
r8.xyz=(asuint((asfloat(r5.xyzx))+(asfloat(uint4(0xbf800000u,0xbf800000u,0xbf800000u,0x00000000u))))).xyz;
// mad r8.xyz, r0.yyyy, r8.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r8.xyz=(asuint(mad(asfloat(r0.yyyy),asfloat(r8.xyzx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))))).xyz;
// movc r8.xyz, r3.xxxx, r5.xyzx, r8.xyzx
r8.xyz=(uint4((r3.xxxx).x!=0u?(r5.xyzx).x:(r8.xyzx).x,(r3.xxxx).y!=0u?(r5.xyzx).y:(r8.xyzx).y,(r3.xxxx).z!=0u?(r5.xyzx).z:(r8.xyzx).z,(r3.xxxx).w!=0u?(r5.xyzx).w:(r8.xyzx).w)).xyz;
// or r0.y, r3.z, r1.w
r0.y=((r3.zzzz)|(r1.wwww)).y;
// movc r3.xzw, r0.yyyy, r8.xxyz, cb0[112].xxxx
r3.xzw=(uint4((r0.yyyy).x!=0u?(r8.xxyz).x:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).x,(r0.yyyy).y!=0u?(r8.xxyz).y:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).y,(r0.yyyy).z!=0u?(r8.xxyz).z:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).z,(r0.yyyy).w!=0u?(r8.xxyz).w:(asuint(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness))).w)).xzw;
// mul r5.xyz, r4.xzwx, r5.xyzx
r5.xyz=(asuint((asfloat(r4.xzwx))*(asfloat(r5.xyzx)))).xyz;
// mad r3.xzw, r4.xxzw, r3.xxzw, -r5.xxyz
r3.xzw=(asuint(mad(asfloat(r4.xxzw),asfloat(r3.xxzw),-(asfloat(r5.xxyz))))).xzw;
// mad r3.xzw, r2.wwww, r3.xxzw, r5.xxyz
r3.xzw=(asuint(mad(asfloat(r2.wwww),asfloat(r3.xxzw),asfloat(r5.xxyz)))).xzw;
// dp3 r0.y, r0.xzwx, r1.xyzx
r0.y=(asuint(dot((asfloat(r0.xzwx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).y;
// max r0.y, r0.y, l(0x38d1b717)
r0.y=(asuint(max(asfloat(r0.yyyy),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).y;
// log r0.y, r0.y
r0.y=(asuint(log2(asfloat(r0.yyyy)))).y;
// mul r0.y, r0.y, r10.x
r0.y=(asuint((asfloat(r0.yyyy))*(asfloat(r10.xxxx)))).y;
// exp r0.y, r0.y
r0.y=(asuint(exp2(asfloat(r0.yyyy)))).y;
// add r1.x, -r7.z, l(0x3f800000)
r1.x=(asuint((-(asfloat(r7.zzzz)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).x;
// lt r0.y, r1.x, r0.y
r0.y=(uint4((asfloat(r1.xxxx))<(asfloat(r0.yyyy)))*0xffffffffu).y;
// mul r1.xyz, r10.yyyy, r11.xyzx
r1.xyz=(asuint((asfloat(r10.yyyy))*(asfloat(r11.xyzx)))).xyz;
// mul r1.xyz, r7.xxxx, r1.xyzx
r1.xyz=(asuint((asfloat(r7.xxxx))*(asfloat(r1.xyzx)))).xyz;
// mov r1.w, l(0x3f800000)
r1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// and r1.xyzw, r0.yyyy, r1.xyzw
r1.xyzw=((r0.yyyy)&(r1.xyzw)).xyzw;
// mul r1.xyz, r1.xyzx, cb0[112].xxxx
r1.xyz=(asuint((asfloat(r1.xyzx))*(float4(_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness,_ES_CharacterMainLightBrightness)))).xyz;
// mul r7.xyz, r1.wwww, r1.xyzx
r7.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r1.xyzx)))).xyz;
// lt r0.y, l(0x3c23d70a), r5.w
r0.y=(uint4((asfloat(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)))<(asfloat(r5.wwww)))*0xffffffffu).y;
// and r0.y, r0.y, r6.y
r0.y=((r0.yyyy)&(r6.yyyy)).y;
// and r0.y, r5.w, r0.y
r0.y=((r5.wwww)&(r0.yyyy)).y;
// mad r1.xyz, r1.xyzx, r1.wwww, r3.xzwx
r1.xyz=(asuint(mad(asfloat(r1.xyzx),asfloat(r1.wwww),asfloat(r3.xzwx)))).xyz;
// mad r3.xzw, r4.xxzw, r6.xxzw, -r1.xxyz
r3.xzw=(asuint(mad(asfloat(r4.xxzw),asfloat(r6.xxzw),-(asfloat(r1.xxyz))))).xzw;
// mad r1.xyz, r0.yyyy, r3.xzwx, r1.xyzx
r1.xyz=(asuint(mad(asfloat(r0.yyyy),asfloat(r3.xzwx),asfloat(r1.xyzx)))).xyz;
// dp3_sat r1.w, r2.xyzx, r0.xzwx
r1.w=(asuint(saturate(dot((asfloat(r2.xyzx)).xyz,(asfloat(r0.xzwx)).xyz).xxxx))).w;
// add r1.w, -r1.w, l(0x3f800000)
r1.w=(asuint((-(asfloat(r1.wwww)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// max r1.w, r1.w, l(0x38d1b717)
r1.w=(asuint(max(asfloat(r1.wwww),asfloat(uint4(0x38d1b717u,0x38d1b717u,0x38d1b717u,0x38d1b717u))))).w;
// log r1.w, r1.w
r1.w=(asuint(log2(asfloat(r1.wwww)))).w;
// mul r1.w, r1.w, cb3[3].y
r1.w=(asuint((asfloat(r1.wwww))*(float4(_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower,_HitColorFresnelPower)))).w;
// exp r1.w, r1.w
r1.w=(asuint(exp2(asfloat(r1.wwww)))).w;
// max r2.xyz, cb3[2].xyzx, cb3[9].xyzx
r2.xyz=(asuint(max(float4(_HitColor.x,_HitColor.y,_HitColor.z,_HitColor.x),float4(_ElementRimColor.x,_ElementRimColor.y,_ElementRimColor.z,_ElementRimColor.x)))).xyz;
// mul r2.xyz, r1.wwww, r2.xyzx
r2.xyz=(asuint((asfloat(r1.wwww))*(asfloat(r2.xyzx)))).xyz;
// mad r1.xyz, r2.xyzx, cb3[3].xxxx, r1.xyzx
r1.xyz=(asuint(mad(asfloat(r2.xyzx),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r1.xyzx)))).xyz;
// mad r2.xyz, r2.xyzx, cb3[3].xxxx, r5.xyzx
r2.xyz=(asuint(mad(asfloat(r2.xyzx),float4(_HitColorScaler,_HitColorScaler,_HitColorScaler,_HitColorScaler),asfloat(r5.xyzx)))).xyz;
// add r2.w, -r0.y, l(0x3f800000)
r2.w=(asuint((-(asfloat(r0.yyyy)))+(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// mad r0.y, cb3[3].z, r2.w, r0.y
r0.y=(asuint(mad(float4(_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp,_EmissionStrengthLerp),asfloat(r2.wwww),asfloat(r0.yyyy)))).y;
// max r2.w, r1.z, r1.y
r2.w=(asuint(max(asfloat(r1.zzzz),asfloat(r1.yyyy)))).w;
// max r5.w, r1.x, r2.w
r5.w=(asuint(max(asfloat(r1.xxxx),asfloat(r2.wwww)))).w;
// lt r2.w, l(0x3f800000), r5.w
r2.w=(uint4((asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)))<(asfloat(r5.wwww)))*0xffffffffu).w;
// div r5.xyz, r1.xyzx, r5.wwww
r5.xyz=(asuint((asfloat(r1.xyzx))/(asfloat(r5.wwww)))).xyz;
// mov r1.w, l(0x3f800000)
r1.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// movc r1.xyzw, r2.wwww, r5.xyzw, r1.xyzw
r1.xyzw=(uint4((r2.wwww).x!=0u?(r5.xyzw).x:(r1.xyzw).x,(r2.wwww).y!=0u?(r5.xyzw).y:(r1.xyzw).y,(r2.wwww).z!=0u?(r5.xyzw).z:(r1.xyzw).z,(r2.wwww).w!=0u?(r5.xyzw).w:(r1.xyzw).w)).xyzw;
// mad r2.xyz, r7.xyzx, l(0x3dcccccd, 0x3dcccccd, 0x3dcccccd, 0x00000000), r2.xyzx
r2.xyz=(asuint(mad(asfloat(r7.xyzx),asfloat(uint4(0x3dcccccdu,0x3dcccccdu,0x3dcccccdu,0x00000000u)),asfloat(r2.xyzx)))).xyz;
// add r3.xzw, -r1.xxyz, r2.xxyz
r3.xzw=(asuint((-(asfloat(r1.xxyz)))+(asfloat(r2.xxyz)))).xzw;
// mad r3.xzw, cb3[13].xxxx, r3.xxzw, r1.xxyz
r3.xzw=(asuint(mad(float4(mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight,mhy_CharacterOneMinusMainLocalLightWeight),asfloat(r3.xxzw),asfloat(r1.xxyz)))).xzw;
// movc r2.xyz, r3.yyyy, r3.xzwx, r2.xyzx
r2.xyz=(uint4((r3.yyyy).x!=0u?(r3.xzwx).x:(r2.xyzx).x,(r3.yyyy).y!=0u?(r3.xzwx).y:(r2.xyzx).y,(r3.yyyy).z!=0u?(r3.xzwx).z:(r2.xyzx).z,(r3.yyyy).w!=0u?(r3.xzwx).w:(r2.xyzx).w)).xyz;
// ieq r2.w, v9.x, l(0x00000000)
r2.w=(uint4(asint(asuint(v9.xxxx))==asint(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))*0xffffffffu).w;
// and r2.w, r4.y, r2.w
r2.w=((r4.yyyy)&(r2.wwww)).w;
// movc o1.xyz, r2.wwww, cb2[11].xyzx, r1.xyzx
o1.xyz=(uint4((r2.wwww).x!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).x:(r1.xyzx).x,(r2.wwww).y!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).y:(r1.xyzx).y,(r2.wwww).z!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).z:(r1.xyzx).z,(r2.wwww).w!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).w:(r1.xyzx).w)).xyz;
// movc r1.xyz, r2.wwww, cb2[11].xyzx, r2.xyzx
r1.xyz=(uint4((r2.wwww).x!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).x:(r2.xyzx).x,(r2.wwww).y!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).y:(r2.xyzx).y,(r2.wwww).z!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).z:(r2.xyzx).z,(r2.wwww).w!=0u?(asuint(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x))).w:(r2.xyzx).w)).xyz;
// mul_sat r1.w, r1.w, l(0x3d4ccccd)
r1.w=(asuint(saturate((asfloat(r1.wwww))*(asfloat(uint4(0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu,0x3d4ccccdu)))))).w;
// sqrt o1.w, r1.w
o1.w=(asuint(sqrt(asfloat(r1.wwww)))).w;
// ftou r1.w, cb2[0].w
r1.w=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).w;
// mad o0.xyz, r0.xzwx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(asfloat(r0.xzwx),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// and r0.x, r1.w, l(0x0000000f)
r0.x=((r1.wwww)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// utof r0.x, r0.x
r0.x=(asuint(float4(r0.xxxx))).x;
// mul o5.x, r0.x, l(0x3b808081)
o5.x=(asuint((asfloat(r0.xxxx))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[147].w
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).x;
// mul r0.z, cb3[0].x, l(0x3b808081)
r0.z=(asuint((float4(_ElementViewEleID,_ElementViewEleID,_ElementViewEleID,_ElementViewEleID))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).z;
// movc o2.z, r0.x, r0.z, r1.z
o2.z=(uint4((r0.xxxx).x!=0u?(r0.zzzz).x:(r1.zzzz).x,(r0.xxxx).y!=0u?(r0.zzzz).y:(r1.zzzz).y,(r0.xxxx).z!=0u?(r0.zzzz).z:(r1.zzzz).z,(r0.xxxx).w!=0u?(r0.zzzz).w:(r1.zzzz).w)).z;
// mov o0.w, l(0x00000000)
o0.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov o2.xy, r1.xyxx
o2.xy=(r1.xyxx).xy;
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
float4 frag(Output input,bool sourceFrontFace:SV_IsFrontFace):SV_Target {
    SourceGBuffer g=SourceBody(input,sourceFrontFace);
    float depth=input.o0.z;
    float linear01=rcp(_ZBufferParams.x*depth+_ZBufferParams.y);
    float4 sourceScreen=float4(input.o5.xy/input.o5.w,input.o0.xy);
    float3 sourceRay=(input.o6.xyz-_WorldSpaceCameraPos)/linear01;
    return SourceDeferred(g,sourceScreen,sourceRay,depth);
}
float4 depthFrag(Output input,bool sourceFrontFace:SV_IsFrontFace):SV_Target { SourceBody(input,sourceFrontFace); return 0; }
SourceGBuffer bodyProbe(Output input,bool sourceFrontFace:SV_IsFrontFace) { return SourceBody(input,sourceFrontFace); }

// Original OUTLINE pass starts here. Existing BODY declarations/functions above are unchanged.
float _DeferredLightThreshold;
float _OutLineIntensity;
float _OutLineIntensity2;
float _OutLineIntensity3;
float _OutLineIntensity4;
float _OutLineIntensity5;
float4 _OutlineColor2;
float4 _OutlineColor3;
float4 _OutlineColor4;
float4 _OutlineColor5;
float _OutlineCorrectionWidth;
float _Scale;
struct OutlineInput {float4 v0:POSITION0;float4 v1:NORMAL0;float4 v2:TANGENT0;float4 v3:COLOR0;float4 v4:TEXCOORD0;float4 v5:TEXCOORD1;float4 v6:TEXCOORD2;float4 v7:TEXCOORD3;};
struct OutlineOutput {float4 o0:SV_POSITION0;float4 o1:COLOR0;float4 o2:TEXCOORD0;float4 o3:TEXCOORD1;float4 o4:TEXCOORD2;float4 o5:TEXCOORD3;float4 o6:TEXCOORD4;float4 o7:TEXCOORD5;};
OutlineOutput outlineVert(OutlineInput input) {
float4 v0=input.v0;
float4 v1=input.v1;
float4 v2=input.v2;
float4 v3=input.v3;
float4 v4=input.v4;
float4 v5=input.v5;
float4 v6=input.v6;
float4 v7=input.v7;
uint4 r0=0,r1=0,r2=0,r3=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0,o6=0,o7=0;
// mul r0.xyz, v0.yyyy, cb3[1].xyzx
r0.xyz=(asuint((v0.yyyy)*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r0.xyz, cb3[0].xyzx, v0.xxxx, r0.xyzx
r0.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),v0.xxxx,asfloat(r0.xyzx)))).xyz;
// mad r0.xyz, cb3[2].xyzx, v0.zzzz, r0.xyzx
r0.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),v0.zzzz,asfloat(r0.xyzx)))).xyz;
// add o6.xyz, r0.xyzx, cb3[3].xyzx
o6.xyz=(asuint((asfloat(r0.xyzx))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[0][3])))).xyz;
// add r0.xyw, -cb1[5].xyxz, cb3[3].xyxz
r0.xyw=(asuint((-(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.z)))+(float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[0][3],unity_ObjectToWorld[2][3])))).xyw;
// mov r1.x, cb3[0].x
r1.x=(asuint(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0],unity_ObjectToWorld[0][0]))).x;
// mov r1.y, cb3[1].x
r1.y=(asuint(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1],unity_ObjectToWorld[0][1]))).y;
// mov r1.z, cb3[2].x
r1.z=(asuint(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2],unity_ObjectToWorld[0][2]))).z;
// mov r1.w, r0.x
r1.w=(r0.xxxx).w;
// mov r2.xyz, v0.xyzx
r2.xyz=(asuint(v0.xyzx)).xyz;
// mov r2.w, l(0x3f800000)
r2.w=(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u)).w;
// dp4 r1.x, r1.xyzw, r2.xyzw
r1.x=(asuint(dot((asfloat(r1.xyzw)).xyzw,(asfloat(r2.xyzw)).xyzw).xxxx)).x;
// mov r3.x, cb3[0].y
r3.x=(asuint(float4(unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[1][0]))).x;
// mov r3.y, cb3[1].y
r3.y=(asuint(float4(unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[1][1]))).y;
// mov r3.z, cb3[2].y
r3.z=(asuint(float4(unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[1][2]))).z;
// mov r3.w, r0.y
r3.w=(r0.yyyy).w;
// dp4 r1.y, r3.xyzw, r2.xyzw
r1.y=(asuint(dot((asfloat(r3.xyzw)).xyzw,(asfloat(r2.xyzw)).xyzw).xxxx)).y;
// mov r0.x, cb3[0].z
r0.x=(asuint(float4(unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[2][0]))).x;
// mov r0.y, cb3[1].z
r0.y=(asuint(float4(unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[2][1]))).y;
// mov r0.z, cb3[2].z
r0.z=(asuint(float4(unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[2][2]))).z;
// dp4 r1.z, r0.xyzw, r2.xyzw
r1.z=(asuint(dot((asfloat(r0.xyzw)).xyzw,(asfloat(r2.xyzw)).xyzw).xxxx)).z;
// mov r0.x, cb3[0].w
r0.x=(asuint(float4(unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0],unity_ObjectToWorld[3][0]))).x;
// mov r0.y, cb3[1].w
r0.y=(asuint(float4(unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1],unity_ObjectToWorld[3][1]))).y;
// mov r0.z, cb3[2].w
r0.z=(asuint(float4(unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2],unity_ObjectToWorld[3][2]))).z;
// mov r0.w, cb3[3].w
r0.w=(asuint(float4(unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3],unity_ObjectToWorld[3][3]))).w;
// dp4 r1.w, r0.xyzw, r2.xyzw
r1.w=(asuint(dot((asfloat(r0.xyzw)).xyzw,(asfloat(r2.xyzw)).xyzw).xxxx)).w;
// mov r0.x, cb4[9].x
r0.x=(asuint(float4(unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[0][0],unity_MatrixV[0][0]))).x;
// mov r0.y, cb4[10].x
r0.y=(asuint(float4(unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1]))).y;
// mov r0.z, cb4[11].x
r0.z=(asuint(float4(unity_MatrixV[0][2],unity_MatrixV[0][2],unity_MatrixV[0][2],unity_MatrixV[0][2]))).z;
// dp3 r0.x, r0.xyzx, r1.xyzx
r0.x=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).x;
// mov r2.x, cb4[9].y
r2.x=(asuint(float4(unity_MatrixV[1][0],unity_MatrixV[1][0],unity_MatrixV[1][0],unity_MatrixV[1][0]))).x;
// mov r2.y, cb4[10].y
r2.y=(asuint(float4(unity_MatrixV[1][1],unity_MatrixV[1][1],unity_MatrixV[1][1],unity_MatrixV[1][1]))).y;
// mov r2.z, cb4[11].y
r2.z=(asuint(float4(unity_MatrixV[1][2],unity_MatrixV[1][2],unity_MatrixV[1][2],unity_MatrixV[1][2]))).z;
// dp3 r0.y, r2.xyzx, r1.xyzx
r0.y=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).y;
// mov r2.x, cb4[9].z
r2.x=(asuint(float4(unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0],unity_MatrixV[2][0]))).x;
// mov r2.y, cb4[10].z
r2.y=(asuint(float4(unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1],unity_MatrixV[2][1]))).y;
// mov r2.z, cb4[11].z
r2.z=(asuint(float4(unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2],unity_MatrixV[2][2]))).z;
// dp3 r0.z, r2.xyzx, r1.xyzx
r0.z=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r1.xyzx)).xyz).xxxx)).z;
// mov r2.x, cb4[9].w
r2.x=(asuint(float4(unity_MatrixV[3][0],unity_MatrixV[3][0],unity_MatrixV[3][0],unity_MatrixV[3][0]))).x;
// mov r2.y, cb4[10].w
r2.y=(asuint(float4(unity_MatrixV[3][1],unity_MatrixV[3][1],unity_MatrixV[3][1],unity_MatrixV[3][1]))).y;
// mov r2.z, cb4[11].w
r2.z=(asuint(float4(unity_MatrixV[3][2],unity_MatrixV[3][2],unity_MatrixV[3][2],unity_MatrixV[3][2]))).z;
// mov r2.w, cb4[12].w
r2.w=(asuint(float4(unity_MatrixV[3][3],unity_MatrixV[3][3],unity_MatrixV[3][3],unity_MatrixV[3][3]))).w;
// dp4 r0.w, r2.xyzw, r1.xyzw
r0.w=(asuint(dot((asfloat(r2.xyzw)).xyzw,(asfloat(r1.xyzw)).xyzw).xxxx)).w;
// mul r2.xyz, v2.yyyy, cb3[1].xyzx
r2.xyz=(asuint((v2.yyyy)*(float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[0][1])))).xyz;
// mad r2.xyz, cb3[0].xyzx, v2.xxxx, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[0][0]),v2.xxxx,asfloat(r2.xyzx)))).xyz;
// mad r2.xyz, cb3[2].xyzx, v2.zzzz, r2.xyzx
r2.xyz=(asuint(mad(float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[0][2]),v2.zzzz,asfloat(r2.xyzx)))).xyz;
// mul r2.yw, r2.yyyy, cb4[10].xxxy
r2.yw=(asuint((asfloat(r2.yyyy))*(float4(unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[0][1],unity_MatrixV[1][1])))).yw;
// mad r2.xy, cb4[9].xyxx, r2.xxxx, r2.ywyy
r2.xy=(asuint(mad(float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[0][0],unity_MatrixV[0][0]),asfloat(r2.xxxx),asfloat(r2.ywyy)))).xy;
// mad r2.xy, cb4[11].xyxx, r2.zzzz, r2.xyxx
r2.xy=(asuint(mad(float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[0][2],unity_MatrixV[0][2]),asfloat(r2.zzzz),asfloat(r2.xyxx)))).xy;
// mov r2.z, l(0x3c23d70a)
r2.z=(uint4(0x3c23d70au,0x3c23d70au,0x3c23d70au,0x3c23d70au)).z;
// dp3 r2.z, r2.xyzx, r2.xyzx
r2.z=(asuint(dot((asfloat(r2.xyzx)).xyz,(asfloat(r2.xyzx)).xyz).xxxx)).z;
// rsq r2.z, r2.z
r2.z=(asuint(rsqrt(asfloat(r2.zzzz)))).z;
// mul r2.xy, r2.zzzz, r2.xyxx
r2.xy=(asuint((asfloat(r2.zzzz))*(asfloat(r2.xyxx)))).xy;
// div r2.z, l(0x401a7efa), cb2[7].y
r2.z=(asuint((asfloat(uint4(0x401a7efau,0x401a7efau,0x401a7efau,0x401a7efau)))/(float4(unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1],unity_CameraProjection[1][1])))).z;
// mul r2.w, -r0.z, r2.z
r2.w=(asuint((-(asfloat(r0.zzzz)))*(asfloat(r2.zzzz)))).w;
// lt r2.w, r2.w, l(0x40000000)
r2.w=(uint4((asfloat(r2.wwww))<(asfloat(uint4(0x40000000u,0x40000000u,0x40000000u,0x40000000u))))*0xffffffffu).w;
// movc r3.xyzw, r2.wwww, l(0x40000000,0x3dd70a3d,0x3e7ae148,0xbc23d70a), l(0x40c00000,0x3e7ae148,0x3f19999a,0xc0000000)
r3.xyzw=(uint4((r2.wwww).x!=0u?(uint4(0x40000000u,0x3dd70a3du,0x3e7ae148u,0xbc23d70au)).x:(uint4(0x40c00000u,0x3e7ae148u,0x3f19999au,0xc0000000u)).x,(r2.wwww).y!=0u?(uint4(0x40000000u,0x3dd70a3du,0x3e7ae148u,0xbc23d70au)).y:(uint4(0x40c00000u,0x3e7ae148u,0x3f19999au,0xc0000000u)).y,(r2.wwww).z!=0u?(uint4(0x40000000u,0x3dd70a3du,0x3e7ae148u,0xbc23d70au)).z:(uint4(0x40c00000u,0x3e7ae148u,0x3f19999au,0xc0000000u)).z,(r2.wwww).w!=0u?(uint4(0x40000000u,0x3dd70a3du,0x3e7ae148u,0xbc23d70au)).w:(uint4(0x40c00000u,0x3e7ae148u,0x3f19999au,0xc0000000u)).w)).xyzw;
// mad r2.z, -r0.z, r2.z, r3.w
r2.z=(asuint(mad(-(asfloat(r0.zzzz)),asfloat(r2.zzzz),asfloat(r3.wwww)))).z;
// add r3.x, r3.w, r3.x
r3.x=(asuint((asfloat(r3.wwww))+(asfloat(r3.xxxx)))).x;
// max r3.x, r3.x, l(0x3a83126f)
r3.x=(asuint(max(asfloat(r3.xxxx),asfloat(uint4(0x3a83126fu,0x3a83126fu,0x3a83126fu,0x3a83126fu))))).x;
// div_sat r2.z, r2.z, r3.x
r2.z=(asuint(saturate((asfloat(r2.zzzz))/(asfloat(r3.xxxx))))).z;
// movc r2.w, r2.w, l(0xbdd70a3d), l(0xbe7ae148)
r2.w=(uint4((r2.wwww).x!=0u?(uint4(0xbdd70a3du,0xbdd70a3du,0xbdd70a3du,0xbdd70a3du)).x:(uint4(0xbe7ae148u,0xbe7ae148u,0xbe7ae148u,0xbe7ae148u)).x,(r2.wwww).y!=0u?(uint4(0xbdd70a3du,0xbdd70a3du,0xbdd70a3du,0xbdd70a3du)).y:(uint4(0xbe7ae148u,0xbe7ae148u,0xbe7ae148u,0xbe7ae148u)).y,(r2.wwww).z!=0u?(uint4(0xbdd70a3du,0xbdd70a3du,0xbdd70a3du,0xbdd70a3du)).z:(uint4(0xbe7ae148u,0xbe7ae148u,0xbe7ae148u,0xbe7ae148u)).z,(r2.wwww).w!=0u?(uint4(0xbdd70a3du,0xbdd70a3du,0xbdd70a3du,0xbdd70a3du)).w:(uint4(0xbe7ae148u,0xbe7ae148u,0xbe7ae148u,0xbe7ae148u)).w)).w;
// add r2.w, r2.w, r3.z
r2.w=(asuint((asfloat(r2.wwww))+(asfloat(r3.zzzz)))).w;
// mad r2.z, r2.z, r2.w, r3.y
r2.z=(asuint(mad(asfloat(r2.zzzz),asfloat(r2.wwww),asfloat(r3.yyyy)))).z;
// mul r2.z, r2.z, cb0[148].x
r2.z=(asuint((asfloat(r2.zzzz))*(float4(_OutlineCorrectionWidth,_OutlineCorrectionWidth,_OutlineCorrectionWidth,_OutlineCorrectionWidth)))).z;
// mul r2.z, r2.z, cb5[38].x
r2.z=(asuint((asfloat(r2.zzzz))*(float4(_Scale,_Scale,_Scale,_Scale)))).z;
// mul r2.z, r2.z, v3.w
r2.z=(asuint((asfloat(r2.zzzz))*(v3.wwww))).z;
// mul r2.z, r2.z, l(0x3f9f1273)
r2.z=(asuint((asfloat(r2.zzzz))*(asfloat(uint4(0x3f9f1273u,0x3f9f1273u,0x3f9f1273u,0x3f9f1273u))))).z;
// dp3 r2.w, r0.xyzx, r0.xyzx
r2.w=(asuint(dot((asfloat(r0.xyzx)).xyz,(asfloat(r0.xyzx)).xyz).xxxx)).w;
// rsq r2.w, r2.w
r2.w=(asuint(rsqrt(asfloat(r2.wwww)))).w;
// mul r3.xyz, r0.xyzx, r2.wwww
r3.xyz=(asuint((asfloat(r0.xyzx))*(asfloat(r2.wwww)))).xyz;
// mul r3.xyz, r3.xyzx, cb5[38].xxxx
r3.xyz=(asuint((asfloat(r3.xyzx))*(float4(_Scale,_Scale,_Scale,_Scale)))).xyz;
// add r2.w, v3.z, l(0xbf000000)
r2.w=(asuint((v3.zzzz)+(asfloat(uint4(0xbf000000u,0xbf000000u,0xbf000000u,0xbf000000u))))).w;
// mad r0.xyz, r3.xyzx, r2.wwww, r0.xyzx
r0.xyz=(asuint(mad(asfloat(r3.xyzx),asfloat(r2.wwww),asfloat(r0.xyzx)))).xyz;
// mad r0.xy, r2.xyxx, r2.zzzz, r0.xyxx
r0.xy=(asuint(mad(asfloat(r2.xyxx),asfloat(r2.zzzz),asfloat(r0.xyxx)))).xy;
// mul r2.xyzw, r0.yyyy, cb4[6].xyzw
r2.xyzw=(asuint((asfloat(r0.yyyy))*(float4(UNITY_MATRIX_P[0][1],UNITY_MATRIX_P[1][1],UNITY_MATRIX_P[2][1],UNITY_MATRIX_P[3][1])))).xyzw;
// mad r2.xyzw, cb4[5].xyzw, r0.xxxx, r2.xyzw
r2.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][0],UNITY_MATRIX_P[1][0],UNITY_MATRIX_P[2][0],UNITY_MATRIX_P[3][0]),asfloat(r0.xxxx),asfloat(r2.xyzw)))).xyzw;
// mad r2.xyzw, cb4[7].xyzw, r0.zzzz, r2.xyzw
r2.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][2],UNITY_MATRIX_P[1][2],UNITY_MATRIX_P[2][2],UNITY_MATRIX_P[3][2]),asfloat(r0.zzzz),asfloat(r2.xyzw)))).xyzw;
// mad r0.xyzw, cb4[8].xywz, r0.wwww, r2.xywz
r0.xyzw=(asuint(mad(float4(UNITY_MATRIX_P[0][3],UNITY_MATRIX_P[1][3],UNITY_MATRIX_P[3][3],UNITY_MATRIX_P[2][3]),asfloat(r0.wwww),asfloat(r2.xywz)))).xyzw;
// ne r2.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb6[1].x
r2.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha,_UsingDitherAlpha)))*0xffffffffu).x;
// lt r2.y, cb6[1].y, l(0x3f733333)
r2.y=(uint4((float4(_DitherAlpha,_DitherAlpha,_DitherAlpha,_DitherAlpha))<(asfloat(uint4(0x3f733333u,0x3f733333u,0x3f733333u,0x3f733333u))))*0xffffffffu).y;
// and r2.x, r2.y, r2.x
r2.x=((r2.yyyy)&(r2.xxxx)).x;
// if_nz r2.x
if((r2.xxxx).x!=0u) {
// mul r2.x, cb0[99].w, cb1[6].x
r2.x=(asuint((float4(_mhyJittered.w,_mhyJittered.w,_mhyJittered.w,_mhyJittered.w))*(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x)))).x;
// mul r3.x, r0.z, cb0[99].z
r3.x=(asuint((asfloat(r0.zzzz))*(float4(_mhyJittered.z,_mhyJittered.z,_mhyJittered.z,_mhyJittered.z)))).x;
// mul r3.y, r0.z, r2.x
r3.y=(asuint((asfloat(r0.zzzz))*(asfloat(r2.xxxx)))).y;
// mad r0.xy, r3.xyxx, l(0x40000000, 0x40000000, 0x00000000, 0x00000000), r0.xyxx
r0.xy=(asuint(mad(asfloat(r3.xyxx),asfloat(uint4(0x40000000u,0x40000000u,0x00000000u,0x00000000u)),asfloat(r0.xyxx)))).xy;
// mov r2.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r2.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r2.y, cb1[6].x
r2.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r2.xyz, r0.xyzx, r2.xyzx
r2.xyz=(asuint((asfloat(r0.xyzx))*(asfloat(r2.xyzx)))).xyz;
// mul r2.w, r2.y, l(0x3f000000)
r2.w=(asuint((asfloat(r2.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add o5.xy, r2.zzzz, r2.xwxx
o5.xy=(asuint((asfloat(r2.zzzz))+(asfloat(r2.xwxx)))).xy;
// mov o5.zw, r0.wwwz
o5.zw=(r0.wwwz).zw;
// else
} else {
// mul r2.xyzw, r1.yyyy, cb4[22].xyzw
r2.xyzw=(asuint((asfloat(r1.yyyy))*(float4(unity_MatrixVPZero[0][1],unity_MatrixVPZero[1][1],unity_MatrixVPZero[2][1],unity_MatrixVPZero[3][1])))).xyzw;
// mad r2.xyzw, cb4[21].xyzw, r1.xxxx, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][0],unity_MatrixVPZero[1][0],unity_MatrixVPZero[2][0],unity_MatrixVPZero[3][0]),asfloat(r1.xxxx),asfloat(r2.xyzw)))).xyzw;
// mad r2.xyzw, cb4[23].xyzw, r1.zzzz, r2.xyzw
r2.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][2],unity_MatrixVPZero[1][2],unity_MatrixVPZero[2][2],unity_MatrixVPZero[3][2]),asfloat(r1.zzzz),asfloat(r2.xyzw)))).xyzw;
// mad r1.xyzw, cb4[24].xyzw, r1.wwww, r2.xyzw
r1.xyzw=(asuint(mad(float4(unity_MatrixVPZero[0][3],unity_MatrixVPZero[1][3],unity_MatrixVPZero[2][3],unity_MatrixVPZero[3][3]),asfloat(r1.wwww),asfloat(r2.xyzw)))).xyzw;
// mov r2.xz, l(0x3f000000,0x00000000,0x3f000000,0x00000000)
r2.xz=(uint4(0x3f000000u,0x00000000u,0x3f000000u,0x00000000u)).xz;
// mov r2.y, cb1[6].x
r2.y=(asuint(float4(_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x,_ProjectionParams.x))).y;
// mul r2.xyz, r1.xywx, r2.xyzx
r2.xyz=(asuint((asfloat(r1.xywx))*(asfloat(r2.xyzx)))).xyz;
// mul r2.w, r2.y, l(0x3f000000)
r2.w=(asuint((asfloat(r2.yyyy))*(asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u))))).w;
// add o5.xy, r2.zzzz, r2.xwxx
o5.xy=(asuint((asfloat(r2.zzzz))+(asfloat(r2.xwxx)))).xy;
// mov o5.zw, r1.zzzw
o5.zw=(r1.zzzw).zw;
// endif
}
// mad o2.xy, v4.xyxx, cb5[1].xyxx, cb5[1].zwzz
o2.xy=(asuint(mad(v4.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mad o3.xy, v5.xyxx, cb5[1].xyxx, cb5[1].zwzz
o3.xy=(asuint(mad(v5.xyxx,float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.x,_MainTex_ST.x),float4(_MainTex_ST.z,_MainTex_ST.w,_MainTex_ST.z,_MainTex_ST.z)))).xy;
// mov o0.xyzw, r0.xywz
o0.xyzw=(r0.xywz).xyzw;
// mov o1.xyzw, v3.xyzw
o1.xyzw=(asuint(v3.xyzw)).xyzw;
// mov o2.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o2.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o3.zw, l(0x00000000,0x00000000,0x00000000,0x00000000)
o3.zw=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).zw;
// mov o4.xy, v6.xyxx
o4.xy=(asuint(v6.xyxx)).xy;
// mov o4.zw, v7.xxxy
o4.zw=(asuint(v7.xxxy)).zw;
// mov o6.w, l(0x00000000)
o6.w=(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)).w;
// mov o7.xyzw, l(0xffc00000,0xffc00000,0xffc00000,0x3f800000)
o7.xyzw=(uint4(0xffc00000u,0xffc00000u,0xffc00000u,0x3f800000u)).xyzw;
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
uint4 r0=0,r1=0,r2=0,r3=0,r4=0,r5=0,o0=0,o1=0,o2=0,o3=0,o4=0,o5=0;
// add r0.xy, cb3[1].yzyy, l(0xbf800000, 0xbf800000, 0x00000000, 0x00000000)
r0.xy=(asuint((float4(_DitherAlpha,_TextureBiasWhenDithering,_DitherAlpha,_DitherAlpha))+(asfloat(uint4(0xbf800000u,0xbf800000u,0x00000000u,0x00000000u))))).xy;
// mad r0.x, cb3[1].x, r0.x, l(0x3f800000)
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
// dp3 r0.x, v7.xyzx, v7.xyzx
r0.x=(asuint(dot((v7.xyzx).xyz,(v7.xyzx).xyz).xxxx)).x;
// rsq r0.x, r0.x
r0.x=(asuint(rsqrt(asfloat(r0.xxxx)))).x;
// mul r0.xzw, r0.xxxx, v7.xxyz
r0.xzw=(asuint((asfloat(r0.xxxx))*(v7.xxyz))).xzw;
// sample_b_indexable(texture2d)(float,float,float,float) r1.xyzw, v2.xyxx, t0.xyzw, s0, r0.y
r1.xyzw=(asuint((_MainTex.SampleBias(sampler_MainTex,(v2.xyxx).xy,(asfloat(r0.yyyy)).x)).xyzw)).xyzw;
// eq r2.x, cb2[2].x, l(0x3f800000)
r2.x=(uint4((float4(_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse,_MainTexAlphaUse))==(asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))*0xffffffffu).x;
// add r1.w, r1.w, -cb2[2].y
r1.w=(asuint((asfloat(r1.wwww))+(-(float4(_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff,_MainTexAlphaCutoff))))).w;
// lt r1.w, r1.w, l(0x00000000)
r1.w=(uint4((asfloat(r1.wwww))<(asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u))))*0xffffffffu).w;
// and r1.w, r2.x, r1.w
r1.w=((r2.xxxx)&(r1.wwww)).w;
// discard_nz r1.w
if((r1.wwww).x!=0u) discard;
// sample_b_indexable(texture2d)(float,float,float,float) r0.y, v2.xyxx, t1.xwyz, s1, r0.y
r0.y=(asuint((_LightMapTex.SampleBias(sampler_LightMapTex,(v2.xyxx).xy,(asfloat(r0.yyyy)).x)).xwyz)).y;
// ge r2.xyzw, r0.yyyy, l(0x3f4ccccd, 0x3ecccccd, 0x3e4ccccd, 0x3f19999a)
r2.xyzw=(uint4((asfloat(r0.yyyy))>=(asfloat(uint4(0x3f4ccccdu,0x3ecccccdu,0x3e4ccccdu,0x3f19999au))))*0xffffffffu).xyzw;
// and r2.xyzw, r2.xyzw, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000)
r2.xyzw=((r2.xyzw)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).xyzw;
// mad r1.w, cb3[6].x, r2.x, l(0x3f800000)
r1.w=(asuint(mad(float4(_UseMaterial2,_UseMaterial2,_UseMaterial2,_UseMaterial2),asfloat(r2.xxxx),asfloat(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))))).w;
// ge r3.xyz, l(0x3f19999a, 0x3ecccccd, 0x3f4ccccd, 0x00000000), r0.yyyy
r3.xyz=(uint4((asfloat(uint4(0x3f19999au,0x3ecccccdu,0x3f4ccccdu,0x00000000u)))>=(asfloat(r0.yyyy)))*0xffffffffu).xyz;
// and r3.xyz, r3.xyzx, l(0x3f800000, 0x3f800000, 0x3f800000, 0x00000000)
r3.xyz=((r3.xyzx)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x00000000u))).xyz;
// mul r2.xyz, r2.yzwy, r3.xyzx
r2.xyz=(asuint((asfloat(r2.yzwy))*(asfloat(r3.xyzx)))).xyz;
// dp2 r0.y, cb3[8].xxxx, r2.xxxx
r0.y=(asuint(dot((float4(_UseMaterial3,_UseMaterial3,_UseMaterial3,_UseMaterial3)).xy,(asfloat(r2.xxxx)).xy).xxxx)).y;
// add r0.y, r0.y, r1.w
r0.y=(asuint((asfloat(r0.yyyy))+(asfloat(r1.wwww)))).y;
// mul r1.w, r2.y, cb2[23].x
r1.w=(asuint((asfloat(r2.yyyy))*(float4(_UseMaterial4,_UseMaterial4,_UseMaterial4,_UseMaterial4)))).w;
// mad r0.y, r1.w, l(0x40400000), r0.y
r0.y=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x40400000u,0x40400000u,0x40400000u,0x40400000u)),asfloat(r0.yyyy)))).y;
// mul r1.w, r2.z, cb2[30].x
r1.w=(asuint((asfloat(r2.zzzz))*(float4(_UseMaterial5,_UseMaterial5,_UseMaterial5,_UseMaterial5)))).w;
// mad r0.y, r1.w, l(0x40800000), r0.y
r0.y=(asuint(mad(asfloat(r1.wwww),asfloat(uint4(0x40800000u,0x40800000u,0x40800000u,0x40800000u)),asfloat(r0.yyyy)))).y;
// add r2.xyzw, r0.yyyy, l(0xc0000000, 0xc0400000, 0xc0800000, 0xc0a00000)
r2.xyzw=(asuint((asfloat(r0.yyyy))+(asfloat(uint4(0xc0000000u,0xc0400000u,0xc0800000u,0xc0a00000u))))).xyzw;
// ge r2.xyzw, l(0x3f000000, 0x3f000000, 0x3f000000, 0x3f000000), |r2.xyzw|
r2.xyzw=(uint4((asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x3f000000u)))>=(abs(asfloat(r2.xyzw))))*0xffffffffu).xyzw;
// and r2.xyzw, r2.xyzw, l(0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000)
r2.xyzw=((r2.xyzw)&(uint4(0x3f800000u,0x3f800000u,0x3f800000u,0x3f800000u))).xyzw;
// add r3.xyz, -cb3[4].xyzx, cb3[5].xyzx
r3.xyz=(asuint((-(float4(_Color.x,_Color.y,_Color.z,_Color.x)))+(float4(_Color2.x,_Color2.y,_Color2.z,_Color2.x)))).xyz;
// mad r3.xyz, r2.xxxx, r3.xyzx, cb3[4].xyzx
r3.xyz=(asuint(mad(asfloat(r2.xxxx),asfloat(r3.xyzx),float4(_Color.x,_Color.y,_Color.z,_Color.x)))).xyz;
// add r0.y, -cb2[12].y, cb2[16].x
r0.y=(asuint((-(float4(_OutLineIntensity,_OutLineIntensity,_OutLineIntensity,_OutLineIntensity)))+(float4(_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2,_OutLineIntensity2)))).y;
// mad r0.y, r2.x, r0.y, cb2[12].y
r0.y=(asuint(mad(asfloat(r2.xxxx),asfloat(r0.yyyy),float4(_OutLineIntensity,_OutLineIntensity,_OutLineIntensity,_OutLineIntensity)))).y;
// add r4.xyz, -cb2[11].xyzx, cb2[17].xyzx
r4.xyz=(asuint((-(float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x)))+(float4(_OutlineColor2.x,_OutlineColor2.y,_OutlineColor2.z,_OutlineColor2.x)))).xyz;
// mad r4.xyz, r2.xxxx, r4.xyzx, cb2[11].xyzx
r4.xyz=(asuint(mad(asfloat(r2.xxxx),asfloat(r4.xyzx),float4(_OutlineColor.x,_OutlineColor.y,_OutlineColor.z,_OutlineColor.x)))).xyz;
// add r5.xyz, -r3.xyzx, cb3[7].xyzx
r5.xyz=(asuint((-(asfloat(r3.xyzx)))+(float4(_Color3.x,_Color3.y,_Color3.z,_Color3.x)))).xyz;
// mad r3.xyz, r2.yyyy, r5.xyzx, r3.xyzx
r3.xyz=(asuint(mad(asfloat(r2.yyyy),asfloat(r5.xyzx),asfloat(r3.xyzx)))).xyz;
// add r1.w, -r0.y, cb2[21].x
r1.w=(asuint((-(asfloat(r0.yyyy)))+(float4(_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3,_OutLineIntensity3)))).w;
// mad r0.y, r2.y, r1.w, r0.y
r0.y=(asuint(mad(asfloat(r2.yyyy),asfloat(r1.wwww),asfloat(r0.yyyy)))).y;
// add r5.xyz, -r4.xyzx, cb2[22].xyzx
r5.xyz=(asuint((-(asfloat(r4.xyzx)))+(float4(_OutlineColor3.x,_OutlineColor3.y,_OutlineColor3.z,_OutlineColor3.x)))).xyz;
// mad r4.xyz, r2.yyyy, r5.xyzx, r4.xyzx
r4.xyz=(asuint(mad(asfloat(r2.yyyy),asfloat(r5.xyzx),asfloat(r4.xyzx)))).xyz;
// add r5.xyz, -r3.xyzx, cb2[24].xyzx
r5.xyz=(asuint((-(asfloat(r3.xyzx)))+(float4(_Color4.x,_Color4.y,_Color4.z,_Color4.x)))).xyz;
// mad r3.xyz, r2.zzzz, r5.xyzx, r3.xyzx
r3.xyz=(asuint(mad(asfloat(r2.zzzz),asfloat(r5.xyzx),asfloat(r3.xyzx)))).xyz;
// add r1.w, -r0.y, cb2[28].x
r1.w=(asuint((-(asfloat(r0.yyyy)))+(float4(_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4,_OutLineIntensity4)))).w;
// mad r0.y, r2.z, r1.w, r0.y
r0.y=(asuint(mad(asfloat(r2.zzzz),asfloat(r1.wwww),asfloat(r0.yyyy)))).y;
// add r5.xyz, -r4.xyzx, cb2[29].xyzx
r5.xyz=(asuint((-(asfloat(r4.xyzx)))+(float4(_OutlineColor4.x,_OutlineColor4.y,_OutlineColor4.z,_OutlineColor4.x)))).xyz;
// mad r2.xyz, r2.zzzz, r5.xyzx, r4.xyzx
r2.xyz=(asuint(mad(asfloat(r2.zzzz),asfloat(r5.xyzx),asfloat(r4.xyzx)))).xyz;
// add r4.xyz, -r3.xyzx, cb2[31].xyzx
r4.xyz=(asuint((-(asfloat(r3.xyzx)))+(float4(_Color5.x,_Color5.y,_Color5.z,_Color5.x)))).xyz;
// mad r3.xyz, r2.wwww, r4.xyzx, r3.xyzx
r3.xyz=(asuint(mad(asfloat(r2.wwww),asfloat(r4.xyzx),asfloat(r3.xyzx)))).xyz;
// add r1.w, -r0.y, cb2[35].x
r1.w=(asuint((-(asfloat(r0.yyyy)))+(float4(_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5,_OutLineIntensity5)))).w;
// mad r0.y, r2.w, r1.w, r0.y
r0.y=(asuint(mad(asfloat(r2.wwww),asfloat(r1.wwww),asfloat(r0.yyyy)))).y;
// add r4.xyz, -r2.xyzx, cb2[36].xyzx
r4.xyz=(asuint((-(asfloat(r2.xyzx)))+(float4(_OutlineColor5.x,_OutlineColor5.y,_OutlineColor5.z,_OutlineColor5.x)))).xyz;
// mad r2.xyz, r2.wwww, r4.xyzx, r2.xyzx
r2.xyz=(asuint(mad(asfloat(r2.wwww),asfloat(r4.xyzx),asfloat(r2.xyzx)))).xyz;
// mad r1.xyz, r1.xyzx, l(0x3e4ccccd, 0x3e4ccccd, 0x3e4ccccd, 0x00000000), -r2.xyzx
r1.xyz=(asuint(mad(asfloat(r1.xyzx),asfloat(uint4(0x3e4ccccdu,0x3e4ccccdu,0x3e4ccccdu,0x00000000u)),-(asfloat(r2.xyzx))))).xyz;
// mad r1.xyz, r0.yyyy, r1.xyzx, r2.xyzx
r1.xyz=(asuint(mad(asfloat(r0.yyyy),asfloat(r1.xyzx),asfloat(r2.xyzx)))).xyz;
// mul r1.xyz, r3.xyzx, r1.xyzx
r1.xyz=(asuint((asfloat(r3.xyzx))*(asfloat(r1.xyzx)))).xyz;
// ftou r0.y, cb2[0].w
r0.y=(uint4(float4(_FlareType,_FlareType,_FlareType,_FlareType))).y;
// mad o0.xyz, r0.xzwx, l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000), l(0x3f000000, 0x3f000000, 0x3f000000, 0x00000000)
o0.xyz=(asuint(mad(asfloat(r0.xzwx),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u)),asfloat(uint4(0x3f000000u,0x3f000000u,0x3f000000u,0x00000000u))))).xyz;
// and r0.x, r0.y, l(0x0000000f)
r0.x=((r0.yyyy)&(uint4(0x0000000fu,0x0000000fu,0x0000000fu,0x0000000fu))).x;
// utof r0.x, r0.x
r0.x=(asuint(float4(r0.xxxx))).x;
// mul o5.x, r0.x, l(0x3b808081)
o5.x=(asuint((asfloat(r0.xxxx))*(asfloat(uint4(0x3b808081u,0x3b808081u,0x3b808081u,0x3b808081u))))).x;
// ne r0.x, l(0x00000000, 0x00000000, 0x00000000, 0x00000000), cb0[147].w
r0.x=(uint4((asfloat(uint4(0x00000000u,0x00000000u,0x00000000u,0x00000000u)))!=(float4(_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn,_ElementViewEleDrawOn)))*0xffffffffu).x;
// mul r0.y, cb3[0].x, l(0x3b808081)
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
// mov o2.w, cb0[114].z
o2.w=(asuint(float4(_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold,_DeferredLightThreshold))).w;
// mov o3.x, l(0x3ca0a0a1)
o3.x=(uint4(0x3ca0a0a1u,0x3ca0a0a1u,0x3ca0a0a1u,0x3ca0a0a1u)).x;
// mov o4.x, cb0[114].z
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
    float4 sourceScreen=float4(input.o5.xy/input.o5.w,input.o0.xy);
    float3 sourceRay=float3(0,0,1);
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
#pragma shader_feature_local TOON_LIGHTMAP_ON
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
#pragma shader_feature_local TOON_LIGHTMAP_ON
ENDCG
}
}
}
