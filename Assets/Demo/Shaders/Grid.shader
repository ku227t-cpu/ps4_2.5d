Shader "PSIV25D/OriginalGrid"
{
    Properties{_MainTex("Source registered ground",2D)="white"{} _SceneTone("Contrast / saturation / brightness / pivot",Vector)=(1,1,1,.25)}
    SubShader
    {
        Tags{"RenderType"="Opaque"} Cull Back
        CGPROGRAM
        #pragma surface surf Lambert fullforwardshadows addshadow
        #pragma target 3.0
        sampler2D _MainTex;float4 _SceneTone;
        struct Input{float2 uv_MainTex;};
        void surf(Input i,inout SurfaceOutput o)
        {
            fixed3 c=tex2D(_MainTex,i.uv_MainTex).rgb;
            float luminance=dot(c,float3(.2126,.7152,.0722));
            float3 tone=lerp(luminance.xxx,c,_SceneTone.y);
            // Preserve the source black point when compressing scene contrast.
            float safeLuma=max(luminance,.00001),pivot=max(_SceneTone.w,.0001);
            float gain=pow(safeLuma/pivot,_SceneTone.x)*pivot/safeLuma*_SceneTone.z;
            o.Albedo=saturate(tone*gain);o.Alpha=1;
        }
        ENDCG
    }
    Fallback "Diffuse"
}
