Shader "PSIV25D/SourceArchitecture"
{
    Properties{_MainTex("Source registered material",2D)="white"{} _ViewFront("Battle view front plane",Float)=-100000 _SceneTone("Contrast / saturation / brightness / pivot",Vector)=(1,1,1,.25)}
    SubShader
    {
        Tags{"RenderType"="TransparentCutout" "Queue"="AlphaTest"} Cull Back
        CGPROGRAM
        #pragma surface surf Lambert vertex:vert fullforwardshadows addshadow
        #pragma target 3.0
        sampler2D _MainTex;float4 _PSIVFocus,_SceneTone;float _PSIVCutaway,_PSIVInterior,_PSIVLeaderOcclusion,_ViewFront;
        struct Input{float2 uv_MainTex;float3 worldPos;fixed4 color:COLOR;};
        void vert(inout appdata_full v,out Input o){UNITY_INITIALIZE_OUTPUT(Input,o);o.color=v.color;}
        void surf(Input i,inout SurfaceOutput o)
        {
            clip(i.worldPos.z-_ViewFront);
            fixed4 c=tex2D(_MainTex,i.uv_MainTex);clip(c.a-.4);
            if(_PSIVCutaway>.5&&i.color.a>.5)
            {
                float2 toCamera=_WorldSpaceCameraPos.xz-_PSIVFocus.xz;
                bool foreground=dot(i.worldPos.xz-_PSIVFocus.xz,toCamera)>0;
                float sectionHeight=i.color.a<.9?2.5:2;
                if((_PSIVInterior>.5||(_PSIVLeaderOcclusion>.5&&foreground))&&i.worldPos.y>_PSIVFocus.w+sectionHeight+.003)clip(-1);
                float ahead=dot(i.worldPos.xz-_PSIVFocus.xz,toCamera)/max(length(toCamera),.001);
                if(_PSIVLeaderOcclusion>.5&&i.color.a>.9&&foreground&&ahead<2.2&&abs(i.worldPos.x-_PSIVFocus.x)<1.2&&i.worldPos.y>_PSIVFocus.w+.653)clip(-1);
            }
            float luminance=dot(c.rgb,float3(.2126,.7152,.0722));
            float3 tone=lerp(luminance.xxx,c.rgb,_SceneTone.y);
            // Preserve black door openings instead of adding a gray contrast offset.
            float safeLuma=max(luminance,.00001),pivot=max(_SceneTone.w,.0001);
            float gain=pow(safeLuma/pivot,_SceneTone.x)*pivot/safeLuma*_SceneTone.z;
            o.Albedo=saturate(tone*gain)*i.color.rgb;o.Alpha=1;
        }
        ENDCG
    }
    Fallback "Diffuse"
}
