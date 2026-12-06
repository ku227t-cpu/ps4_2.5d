#ifndef PSIV_SOURCE_CAMERA_DITHER
#define PSIV_SOURCE_CAMERA_DITHER

// Original _DITHERMATRIX: YuanShen.exe 142236e20, uploaded at
// 152d00cff..152d00dd3. Property literal slot 1459f9588 resolves to
// _DITHERMATRIX. Original BODY/OUTLINE gate: alpha*17 - matrix - .01.
// The host supplies the main render target's SV_POSITION.xy to every visible
// layer, so a discarded pixel is discarded for skin, hair, clothes and weapon.
// Camera-only discard is deliberately absent from light ShadowCaster passes.
static const float4x4 SourceCameraDitherMatrix=float4x4(
    1,9,3,11,
    13,5,15,7,
    4,12,2,10,
    16,8,14,6);

void SourceCameraDither(float2 pixelPosition,float coverage)
{
    if(coverage>=asfloat(0x3f733333u)) return; // Original >= .95 guard.
    uint2 cell=(uint2)pixelPosition & uint2(3,3);
    clip(coverage*asfloat(0x41880000u)-SourceCameraDitherMatrix[cell.x][cell.y]+asfloat(0xbc23d70au));
}

#endif
