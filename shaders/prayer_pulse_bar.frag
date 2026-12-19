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

  // 2. Unified flexible liquid pulse lifecycle (7.5s):
  //    0.00..0.20  gentle birth at start
  //    0.20..0.70  elongated elastic wave glides smoothly INTO the tip
  //    0.44..0.90  long seamless absorption: wave relaxes into bar while tip
  //                blooms with emerald-white life energy (+5.0px soft push)
  //    0.90..1.00  calm living breath before next heartbeat
  float travelEnd = 0.70;
  float absorbStart = 0.44;
  float absorbEnd = 0.90;

  float hasPulse = (uPhase >= 0.0 && baseFillW > 14.0) ? 1.0 : 0.0;
  float pulseX = -100.0;
  float pulseBody = 0.0;   // traveling elastic wave strength
  float tipAbsorb = 0.0;   // energy absorbed inside the tip head
  float tipPush = 0.0;     // flexible physical extension of the tip
  float tipRipple = 0.0;   // brief expanding luminous bloom at tip

  // Subtle continuous breathing glow at tip (even between pulses) = "life & opportunity"
  float breathPhase = (uPhase >= 0.0) ? (0.5 + 0.5 * sin(uPhase * 6.2831853)) : 0.0;
  float baseTipBreath = (hasPulse > 0.5) ? (0.20 + 0.14 * breathPhase) : 0.0;

  if (hasPulse > 0.5) {
    // Absorption curve: starts early so handoff feels like one continuous fluid
    if (uPhase >= absorbStart && uPhase <= absorbEnd) {
      float ap = clamp((uPhase - absorbStart) / (absorbEnd - absorbStart), 0.0, 1.0);
      float swell = sin(ap * 3.14159265);
      tipAbsorb = pow(max(swell, 0.0), 1.3);
      tipPush = 5.0 * pow(max(swell, 0.0), 1.45);
      // Soft bloom peaks right after contact, then gently dissolves
      tipRipple = sin(pow(ap, 0.78) * 3.14159265) * (1.0 - smoothstep(0.75, 1.0, ap));
    }

    // Traveling wave glides all the way INTO the tip while relaxing its radius
    if (uPhase <= travelEnd) {
      float rawT = clamp(uPhase / travelEnd, 0.0, 1.0);
      float easedT = easeEffort(rawT);
      float maxTravelX = clamp(baseFillW + tipPush - baseR, baseR, w - baseR);
      pulseX = mix(baseR, maxTravelX, easedT);

      float birth = pow(clamp(rawT / 0.22, 0.0, 1.0), 1.25);
      float handoff = 1.0 - smoothstep(0.44, 0.70, uPhase);
      pulseBody = birth * handoff;
    }
  }

  float fillW = clamp(baseFillW + tipPush, 0.0, w);
  float tipX = clamp(fillW - baseR, baseR, w - baseR);

  // 3. Exact SDF metaball geometry with generous smoothing for ultra-flexible merging
  float dBar = sdHorizontalCapsule(lp, baseR, tipX, cy, baseR);
  float dCombined = dBar;

  float pulseGlow = 0.0;
  float pulseCore = 0.0;
  float tipGlow = 0.0;

  if (pulseBody > 0.003) {
    // Elongated wave that stretches gently in mid-flight and relaxes on merge
    float halfSpan = mix(3.0, 8.8, pulseBody);
    float pulseR = baseR + (2.15 * pulseBody);
    float dPulse = sdHorizontalCapsule(
      lp,
      max(baseR, pulseX - halfSpan),
      min(tipX, pulseX + halfSpan),
      cy,
      pulseR
    );
    dCombined = smin(dCombined, dPulse, 10.5);

    float distToPulse = abs(lp.x - pulseX);
    pulseGlow = pulseBody * exp(-(distToPulse * distToPulse) / (2.0 * 28.0 * 28.0));
    pulseCore = pulseBody * exp(-(distToPulse * distToPulse) / (2.0 * 11.5 * 11.5));
  }

  if (tipAbsorb > 0.003) {
    // Smooth, volume-conserving liquid head merge (no abrupt pinch)
    float headR = baseR + (1.65 * tipAbsorb);
    float dHead = sdCircle(lp, vec2(tipX, cy), headR);
    dCombined = smin(dCombined, dHead, 8.5);
  }

  float distToTip = length(lp - vec2(tipX, cy));
  tipGlow = max(tipAbsorb, baseTipBreath) * exp(-(distToTip * distToTip) / (2.0 * 22.0 * 22.0));
  float tipCore = (tipAbsorb * 0.85 + baseTipBreath * 0.45) * exp(-(distToTip * distToTip) / (2.0 * 7.5 * 7.5));

  // Unified luminous influence with zero cut-off
  float lightInfluence = clamp(max(pulseGlow, tipGlow), 0.0, 1.0);
  float coreInfluence = clamp(max(pulseCore, tipCore), 0.0, 1.0);

  // 4. Three-layer living emerald-white glow
  vec3 whiteHot = vec3(0.95, 1.0, 0.98);

  // Layer A: Wide diffused emerald aura from exact SDF distance
  if (lightInfluence > 0.01) {
    float auraDist = max(dCombined, 0.0);
    float outerAura = exp(-auraDist * 0.16) * 0.34 * lightInfluence;
    vec3 auraRgb = mix(uPeakColor.rgb, whiteHot, coreInfluence * 0.22);
    vec4 haloCol = vec4(auraRgb * outerAura, outerAura);
    outCol = haloCol + outCol * (1.0 - haloCol.a);
  }

  // Layer B: Soft expanding emerald-white bloom ripple right at tip contact
  if (tipRipple > 0.01) {
    float rippleR = 3.0 + (1.0 - tipRipple) * 14.0;
    float dRipple = abs(distToTip - rippleR);
    float rippleAlpha = exp(-(dRipple * dRipple) / (2.0 * 3.8 * 3.8)) * 0.28 * tipRipple;
    vec3 rippleRgb = mix(uPeakColor.rgb, whiteHot, 0.48);
    vec4 rippleCol = vec4(rippleRgb * rippleAlpha, rippleAlpha);
    outCol = rippleCol + outCol * (1.0 - rippleCol.a);
  }

  // 5. Razor-sharp sub-pixel anti-aliased fill composited over track
  float fillMask = 1.0 - smoothstep(-aa, aa, dCombined);
  float baseGrad = mix(0.86, 1.0, clamp(lp.x / max(fillW, 1.0), 0.0, 1.0));
  vec3 fillRgb = mix(
    uBaseColor.rgb * baseGrad,
    uPeakColor.rgb,
    clamp(lightInfluence * 0.72, 0.0, 0.72)
  );
  // Layer C: Luminous white-emerald inner core traveling through the crest
  float yCenter = exp(-((lp.y - cy) * (lp.y - cy)) / (2.0 * 2.1 * 2.1));
  fillRgb = mix(fillRgb, whiteHot, clamp(coreInfluence * yCenter * 0.68, 0.0, 0.68));

  float fillA = uBaseColor.a * fillMask;
  vec4 fillCol = vec4(fillRgb * fillA, fillA);

  fragColor = fillCol + outCol * (1.0 - fillCol.a);
}
