#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uProgress;
uniform float uPhase;
uniform float uIsRtl;
uniform vec4 uBaseColor;
uniform vec4 uTrackColor;
uniform vec4 uPeakColor;

out vec4 fragColor;

// Signed distance to a horizontal capsule from x=a to x=b centered at y=cy.
float sdHorizontalCapsule(vec2 p, float a, float b, float cy, float r) {
  float cx = clamp(p.x, a, b);
  return length(p - vec2(cx, cy)) - r;
}

// Effortful organic easing: slow weighty start, smooth steady glide to the tip.
float easeEffort(float t) {
  float t2 = t * t;
  float t3 = t2 * t;
  return clamp(mix(t3, 1.0 - pow(1.0 - t, 2.0), smoothstep(0.18, 0.88, t)), 0.0, 1.0);
}

void main() {
  vec2 p = FlutterFragCoord().xy;
  float w = max(uSize.x, 1.0);
  float h = max(uSize.y, 1.0);
  float cy = h * 0.5;
  float baseR = 3.0; // 6px crisp capsule height
  float aa = 0.85;

  // Normalized travel space: x=0 is start, x=w is end.
  vec2 lp = vec2(uIsRtl > 0.5 ? (w - p.x) : p.x, p.y);

  // 1. Calm recessed background track capsule
  float dTrack = sdHorizontalCapsule(lp, baseR, max(baseR, w - baseR), cy, baseR);
  float trackAlpha = 1.0 - smoothstep(-aa, aa, dTrack);
  vec4 outCol = vec4(uTrackColor.rgb * (uTrackColor.a * trackAlpha), uTrackColor.a * trackAlpha);

  float baseFillW = clamp(w * uProgress, 0.0, w);
  if (baseFillW <= 1.0) {
    fragColor = outCol;
    return;
  }

  // 2. Single continuous flexible wave (NO separate shapes, NO handoff bug!):
  //    The pulse IS the bar's own radius r(x), flowing from start all the way
  //    into the tip cap and seamlessly pushing/expanding the tip itself.
  float waveActive = (uPhase >= 0.0 && uPhase <= 0.82 && baseFillW > 14.0) ? 1.0 : 0.0;
  float t = clamp(uPhase / 0.82, 0.0, 1.0);
  float envelope = waveActive * pow(max(sin(t * 3.14159265), 0.0), 0.9);
  float sigma = 15.0; // gentle, silky organic wave slope
  float maxSwell = 2.05;

  float baseTipX = clamp(baseFillW - baseR, baseR, w - baseR);
  float waveX = mix(baseR, baseTipX, easeEffort(t));

  // Compute tip push directly from the wave arriving at the tip cap
  float tipDistFromWave = baseTipX - waveX;
  float tipWave = envelope * exp(-(tipDistFromWave * tipDistFromWave) / (2.0 * sigma * sigma));
  float tipPush = 3.8 * tipWave;

  float fillW = clamp(baseFillW + tipPush, 0.0, w);
  float tipX = clamp(fillW - baseR, baseR, w - baseR);

  // Evaluate ONE unified SDF along the entire bar using local radius r(cx)
  float cx = clamp(lp.x, baseR, tipX);
  float dFromWave = cx - waveX;
  float waveField = envelope * exp(-(dFromWave * dFromWave) / (2.0 * sigma * sigma));
  float localR = baseR + (maxSwell * waveField);

  float dBody = length(lp - vec2(cx, cy)) - localR;

  // 3. Crisp two-stage external neon emerald glow (strictly outside dBody > 0)
  //    Zero white plastic hotspot inside the bar; pure vibrant neon rim + soft falloff.
  if (waveField > 0.01) {
    float outside = max(dBody, 0.0);
    float neonRim = exp(-outside * 0.55) * 0.52 * waveField;
    float neonAura = exp(-outside * 0.18) * 0.24 * waveField;
    float glowA = clamp(neonRim + neonAura, 0.0, 0.72);
    vec4 glowCol = vec4(uPeakColor.rgb * glowA, glowA);
    outCol = glowCol + outCol * (1.0 - glowCol.a);
  }

  // 4. Clean matte anti-aliased bar fill (subtle tint shift only, no glossy hotspot)
  float fillMask = 1.0 - smoothstep(-aa, aa, dBody);
  float baseGrad = mix(0.90, 1.0, clamp(lp.x / max(fillW, 1.0), 0.0, 1.0));
  vec3 fillRgb = mix(
    uBaseColor.rgb * baseGrad,
    uPeakColor.rgb,
    clamp(waveField * 0.36, 0.0, 0.36)
  );
  float fillA = uBaseColor.a * fillMask;
  vec4 fillCol = vec4(fillRgb * fillA, fillA);

  fragColor = fillCol + outCol * (1.0 - fillCol.a);
}
