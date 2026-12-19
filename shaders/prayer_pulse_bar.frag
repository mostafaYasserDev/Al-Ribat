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

// Signed distance to a circle centered at c with radius r.
float sdCircle(vec2 p, vec2 c, float r) {
  return length(p - c) - r;
}

// Inigo Quilez polynomial smooth minimum for organic liquid metaball merging.
float smin(float a, float b, float k) {
  float h = clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);
  return mix(b, a, h) - k * h * (1.0 - h);
}

// Effortful organic cubic easing: slow heavy build-up, smooth glide to tip.
float easeEffort(float t) {
  float t2 = t * t;
  float t3 = t2 * t;
  // Smooth S-curve biased toward a slower start.
  return clamp(mix(t3, 1.0 - pow(1.0 - t, 2.2), smoothstep(0.15, 0.85, t)), 0.0, 1.0);
}

void main() {
  vec2 p = FlutterFragCoord().xy;
  float w = max(uSize.x, 1.0);
  float h = max(uSize.y, 1.0);
  float cy = h * 0.5;
  float baseR = 3.0; // 6px crisp capsule height

  // Work in normalized travel direction where x=0 is start, x=w is end.
  vec2 lp = vec2(uIsRtl > 0.5 ? (w - p.x) : p.x, p.y);

  // 1. Background track capsule
  float dTrack = sdHorizontalCapsule(lp, baseR, max(baseR, w - baseR), cy, baseR);
  float aa = 0.85;
  float trackAlpha = 1.0 - smoothstep(-aa, aa, dTrack);
  vec4 outCol = vec4(uTrackColor.rgb * (uTrackColor.a * trackAlpha), uTrackColor.a * trackAlpha);

  float baseFillW = clamp(w * uProgress, 0.0, w);
  if (baseFillW <= 1.0) {
    fragColor = outCol;
    return;
  }

  // 2. Compute slow, weighty organic pulse & cushioned tip push (7.5s cycle)
  float travelEnd = 0.62;
  float nudgeStart = 0.56;
  float nudgeEnd = 0.82;

  float pulseStrength = 0.0;
  float pulseX = -100.0;
  float tipPush = 0.0;

  if (uPhase >= 0.0 && baseFillW > 14.0) {
    if (uPhase <= travelEnd) {
      float rawT = clamp(uPhase / travelEnd, 0.0, 1.0);
      float easedT = easeEffort(rawT);
      pulseX = mix(baseR, baseFillW - baseR, easedT);

      float envIn = pow(clamp(rawT / 0.22, 0.0, 1.0), 1.4);
      float envOut = pow(clamp((1.0 - rawT) / 0.24, 0.0, 1.0), 1.2);
      pulseStrength = min(envIn, envOut);
    }

    if (uPhase >= nudgeStart && uPhase <= nudgeEnd) {
      float np = (uPhase - nudgeStart) / (nudgeEnd - nudgeStart);
      float pushWave = sin(np * 3.14159265);
      tipPush = 5.0 * pow(max(pushWave, 0.0), 1.6);
    }
  }

  float fillW = clamp(baseFillW + tipPush, 0.0, w);

  // 3. Exact SDF metaball merge between the horizontal bar and moving pulse
  float dBar = sdHorizontalCapsule(lp, baseR, max(baseR, fillW - baseR), cy, baseR);
  float dCombined = dBar;
  float pulseInfluence = 0.0;

  if (pulseStrength > 0.005) {
    // Soft elongated droplet merged smoothly with polynomial smin
    float pulseR = baseR + (2.35 * pulseStrength);
    float dPulse = sdHorizontalCapsule(
      lp,
      max(baseR, pulseX - 5.5),
      min(max(baseR, fillW - baseR), pulseX + 5.5),
      cy,
      pulseR
    );
    dCombined = smin(dBar, dPulse, 6.5);

    // Smooth color warmth near the pulse peak
    float distToPulse = abs(lp.x - pulseX);
    pulseInfluence = pulseStrength * exp(-(distToPulse * distToPulse) / (2.0 * 24.0 * 24.0));
  }

  // 4. Soft diffused outer halo directly from exact SDF distance
  if (pulseStrength > 0.02) {
    float glow = exp(-max(dCombined, 0.0) * 0.28) * 0.16 * pulseInfluence;
    vec4 haloCol = vec4(uPeakColor.rgb * glow, glow);
    outCol = haloCol + outCol * (1.0 - haloCol.a);
  }

  // 5. Razor-sharp sub-pixel anti-aliased fill composited over track
  float fillMask = 1.0 - smoothstep(-aa, aa, dCombined);
  float baseGrad = mix(0.86, 1.0, clamp(lp.x / max(fillW, 1.0), 0.0, 1.0));
  vec3 fillRgb = mix(uBaseColor.rgb * baseGrad, uPeakColor.rgb, clamp(pulseInfluence * 0.62, 0.0, 0.62));
  float fillA = uBaseColor.a * fillMask;
  vec4 fillCol = vec4(fillRgb * fillA, fillA);

  fragColor = fillCol + outCol * (1.0 - fillCol.a);
}
