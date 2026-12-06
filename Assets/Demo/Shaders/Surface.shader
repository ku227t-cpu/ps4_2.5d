Shader "PSIV25D/OriginalPixelSurface"
{
    Properties
    {
        _MainTex("Original PSIV texture",2D)="white"{}
        _Rect("Source rectangle",Vector)=(1,1,0,0)
        _Tiles("Tile repeats",Vector)=(1,1,0,0)
        _Tint("Tint",Color)=(1,1,1,1)
        _Alpha("Opacity",Range(0,1))=1
    }
    SubShader
    {
        Tags{"Queue"="AlphaTest" "RenderType"="TransparentCutout"}
        Cull Off
        CGPROGRAM
        #pragma surface surf Lambert fullforwardshadows addshadow
        #pragma target 3.0
        sampler2D _MainTex;float4 _Rect,_Tiles,_Tint;float _Alpha;
        struct Input{float2 uv_MainTex;};
        void surf(Input i,inout SurfaceOutput o)
        {
            float2 uv=(frac(i.uv_MainTex*_Tiles.xy)*.999+.0005)*_Rect.xy+_Rect.zw;
            fixed4 c=tex2D(_MainTex,uv)*_Tint;clip(c.a*_Alpha-.4);o.Albedo=c.rgb;o.Alpha=1;
        }
        ENDCG
    }
}
