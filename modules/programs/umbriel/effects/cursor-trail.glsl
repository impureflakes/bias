const float kLife = 0.2;
const float kHalfWidth = 7.5;
const float kSteps = 4.0;

vec3 flagBand(float v) {
  vec3 colour = vec3(0.357, 0.808, 0.980);
  colour = mix(colour, vec3(0.961, 0.663, 0.722), smoothstep(0.2 - 0.025, 0.2 + 0.025, v));
  colour = mix(colour, vec3(1.0), smoothstep(0.4 - 0.025, 0.4 + 0.025, v));
  colour = mix(colour, vec3(0.961, 0.663, 0.722), smoothstep(0.6 - 0.025, 0.6 + 0.025, v));
  colour = mix(colour, vec3(0.357, 0.808, 0.980), smoothstep(0.8 - 0.025, 0.8 + 0.025, v));
  return colour;
}

// Blend every contributing part of the curve, so a crossing does not split the ribbon.
void trailSegment(
    vec2 uv, vec4 p0, vec4 p1, vec4 p2, vec4 p3, inout vec3 colourSum, inout float weightSum,
    inout float coverage
) {
  if (p2.z > kLife) {
    return;
  }
  vec2 here = uv * umbriel_size;
  vec2 a = p1.xy * umbriel_size;
  vec2 b = p2.xy * umbriel_size;
  vec2 chord = b - a;
  float dt = max(p1.z - p2.z, 0.001);
  vec2 m0 = (b - p0.xy * umbriel_size) * dt / max(p0.z - p2.z, 0.001);
  vec2 m1 = (p3.xy * umbriel_size - a) * dt / max(p1.z - p3.z, 0.001);
  float limit = 1.5 * length(chord);
  m0 *= min(1.0, limit / max(length(m0), 0.001));
  m1 *= min(1.0, limit / max(length(m1), 0.001));
  float bulge = (4.0 / 27.0) * (length(m0 - chord) + length(m1 - chord));
  vec2 offset = here - a;
  float t = clamp(dot(offset, chord) / max(dot(chord, chord), 0.001), 0.0, 1.0);
  if (length(offset - chord * t) > bulge + kHalfWidth + 4.0) {
    return;
  }
  vec2 previous = a;
  for (int j = 1; j <= 4; ++j) {
    float s = float(j) / kSteps;
    float s2 = s * s;
    float s3 = s2 * s;
    vec2 point =
        (2.0 * s3 - 3.0 * s2 + 1.0) * a + (s3 - 2.0 * s2 + s) * m0 + (3.0 * s2 - 2.0 * s3) * b + (s3 - s2) * m1;
    vec2 piece = point - previous;
    vec2 rel = here - previous;
    float u = clamp(dot(rel, piece) / max(dot(piece, piece), 0.001), 0.0, 1.0);
    vec2 closest = previous + piece * u;
    float d = length(here - closest);
    if (d > kHalfWidth + 1.5) {
      previous = point;
      continue;
    }
    float pieceLength = length(piece);
    vec2 normal = pieceLength > 0.001 ? vec2(-piece.y, piece.x) / pieceLength : vec2(0.0, 1.0);
    float side = dot(here - closest, normal);
    float life = clamp(1.0 - mix(p1.z, p2.z, (float(j) - 1.0 + u) / kSteps) / kLife, 0.0, 1.0);
    // Taper toward the tail so the ribbon thins out as it fades.
    float width = kHalfWidth * (0.5 + 0.5 * life);
    float edge = 1.0 - smoothstep(width - 3.0, width + 1.5, d);
    float weight = edge * pow(life, 1.2);
    if (weight <= 0.0) {
      previous = point;
      continue;
    }
    float band = clamp((side + width) / (2.0 * width), 0.0, 0.999);
    colourSum += flagBand(band) * weight;
    weightSum += weight;
    coverage = max(coverage, weight);
    previous = point;
  }
}

vec4 cursor(vec2 uv) {
  vec4 background = umbriel_sample(uv);
  vec3 colourSum = vec3(0.0);
  float weightSum = 0.0;
  float coverage = 0.0;
  vec4 p0 = vec4(0.0);
  vec4 p1 = p0;
  vec4 p2 = p0;
  vec4 p3 = p0;
  for (int k = 0; k < 8; ++k) {
    if (k < umbriel_pointer_count) {
      vec4 next = umbriel_pointer_history[k];
      if (k == 0) {
        p1 = next;
        p2 = next;
        p3 = next;
      }
      p0 = p1;
      p1 = p2;
      p2 = p3;
      p3 = next;
      if (k >= 2) {
        trailSegment(uv, p0, p1, p2, p3, colourSum, weightSum, coverage);
      }
    }
  }
  if (umbriel_pointer_count >= 2) {
    trailSegment(uv, p1, p2, p3, p3, colourSum, weightSum, coverage);
  }
  if (weightSum <= 0.0) {
    return background;
  }
  return mix(background, vec4(colourSum / weightSum, 1.0), coverage * 0.7);
}
