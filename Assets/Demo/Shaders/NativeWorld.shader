Shader "PSIV25D/NativeWorld"
{
    Properties { _MainTex("Original pixels",2D)="white"{} _Rect("UV region",Vector)=(1,1,0,0) }
    SubShader
    {
        Tags { "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
        Cull Off
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            sampler2D _MainTex;float4 _Rect;
            struct v2f {float4 position:SV_POSITION;float2 uv:TEXCOORD0;};
            v2f vert(appdata_base v){v2f o;o.position=UnityObjectToClipPos(v.vertex);o.uv=v.texcoord.xy*_Rect.xy+_Rect.zw;return o;}
            fixed4 frag(v2f i):SV_Target{fixed4 c=tex2D(_MainTex,i.uv);clip(c.a-.5);return c;}
            ENDCG
        }
    }
}
