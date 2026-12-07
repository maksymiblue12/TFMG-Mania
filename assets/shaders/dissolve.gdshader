shader_type canvas_item;

uniform sampler2D screen_texture:hint_screen_texture,repeat_disable,filter_nearest;
uniform sampler2D noise_texture:repeat_enable,filter_nearest;
uniform vec3 color=vec3(0.0,0.9,1.0);
uniform float progress:hint_range(0.0,1.0,0.05)=0.0;

void fragment() {
	ivec2 tex_size=textureSize(TEXTURE,0);
	vec2 pixel_pos=UV*vec2(tex_size);
	vec2 uv=floor(UV*vec2(100.0,100.0))/vec2(100.0,100.0);

	vec4 og=texture(screen_texture,SCREEN_UV);

	float noise=texture(noise_texture,uv).r;
	if (og.a<0.01) {
		discard;
	} else if (noise<progress-0.03) {
		discard;
	} else if (noise<progress) {
		COLOR=vec4(color,1.0);
	} else {
		COLOR=og;
	}
}
