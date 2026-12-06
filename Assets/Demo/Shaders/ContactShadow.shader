Shader "PSIV25D/ContactShadow"
{
    SubShader
    {
        Tags{"Queue"="Transparent" "RenderType"="Transparent"}
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off
        Cull Off
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            struct V{float4 vertex:POSITION;float2 uv:TEXCOORD0;};
            struct F{float4 vertex:SV_POSITION;float2 uv:TEXCOORD0;};
            F vert(V v){F o;o.vertex=UnityObjectToClipPos(v.vertex);o.uv=v.uv;return o;}
            fixed4 frag(F i):SV_Target{return fixed4(.07,.07,.065,pow(saturate(1-length((i.uv-.5)*2)),1.5)*.32);}
            ENDCG
        }
    }
}
