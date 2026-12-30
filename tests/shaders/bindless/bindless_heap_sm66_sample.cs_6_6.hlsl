[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    RWStructuredBuffer<uint> output = ResourceDescriptorHeap[14];
    uint texture_index = 11 + (id.x & 1);
    uint sampler_index = id.x >> 1;
    Texture2D<float> texture = ResourceDescriptorHeap[NonUniformResourceIndex(texture_index)];
    Texture2D<float> depth_texture =
            ResourceDescriptorHeap[NonUniformResourceIndex(9 + (id.x & 1))];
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
    texture.GetDimensions(width, height);
    output[id.x * 14] = (uint)(value_level * 1000.0 + 0.5);
    output[id.x * 14 + 1] = (uint)(value_grad * 1000.0 + 0.5);
    output[id.x * 14 + 2] = (uint)(value_cmp_grad * 1000.0 + 0.5);
    output[id.x * 14 + 3] = (uint)(value_gather_cmp.x * 1000.0 + 0.5);
    output[id.x * 14 + 4] = (uint)(value_gather_cmp.y * 1000.0 + 0.5);
    output[id.x * 14 + 5] = (uint)(value_gather_cmp.z * 1000.0 + 0.5);
    output[id.x * 14 + 6] = (uint)(value_gather_cmp.w * 1000.0 + 0.5);
    output[id.x * 14 + 7] = (uint)(value_cmp * 1000.0 + 0.5);
    output[id.x * 14 + 8] = (uint)(value_cmp_level_zero * 1000.0 + 0.5);
    output[id.x * 14 + 9] = (uint)(value_cmp_level * 1000.0 + 0.5);
    output[id.x * 14 + 10] = (uint)(value_cmp_bias * 1000.0 + 0.5);
    output[id.x * 14 + 11] = (uint)(value_load * 1000.0 + 0.5);
    output[id.x * 14 + 12] = width;
    output[id.x * 14 + 13] = height;
}
