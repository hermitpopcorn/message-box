shader_type canvas_item;

uniform float shift_amount : hint_range(0, 1.0) = 0.0;
uniform float saturation_amount : hint_range(0, 1.0) = 1.0;
uniform float brightness_amount : hint_range(0, 2.0) = 1.0;

vec3 rgb2hsb(vec3 c) {
	vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
	vec4 p = mix(vec4(c.bg, K.wz),
				 vec4(c.gb, K.xy),
				 step(c.b, c.g));
	vec4 q = mix(vec4(p.xyw, c.r),
				 vec4(c.r, p.yzx),
				 step(p.x, c.r));
	float d = q.x - min(q.w, q.y);
	float e = 1.0e-10;
	return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)),
				d / (q.x + e),
				q.x);
}

vec3 hsb2rgb(vec3 c) {
	vec3 rgb = clamp(abs(mod(c.x*6.0+vec3(0.0,4.0,2.0),
					6.0)-3.0)-1.0,
					0.0,
					1.0 );
	rgb = rgb*rgb*(3.0-2.0*rgb);
	return c.z * mix(vec3(1.0), rgb, c.y);
}

void fragment() {
	// Multiply the texture color by incoming COLOR built-in
	// to apply the modulate alpha and tint
	vec4 texture_color = texture(TEXTURE, UV);
	vec4 original_color = texture_color * COLOR;

	vec3 col = original_color.rgb;

	// Get the initial HSB values
	vec3 hsb = rgb2hsb(col);

	// Sharp, smooth mask for greyscale
	float color_mask = smoothstep(0.01, 0.05, hsb.y);

	// Apply modifications to a temporary HSB vector
	vec3 modified_hsb = hsb;
	modified_hsb.x = mod(modified_hsb.x + shift_amount, 1.0);

	float luminance = dot(col, vec3(0.299, 0.587, 0.114));
	modified_hsb.z = mix(luminance, modified_hsb.z, saturation_amount);
	modified_hsb.y *= saturation_amount;
	modified_hsb.z *= brightness_amount;

	// Convert back to RGB
	vec3 modified_rgb = hsb2rgb(modified_hsb);

	// Blend using optimized mask
	vec3 final_rgb = mix(col, modified_rgb, color_mask);

	// Output final color using the combined alpha channel
	COLOR = vec4(final_rgb, original_color.a);
}
