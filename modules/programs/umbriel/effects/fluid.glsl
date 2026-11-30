vec4 animation(vec2 uv) {
  float visible =
      umbriel_direction > 0.0 ? umbriel_clamped_progress : 1.0 - umbriel_clamped_progress;

  float scale = mix(0.96, 1.0, visible);
  float settle = (1.0 - visible) * (1.0 - visible);

  vec2 p = uv;
  p.y += 0.003 * (1.0 - visible);
  p.x += sin(uv.y * 9.0 + 1.7) * 0.0015 * settle;

  vec2 source = (p - 0.5) / scale + 0.5;

  vec2 lo = vec2(0.5 - 0.5 * scale);
  vec2 hi = vec2(0.5 + 0.5 * scale);
  float feather = 0.002;
  float mask =
      smoothstep(lo.x - feather, lo.x, p.x) * (1.0 - smoothstep(hi.x, hi.x + feather, p.x)) *
      smoothstep(lo.y - feather, lo.y, p.y) * (1.0 - smoothstep(hi.y, hi.y + feather, p.y));

  float alpha = smoothstep(0.0, 0.35, visible);

  return umbriel_sample(source) * (alpha * mask);
}
