[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    RWStructuredBuffer<uint> output = ResourceDescriptorHeap[14];
    uint texture_index = 11 + (id.x & 1);
    uint sampler_index = id.x >> 1;
    Texture2D<float> texture = ResourceDescriptorHeap[NonUniformResourceIndex(texture_index)];
    Texture2D<float> depth_texture =
            ResourceDescriptorHeap[NonUniformResourceIndex(9 + (id.x & 1))];
    RWTexture2D<uint> uav_texture =
            ResourceDescriptorHeap[NonUniformResourceIndex(7 + (id.x & 1))];
    SamplerState sampler = SamplerDescriptorHeap[NonUniformResourceIndex(sampler_index)];
    SamplerComparisonState comparison_sampler =
            SamplerDescriptorHeap[NonUniformResourceIndex(2 + sampler_index)];
    float2 uv = float2(1.125, 0.5);
    float value_level = texture.SampleLevel(sampler, uv, 0.0);
    float value_grad = texture.SampleGrad(sampler, uv, float2(0.25, 0.0), float2(0.0, 0.25));
    float value_cmp_grad = depth_texture.SampleCmpGrad(comparison_sampler, uv, 0.9,
            float2(0.25, 0.0), float2(0.0, 0.25));
    float4 value_gather_cmp = depth_texture.GatherCmp(comparison_sampler, uv, 0.9);
    float value_cmp = depth_texture.SampleCmp(comparison_sampler, uv, 0.9);
    float value_cmp_level_zero = depth_texture.SampleCmpLevelZero(comparison_sampler, uv, 0.9);
    float value_cmp_level = depth_texture.SampleCmpLevel(comparison_sampler, uv, 0.9, 0.0);
    float value_cmp_bias = depth_texture.SampleCmpBias(comparison_sampler, uv, 0.9, 1.0);
    float value_load = texture.Load(int3(0, 0, 0));
    uint width, height;
    uint previous;
    texture.GetDimensions(width, height);
    uav_texture[uint2(id.x, 0)] = 40 + id.x;
    InterlockedAdd(uav_texture[uint2(id.x + 4, 0)], 1, previous);
    output[id.x * 15] = (uint)(value_level * 1000.0 + 0.5);
    output[id.x * 15 + 1] = (uint)(value_grad * 1000.0 + 0.5);
    output[id.x * 15 + 2] = (uint)(value_cmp_grad * 1000.0 + 0.5);
    output[id.x * 15 + 3] = (uint)(value_gather_cmp.x * 1000.0 + 0.5);
    output[id.x * 15 + 4] = (uint)(value_gather_cmp.y * 1000.0 + 0.5);
    output[id.x * 15 + 5] = (uint)(value_gather_cmp.z * 1000.0 + 0.5);
    output[id.x * 15 + 6] = (uint)(value_gather_cmp.w * 1000.0 + 0.5);
    output[id.x * 15 + 7] = (uint)(value_cmp * 1000.0 + 0.5);
    output[id.x * 15 + 8] = (uint)(value_cmp_level_zero * 1000.0 + 0.5);
    output[id.x * 15 + 9] = (uint)(value_cmp_level * 1000.0 + 0.5);
    output[id.x * 15 + 10] = (uint)(value_cmp_bias * 1000.0 + 0.5);
    output[id.x * 15 + 11] = (uint)(value_load * 1000.0 + 0.5);
    output[id.x * 15 + 12] = width;
    output[id.x * 15 + 13] = height;
    output[id.x * 15 + 14] = previous;
}
