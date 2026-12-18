// Vibrant Life 1.0
// Conservative SDR Output Edition - Version 1.0
// 20261218 162733LT
// Created for MPV by: Ulysses RS Caballes

//!HOOK PREOUTPUT
//!BIND HOOKED
//!DESC vibrant_life

#define VL_VIBRANCE 0.14
#define VL_SATURATION 0.025
#define VL_MUTED_START 0.08
#define VL_MUTED_END 0.72

vec4 hook()
{
    vec4 src = HOOKED_texOff(0);
    vec3 rgb = src.rgb;

    // Only operate on ordinary normalized display output.
    // This does NOT identify SDR/PQ/HLG; correct SDR output is a prerequisite.
    if (any(lessThan(rgb, vec3(0.0))) ||
        any(greaterThan(rgb, vec3(1.0))))
        return src;

    // Neutral axis in encoded output RGB. This is deliberately not
    // described as physical luminance or perceptually uniform lightness.
    float neutral = (rgb.r + rgb.g + rgb.b) / 3.0;
    vec3 delta = rgb - vec3(neutral);
    float spread = max(max(rgb.r, rgb.g), rgb.b) -
                   min(min(rgb.r, rgb.g), rgb.b);

    // Never colorize neutral pixels.
    if (spread < 0.000001)
        return src;

    // Boost subdued colors more than highly saturated colors.
    float muted = 1.0 - smoothstep(VL_MUTED_START, VL_MUTED_END, spread);

    // Fade out enhancement near black and bright white.
    float midtone = smoothstep(0.05, 0.20, neutral) *
                    (1.0 - smoothstep(0.82, 0.98, neutral));

    float wanted = 1.0 + midtone *
                   (VL_SATURATION + VL_VIBRANCE * muted);

    // Exact scale constraint along this RGB-neutral axis:
    // ensures no encoded channel exceeds [0, 1] before clamping.
    float safe = wanted;
    for (int i = 0; i < 3; i++)
    {
        if (delta[i] > 0.0)
            safe = min(safe, (1.0 - neutral) / delta[i]);
        else if (delta[i] < 0.0)
            safe = min(safe, neutral / (-delta[i]));
    }

    vec3 result = clamp(vec3(neutral) + max(1.0, safe) * delta,
                        vec3(0.0), vec3(1.0));
    return vec4(result, src.a);
}
