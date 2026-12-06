#ifndef PSIV_SOURCE_HOST_LIGHTING
#define PSIV_SOURCE_HOST_LIGHTING

#include "AutoLight.cginc"

// Scheduling boundary: Unity supplies the real current light's attenuation
// texture and shadow depth. Original material color/BRDF arithmetic stays in
// the source shader. These inputs replace the unavailable native clustered
// light list and its shadow atlas; no shadow decal or hand-painted color.
float _HostDynamicLighting;
float4 _ES_LightDirection;
float _HostMainShadows;

// Unity Built-in supplies the visibility missing from the private source atlas.
// The caller attenuates only its original main-light term/palette weight.
// screenPosition must be computed from clip position in the vertex stage.
float SourceHostBaseVisibility(float3 worldPosition,float4 screenPosition)
{
#if defined(UNITY_PASS_FORWARDBASE) && defined(SHADOWS_SCREEN)
    if(_HostMainShadows<.5) return 1;
    return UnityComputeForwardShadows(float2(0,0),worldPosition,screenPosition);
#else
    return 1;
#endif
}

float SourceHostAttenuation(float3 worldPosition)
{
    float shadow=1;
#if defined(SHADOWS_CUBE)
    shadow=UnitySampleShadowmap(worldPosition-_LightPositionRange.xyz);
#elif defined(SHADOWS_DEPTH) && defined(SPOT)
    shadow=UnitySampleShadowmap(mul(unity_WorldToShadow[0],float4(worldPosition,1)));
#endif
#if defined(POINT)
    float3 lightCoordinate=mul(unity_WorldToLight,float4(worldPosition,1)).xyz;
    return tex2D(_LightTexture0,dot(lightCoordinate,lightCoordinate).rr).r*shadow;
#elif defined(SPOT)
    float4 lightCoordinate=mul(unity_WorldToLight,float4(worldPosition,1));
    return (lightCoordinate.z>0)*UnitySpotCookie(lightCoordinate)*UnitySpotAttenuate(lightCoordinate.xyz)*shadow;
#elif defined(POINT_COOKIE)
    float3 lightCoordinate=mul(unity_WorldToLight,float4(worldPosition,1)).xyz;
    return tex2D(_LightTextureB0,dot(lightCoordinate,lightCoordinate).rr).r*texCUBE(_LightTexture0,lightCoordinate).w*shadow;
#else
    return shadow;
#endif
}

float4 SourceHostShadowPosition(float4 vertex,float3 normal)
{
#if defined(SHADOWS_CUBE) && !defined(SHADOWS_CUBE_IN_DEPTH_TEX)
    return UnityObjectToClipPos(vertex);
#else
    return UnityApplyLinearShadowBias(UnityClipSpaceShadowCasterPos(vertex,normal));
#endif
}

float4 SourceHostShadowDepth(float3 worldPosition)
{
#if defined(SHADOWS_CUBE) && !defined(SHADOWS_CUBE_IN_DEPTH_TEX)
    return UnityEncodeCubeShadowDepth((length(worldPosition-_LightPositionRange.xyz)+unity_LightShadowBias.x)*_LightPositionRange.w);
#else
    return 0;
#endif
}

// Shader53 PS0321 point-light material response, original instructions 132-143
// and 266-309 in deferred-0321-ps.txt. Light color, distance/cookie attenuation
// and shadow visibility are host light inputs, not invented color constants.
// Native diffuseIntensity is supplied as 1 by the Unity bridge. The source's
// clustered multi-light luminance clamp still runs per draw; summing ForwardAdd
// draws is not claimed to reproduce that native aggregate clamp exactly.
void SourceCharacterPointResponse(float3 normal,float3 specular,float shininess,
    float diffuseAlpha,uint materialId,float3 worldPosition,float3 lightColor,float attenuation,
    out float3 diffuseLight,out float3 specularLight)
{
    diffuseLight=lightColor*attenuation;
    specularLight=0;
    if(materialId!=20u) return;
    float3 halfDirection=normalize(normalize(_WorldSpaceCameraPos-worldPosition)+normalize(UnityWorldSpaceLightDir(worldPosition)));
    float ndoth=dot(normal,halfDirection);
    float n=saturate(ndoth);
    float ldoth=saturate(dot(normalize(UnityWorldSpaceLightDir(worldPosition)),halfDirection));
    float a=1-shininess;a*=a;
    float a4=a*a;
    float distributionDenominator=mad(n,a4,-n);
    distributionDenominator=mad(distributionDenominator,n,1);
    distributionDenominator*=distributionDenominator;
    float distribution=distributionDenominator!=a4?
        min((a4/distributionDenominator)*asfloat(0x3ea2f983u),asfloat(0x41400000u)):asfloat(0x3ea2f983u);
    float f=1-ldoth;float f4=f*f;f4*=f4;f*=f4;
    float3 fresnel=mad((1-specular)*f,(1-a4)*2,specular);
    float threshold=mad(shininess,diffuseAlpha,asfloat(0x3f804189u));
    threshold=mad(-diffuseAlpha,asfloat(0x3f8ccccdu),threshold);
    float3 value=distribution*fresnel*diffuseLight;
    value+=(max(ndoth,asfloat(0x3a83126fu))>=threshold?1:0)*specular*asfloat(0x40d51eb8u)*diffuseLight;
    float luminance=dot(value,asfloat(uint3(0x3d228981u,0x3eea81d5u,0x3bc7c57bu)));
    float compressed=luminance*10;
    compressed*=rcp(mad(luminance,10,1));compressed*=asfloat(0x3dcccccdu);
    specularLight=luminance>=asfloat(0x3727c5acu)?value*(compressed/luminance):value;
}

#endif
