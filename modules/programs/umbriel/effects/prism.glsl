// Five equal bands across the window's height, with a faint spill into the
// padding. The palette supplies the blue and pink; the middle band stays white.

vec4 border(vec2 uv) {
  vec4 native = umbriel_sample(uv);
  float d = max(umbriel_border_distance(uv), 0.0);

  // The stripe colors are fixed here; the theme palette is a pastel reading
  // and has no white to give the middle band.
  vec3 blue = vec3(85.0, 205.0, 252.0) / 255.0;
  vec3 pink = vec3(247.0, 168.0, 184.0) / 255.0;
  vec3 white = vec3(1.0);

  float y = umbriel_border_hole.y;
  float h = max(umbriel_border_hole.w, 0.0001);
  float t = clamp((uv.y - y) / h, 0.0, 1.0);
  vec3 tint = blue;
  tint = mix(tint, pink, smoothstep(0.18, 0.22, t));
  tint = mix(tint, white, smoothstep(0.38, 0.42, t));
  tint = mix(tint, pink, smoothstep(0.58, 0.62, t));
  tint = mix(tint, blue, smoothstep(0.78, 0.82, t));

  float glow = exp(-d / 12.0) * 0.55;
  float a = clamp(max(native.a, glow), 0.0, 1.0);
  return native * (1.0 - a) + vec4(tint, 1.0) * a;
}
