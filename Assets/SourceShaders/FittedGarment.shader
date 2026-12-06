Shader "HD/FittedGarment"
{
    Properties
    {
        _MainTex ("Original UV color", 2D) = "white" {}
        _RefinedTex ("Refinement candidate", 2D) = "white" {}
        _ControlTex ("R metal / G gloss / B cloth", 2D) = "black" {}
        _RefinedWeight ("Refinement strength", Range(0,1)) = 0
        _Layered ("Layered lighting", Float) = 0
        _WholeSkin ("Complete replacement skin", Float) = 0
        _Color ("Garment base color", Color) = (1,1,1,1)
        _Desaturate ("Neutralize source clothing palette", Float) = 0
        _NativeRikaBody ("Native Rika garment regions", Float) = 0
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" "Queue"="Geometry" }
        Cull Off
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            sampler2D _MainTex, _RefinedTex, _ControlTex;
            float _RefinedWeight, _Layered, _WholeSkin, _Desaturate, _NativeRikaBody;
            float4 _Color;
            struct Input { float4 vertex:POSITION; float3 normal:NORMAL; float2 uv:TEXCOORD0; float4 color:COLOR; };
            struct Output { float4 vertex:SV_POSITION; float2 uv:TEXCOORD0; float3 normal:TEXCOORD1; float3 world:TEXCOORD2; float4 garment:TEXCOORD3; };
            Output vert(Input v) { Output o; o.vertex=UnityObjectToClipPos(v.vertex); o.uv=v.uv; o.normal=UnityObjectToWorldNormal(v.normal); o.world=mul(unity_ObjectToWorld,v.vertex).xyz; o.garment=v.color; return o; }
            float redRegion(float3 c) { return step(max(c.g,c.b)*1.8,c.r)*step(.03,c.r); }
            float whiteRegion(float3 c) { return (1-step(.16,max(c.r,max(c.g,c.b))-min(c.r,min(c.g,c.b))))*step(.12,min(c.r,min(c.g,c.b))); }
            fixed4 frag(Output i):SV_Target
            {
                fixed4 color=tex2D(_MainTex,i.uv);
                color.rgb=lerp(color.rgb,dot(color.rgb,float3(.299,.587,.114)).xxx,_Desaturate)*_Color.rgb;
                float3 n=normalize(i.normal), l=normalize(float3(-.35,.8,.45));
                float light=dot(n,l);
                if(_Layered<.5) return fixed4(color.rgb*(light>-.1?1:.78),1);
                float3 refined=tex2D(_RefinedTex,i.uv).rgb;
                // Only mix matching original regions; generated island drift cannot
                // turn an original white edge or red panel into black empty space.
                float agreement=saturate(redRegion(color.rgb)*redRegion(refined)+whiteRegion(color.rgb)*whiteRegion(refined));
                // Separate local detail from the candidate's repainted folds. The
                // original low-frequency albedo stays authoritative across UV seams.
                float3 broad=tex2Dlod(_RefinedTex,float4(i.uv,0,3)).rgb;
                float3 detail=clamp(1+(refined-broad)/max(broad,.12),.80,1.12);
                color.rgb*=lerp(1,detail,_RefinedWeight*agreement);
                float3 control=tex2D(_ControlTex,i.uv).rgb;
                if(_WholeSkin>.5) control=float3(whiteRegion(color.rgb)*.35,.35,redRegion(color.rgb));
                if(_NativeRikaBody>.5)
                {
                    // Signed garment distance is stored on the immutable
                    // native vertices, so borders follow the native skinning.
                    float arm=smoothstep(.35,.65,i.garment.g);
                    float suit=step(0,i.garment.r)*(1-arm);
                    float guard=step(0,i.garment.b)*arm;
                    float edge=(1-smoothstep(.002,.007,abs(i.garment.r)))*(1-arm);
                    edge=max(edge,(1-smoothstep(.0015,.0045,i.garment.a))*suit);
                    float3 metal=float3(.57,.63,.72);
                    color.rgb=lerp(float3(.74,.60,.46),float3(.075,.085,.11),suit);
                    color.rgb=lerp(color.rgb,float3(.98,.79,.66),arm);
                    color.rgb=lerp(color.rgb,metal,max(guard,edge));
                    control=float3(max(guard,edge),.5,1-max(guard,edge));
                }
                float shade=smoothstep(-.25,.22,light);
                float3 shadow=lerp(float3(.78,.81,.90),float3(.88,.79,.85),control.b);
                color.rgb*=lerp(shadow,1,shade);
                float3 view=normalize(_WorldSpaceCameraPos.xyz-i.world);
                float nh=saturate(dot(n,normalize(l+view)));
                float spec=smoothstep(lerp(.65,.89,control.g),lerp(.72,.96,control.g),nh);
                float strength=lerp(.012,.12,1-control.b)+control.r*.24;
                color.rgb+=spec*strength*lerp(float3(1,.65,.60),float3(.82,.90,1),1-control.b)*lerp(.25,1,shade);
                float rim=pow(1-saturate(dot(n,view)),4)*saturate(light)*.035;
                color.rgb+=rim;
                return fixed4(color.rgb,1);
            }
            ENDCG
        }
    }
}
