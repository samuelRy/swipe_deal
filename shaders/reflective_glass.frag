#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uDistortion;
uniform float uReflection;
uniform float uEdge;
uniform float uTime;

uniform sampler2D uBackground;

out vec4 fragColor;

void main() {
    vec2 fragCoord = FlutterFragCoord().xy;

    // Convert screen coordinates to UV coordinates.
    vec2 uv = fragCoord / uSize;

    // Center coordinates.
    vec2 centered = uv - vec2(0.5);

    // Distance from center.
    float dist = length(centered);

    // ------------------------------------------------------------
    // 1. REFRACTION / LENS DISTORTION
    // ------------------------------------------------------------

    // Stronger distortion toward the edges.
    float edgeFactor = smoothstep(0.0, 0.75, dist);

    // Slight animated optical movement.
    float waveX = sin(uv.y * 12.0 + uTime * 0.4) * 0.002;
    float waveY = cos(uv.x * 12.0 + uTime * 0.35) * 0.002;

    vec2 distortion = centered
        * uDistortion
        * edgeFactor
        * 0.08;

    distortion += vec2(waveX, waveY);

    vec2 refractedUV = uv + distortion;

    // Keep sampling inside the texture.
    refractedUV = clamp(refractedUV, 0.0, 1.0);

    vec4 background = texture(uBackground, refractedUV);

    // ------------------------------------------------------------
    // 2. REFLECTION
    // ------------------------------------------------------------

    // Mirror around the horizontal center.
    vec2 reflectedUV = vec2(
        uv.x,
        1.0 - uv.y
    );

    // Slight perspective distortion.
    reflectedUV += centered * 0.025 * edgeFactor;

    reflectedUV = clamp(reflectedUV, 0.0, 1.0);

    vec4 reflected = texture(
        uBackground,
        reflectedUV
    );

    // ------------------------------------------------------------
    // 3. FRESNEL-LIKE EDGE REFLECTION
    // ------------------------------------------------------------

    float fresnel = pow(
        clamp(dist * 1.7, 0.0, 1.0),
        2.5
    );

    fresnel *= uReflection;

    // ------------------------------------------------------------
    // 4. EDGE HIGHLIGHT
    // ------------------------------------------------------------

    float edge = smoothstep(
        0.35,
        0.75,
        dist
    );

    edge *= uEdge;

    // ------------------------------------------------------------
    // 5. COMBINE
    // ------------------------------------------------------------

    vec3 finalColor = mix(
        background.rgb,
        reflected.rgb,
        fresnel
    );

    // Subtle optical highlight.
    finalColor += vec3(edge * 0.10);

    // Slight glass luminance.
    finalColor *= 1.03;

    fragColor = vec4(
        finalColor,
        1.0
    );
}