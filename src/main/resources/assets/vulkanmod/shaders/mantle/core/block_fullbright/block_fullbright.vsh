#version 450

// Baked port of mantle:block_fullbright (Mantle 1.20.1).
// The runtime vertex format is Position, Color, UV0, UV2, Normal, Padding - it has
// no UV1, so the overlay is sampled at texel (0,0) exactly like the GL driver's
// unbound-attribute behavior the mod relies on.

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
layout(location = 3) in ivec2 UV2;
layout(location = 4) in vec3 Normal;

layout(binding = 0) uniform UniformBufferObject {
   mat4 MVP;
   mat4 ModelViewMat;
   vec3 ChunkOffset;
};

layout(binding = 3) uniform sampler2D Sampler1;

layout(location = 0) out vec4 vertexColor;
layout(location = 1) out vec2 texCoord0;
layout(location = 2) out vec4 normal;
layout(location = 3) out vec4 overlayColor;
layout(location = 4) out float vertexDistance;

void main() {
    vec3 offsetPos = Position + ChunkOffset;
    gl_Position = MVP * vec4(offsetPos, 1.0);

    vertexDistance = length((ModelViewMat * vec4(offsetPos, 1.0)).xyz);
    vertexColor = Color;
    texCoord0 = UV0;
    normal = MVP * vec4(Normal, 0.0);
    overlayColor = texelFetch(Sampler1, ivec2(0), 0);
}
