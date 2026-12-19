// Vibrant Life 1.0
// Refined SDR Output Edition - Version 2.0
// ⚠️ PLEASE DO NOT MODIFY ⚠️
// Created for MPV by: Ulysses RS Caballes
// 20261219 221843LT

//!HOOK PREOUTPUT
//!BIND HOOKED
//!DESC vibrant_life

// Enhancement strength
#define VL_VIBRANCE      0.10
#define VL_SATURATION    0.015

// Adaptive vibrance range
#define VL_MUTED_START   0.08
#define VL_MUTED_END     0.72

// Maximum permitted saturation scaling
#define VL_MAX_GAIN      1.115

// Near-neutral protection
#define VL_NEUTRAL_EPS   0.004

// Rec.709 RGB weighting
#define VL_LR            0.2126
#define VL_LG            0.7152
#define VL_LB            0.0722

vec4 hook()
{
    vec4 src = HOOKED_texOff(0);
    vec3 rgb = src.rgb;

    // Only process normalized, finite RGB values.
    if (any(isnan(rgb)) || any(isinf(rgb)))
        return src;

    if (any(lessThan(rgb, vec3(0.0))) ||
        any(greaterThan(rgb, vec3(1.0))))
        return src;

    // Rec.709 weighted RGB reference.
    // For encoded SDR, this is not physical luminance.
    float lum = dot(
        rgb,
        vec3(VL_LR, VL_LG, VL_LB)
    );

    // Chromatic deviation from the weighted neutral axis
    vec3 delta = rgb - vec3(lum);

    // RGB channel spread
    float maximum = max(max(rgb.r, rgb.g), rgb.b);
    float minimum = min(min(rgb.r, rgb.g), rgb.b);
    float spread = maximum - minimum;

    // Preserve neutral and nearly neutral colors
    float neutral_gate = smoothstep(
        VL_NEUTRAL_EPS,
        VL_NEUTRAL_EPS * 2.0,
        spread
    );

    if (neutral_gate <= 0.0)
        return src;

    // Prefer enhancement of subdued colors
    float muted = 1.0 - smoothstep(
        VL_MUTED_START,
        VL_MUTED_END,
        spread
    );

    // Reduce enhancement in dark shadows
    float shadow_protection = smoothstep(
        0.10,
        0.28,
        lum
    );

    // Reduce enhancement in bright highlights
    float highlight_protection = 1.0 - smoothstep(
        0.72,
        0.94,
        lum
    );

    // Combined tonal protection
    float tonal_weight =
        shadow_protection *
        highlight_protection;

    // Calculate desired adaptive enhancement
    float wanted = 1.0 +
        neutral_gate *
        tonal_weight *
        (VL_SATURATION + VL_VIBRANCE * muted);

    // Prevent RGB values from leaving [0,1]
    float safe = wanted;

    if (delta.r > 0.0)
        safe = min(safe, (1.0 - lum) / delta.r);
    else if (delta.r < 0.0)
        safe = min(safe, lum / -delta.r);

    if (delta.g > 0.0)
        safe = min(safe, (1.0 - lum) / delta.g);
    else if (delta.g < 0.0)
        safe = min(safe, lum / -delta.g);

    if (delta.b > 0.0)
        safe = min(safe, (1.0 - lum) / delta.b);
    else if (delta.b < 0.0)
        safe = min(safe, lum / -delta.b);

    // Final bounded saturation gain
    float gain = clamp(
        safe,
        1.0,
        VL_MAX_GAIN
    );

    // Preserve weighted RGB reference
    vec3 result = vec3(lum) + gain * delta;

    // Numerical safety
    result = clamp(result, vec3(0.0), vec3(1.0));

    return vec4(result, src.a);
}
