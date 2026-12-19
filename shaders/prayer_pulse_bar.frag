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

// Effortful organic easing: slow weighty build-up, smooth decisive glide.
float easeEffort(float t) {
  float t2 = t * t;
  float t3 = t2 * t;
  return clamp(mix(t3, 1.0 - pow(1.0 - t, 2.2), smoothstep(0.15, 0.85, t)), 0.0, 1.0);
}

void main() {
  vec2 p = FlutterFragCoord().xy;
  float w = max(uSize.x, 1.0);
  float h = max(uSize.y, 1.0);
  float cy = h * 0.5;
  float baseR = 3.0; // 6px crisp capsule height

  // Normalized travel space: x=0 is start, x=w is end.
  vec2 lp = vec2(uIsRtl > 0.5 ? (w - p.x) : p.x, p.y);

  // 1. Calm recessed background track capsule
  float dTrack = sdHorizontalCapsule(lp, baseR, max(baseR, w - baseR), cy, baseR);
  float aa = 0.85;
  float trackAlpha = 1.0 - smoothstep(-aa, aa, dTrack);
  vec4 outCol = vec4(uTrackColor.rgb * (uTrackColor.a * trackAlpha), uTrackColor.a * trackAlpha);

  float baseFillW = clamp(w * uProgress, 0.0, w);
  if (baseFillW <= 1.0) {
    fragColor = outCol;
    return;
  }

  // 2. Unified pulse lifecycle (7.5s):
  //    0.00..0.16  calm birth at start
  //    0.16..0.60  heavy organic travel all the way INTO the tip
  //    0.50..0.82  seamless absorption: droplet volume enters tip head (+4.5px push)
  //    0.82..1.00  calm stillness before next heartbeat
  float travelEnd = 0.62;
  float absorbStart = 0.50;
  float absorbEnd = 0.84;

  float hasPulse = (uPhase >= 0.0 && baseFillW > 14.0) ? 1.0 : 0.0;
  float pulseX = -100.0;
  float pulseBody = 0.0;   // traveling droplet strength
  float tipAbsorb = 0.0;   // energy absorbed inside the tip head
  float tipPush = 0.0;     // smooth physical extension of the tip

  if (hasPulse > 0.5) {
    // Absorption curve: rises as droplet arrives, settles smoothly after
    if (uPhase >= absorbStart && uPhase <= absorbEnd) {
      float ap = clamp((uPhase - absorbStart) / (absorbEnd - absorbStart), 0.0, 1.0);
      float swell = sin(ap * 3.14159265);
      // Smooth rounded bell (no sudden cut, no cartoon bounce)
      tipAbsorb = pow(max(swell, 0.0), 1.35);
      tipPush = 4.6 * pow(max(swell, 0.0), 1.5);
    }

    // Traveling droplet stays FULL strength until it actually enters the tip,
    // fading only as tipAbsorb takes over its mass!
    if (uPhase <= travelEnd) {
      float rawT = clamp(uPhase / travelEnd, 0.0, 1.0);
      float easedT = easeEffort(rawT);
      float maxTravelX = clamp(baseFillW + tipPush - baseR, baseR, w - baseR);
      pulseX = mix(baseR, maxTravelX, easedT);

      float birth = pow(clamp(rawT / 0.18, 0.0, 1.0), 1.3);
      float handoff = 1.0 - smoothstep(0.50, 0.62, uPhase);
      pulseBody = birth * handoff;
    }
  }

  float fillW = clamp(baseFillW + tipPush, 0.0, w);
  float tipX = clamp(fillW - baseR, baseR, w - baseR);

  // 3. Exact SDF metaball geometry (base bar + traveling pulse + absorbed tip head)
  float dBar = sdHorizontalCapsule(lp, baseR, tipX, cy, baseR);
  float dCombined = dBar;

  float pulseGlow = 0.0;
  float tipGlow = 0.0;

  if (pulseBody > 0.004) {
    float pulseR = baseR + (2.35 * pulseBody);
    float dPulse = sdHorizontalCapsule(
      lp,
      max(baseR, pulseX - 5.2),
      min(tipX, pulseX + 5.2),
      cy,
      pulseR
    );
    dCombined = smin(dCombined, dPulse, 6.8);

    float distToPulse = abs(lp.x - pulseX);
    pulseGlow = pulseBody * exp(-(distToPulse * distToPulse) / (2.0 * 24.0 * 24.0));
  }

  if (tipAbsorb > 0.004) {
    // Volume-conserving head swell: looks like the droplet entered the tip!
    float headR = baseR + (1.75 * tipAbsorb);
    float dHead = sdCircle(lp, vec2(tipX, cy), headR);
    dCombined = smin(dCombined, dHead, 5.5);

    float distToTip = abs(lp.x - tipX);
    tipGlow = tipAbsorb * exp(-(distToTip * distToTip) / (2.0 * 20.0 * 20.0));
  }

  // Unified luminous influence with zero cut-off
  float lightInfluence = clamp(max(pulseGlow, tipGlow), 0.0, 1.0);

  // 4. Soft diffused outer halo directly from exact SDF distance
  if (lightInfluence > 0.015) {
    float halo = exp(-max(dCombined, 0.0) * 0.27) * 0.17 * lightInfluence;
    vec4 haloCol = vec4(uPeakColor.rgb * halo, halo);
    outCol = haloCol + outCol * (1.0 - haloCol.a);
  }

  // 5. Razor-sharp sub-pixel anti-aliased fill composited over track
  float fillMask = 1.0 - smoothstep(-aa, aa, dCombined);
  float baseGrad = mix(0.86, 1.0, clamp(lp.x / max(fillW, 1.0), 0.0, 1.0));
  vec3 fillRgb = mix(
    uBaseColor.rgb * baseGrad,
    uPeakColor.rgb,
    clamp(lightInfluence * 0.62, 0.0, 0.62)
  );
  float fillA = uBaseColor.a * fillMask;
  vec4 fillCol = vec4(fillRgb * fillA, fillA);

  fragColor = fillCol + outCol * (1.0 - fillCol.a);
}
