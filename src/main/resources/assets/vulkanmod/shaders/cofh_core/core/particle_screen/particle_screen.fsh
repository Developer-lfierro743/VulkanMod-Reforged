#version 450
#include "fog.glsl"

layout(binding = 2) uniform sampler2D Sampler0;

layout(binding = 1) uniform UBO{
    vec4 ColorModulator;
    vec4 FogColor;
    float FogStart;
    float FogEnd;
};

layout(location = 0) in vec4 vertexColor;
layout(location = 1) in vec2 texCoord0;
layout(location = 2) in float vertexDistance;

layout(location = 0) out vec4 fragColor;

void main() {
    vec4 texColor = texture(Sampler0, texCoord0);
    float a = texColor.a * vertexColor.a * ColorModulator.a;
    if (a < 0.0039) {
        discard;
    }
    vec4 color = vec4((1.0 - (1.0 - texColor.rgb) * (1.0 - vertexColor.rgb)) * ColorModulator.rgb, a);
    fragColor = linear_fog(color, vertexDistance, FogStart, FogEnd, FogColor);
}
