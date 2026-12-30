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
    output[id.x * 3] = (uint)(value_level * 1000.0 + 0.5);
    output[id.x * 3 + 1] = (uint)(value_grad * 1000.0 + 0.5);
    output[id.x * 3 + 2] = (uint)(value_cmp_grad * 1000.0 + 0.5);
}
