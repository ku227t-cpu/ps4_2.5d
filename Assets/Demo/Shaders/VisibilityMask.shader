Shader "Hidden/PSIV25D/VisibilityMask"
{
    Properties{_Color("Actor visibility ID",Color)=(1,0,0,1)}
    SubShader
    {
        Tags{"RenderType"="Opaque"} Cull Off
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            fixed4 _Color;
            struct Input{float4 vertex:POSITION;};
            struct Output{float4 position:SV_POSITION;};
            Output vert(Input i){Output o;o.position=UnityObjectToClipPos(i.vertex);return o;}
            fixed4 frag(Output i):SV_Target{return _Color;}
            ENDCG
        }
    }
}
