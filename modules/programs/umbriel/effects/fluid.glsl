// A liquid unfurl for window openings and closings.
//
// The window grows the last few percent into place while drifting up a hair and
// settling with a single shallow ripple. It reads as motion carried by the
// window rather than a hard pop, and it resolves to exactly the resting frame.
vec4 animation(vec2 uv) {
  // 0 at the start of the transition, 1 at its end, in either direction.
  float visible =
      umbriel_direction > 0.0 ? umbriel_clamped_progress : 1.0 - umbriel_clamped_progress;

  // Grow from 96% to full size. The spring curve supplies the timing.
  float scale = mix(0.96, 1.0, visible);
  float settle = (1.0 - visible) * (1.0 - visible);

  // Load the whole frame upward a little, fading as it reaches the top.
  vec2 p = uv;
  p.y += 0.003 * (1.0 - visible);
  // One soft wave across the opening, gone before the window settles.
  p.x += sin(uv.y * 9.0 + 1.7) * 0.0015 * settle;

  vec2 source = (p - 0.5) / scale + 0.5;

  // Mask the scaled capture just outside its bounds. At rest the window maps
  // exactly to 0..1, so the mask is 1 everywhere and never trims the border.
  vec2 lo = vec2(0.5 - 0.5 * scale);
  vec2 hi = vec2(0.5 + 0.5 * scale);
  float feather = 0.002;
  float mask =
      smoothstep(lo.x - feather, lo.x, p.x) * (1.0 - smoothstep(hi.x, hi.x + feather, p.x)) *
      smoothstep(lo.y - feather, lo.y, p.y) * (1.0 - smoothstep(hi.y, hi.y + feather, p.y));

  // Reach full opacity early; the rest of the transition is pure motion.
  float alpha = smoothstep(0.0, 0.35, visible);

  return umbriel_sample(source) * (alpha * mask);
}
