// A soft five-band gradient on the ring, with a faint spill into the padding.
// The palette supplies the blue and pink; the bright middle band stays neutral.

vec4 border(vec2 uv) {
  vec4 native = umbriel_sample(uv);
  float d = max(umbriel_border_distance(uv), 0.0);

  vec3 blue = umbriel_palette_count > 0 ? umbriel_palette_at(0.0).rgb : vec3(0.56, 0.80, 0.94);
  vec3 pink = umbriel_palette_count > 0 ? umbriel_palette_at(1.0).rgb : vec3(0.96, 0.66, 0.75);
  vec3 white = vec3(1.0);

  float t = clamp(uv.y, 0.0, 1.0);
  vec3 tint = blue;
  tint = mix(tint, pink, smoothstep(0.10, 0.30, t));
  tint = mix(tint, white, smoothstep(0.30, 0.50, t));
  tint = mix(tint, pink, smoothstep(0.50, 0.70, t));
  tint = mix(tint, blue, smoothstep(0.70, 0.90, t));

  float glow = exp(-d / 12.0) * 0.55;
  float a = clamp(max(native.a, glow), 0.0, 1.0);
  return native * (1.0 - a) + vec4(tint, 1.0) * a;
}
