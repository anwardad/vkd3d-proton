[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    RWStructuredBuffer<uint> output = ResourceDescriptorHeap[14];
    uint texture_index = 11 + (id.x & 1);
    uint sampler_index = id.x >> 1;
    Texture2D<float> texture = ResourceDescriptorHeap[NonUniformResourceIndex(texture_index)];
    StructuredBuffer<uint> structured_srv =
            ResourceDescriptorHeap[NonUniformResourceIndex(id.x & 1)];
    Texture2D<float> depth_texture =
            ResourceDescriptorHeap[NonUniformResourceIndex(9 + (id.x & 1))];
    RWTexture2D<uint> uav_texture =
            ResourceDescriptorHeap[NonUniformResourceIndex(7 + (id.x & 1))];
    RWByteAddressBuffer raw_uav =
            ResourceDescriptorHeap[NonUniformResourceIndex(5 + (id.x & 1))];
    RWStructuredBuffer<uint> structured_uav =
            ResourceDescriptorHeap[NonUniformResourceIndex(3 + (id.x & 1))];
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
    uint raw_value = raw_uav.Load(0);
    uint raw_previous;
    uint structured_value = structured_uav[0];
    uint structured_previous;
    uint structured_compare_previous;
    uint structured_srv_value = structured_srv[0];
    uint structured_srv_offset_value = structured_srv[4 + id.x];
    raw_uav.Store(4 + id.x * 4, 500 + id.x);
    raw_uav.InterlockedAdd(32 + id.x * 4, 1, raw_previous);
    structured_uav[4 + id.x] = 600 + id.x;
    InterlockedAdd(structured_uav[8 + id.x], 1, structured_previous);
    InterlockedCompareExchange(structured_uav[12], 20, 800 + id.x, structured_compare_previous);
    uav_texture[uint2(id.x, 0)] = 40 + id.x;
    InterlockedAdd(uav_texture[uint2(id.x + 4, 0)], 1, previous);
    output[id.x * 22] = (uint)(value_level * 1000.0 + 0.5);
    output[id.x * 22 + 1] = (uint)(value_grad * 1000.0 + 0.5);
    output[id.x * 22 + 2] = (uint)(value_cmp_grad * 1000.0 + 0.5);
    output[id.x * 22 + 3] = (uint)(value_gather_cmp.x * 1000.0 + 0.5);
    output[id.x * 22 + 4] = (uint)(value_gather_cmp.y * 1000.0 + 0.5);
    output[id.x * 22 + 5] = (uint)(value_gather_cmp.z * 1000.0 + 0.5);
    output[id.x * 22 + 6] = (uint)(value_gather_cmp.w * 1000.0 + 0.5);
    output[id.x * 22 + 7] = (uint)(value_cmp * 1000.0 + 0.5);
    output[id.x * 22 + 8] = (uint)(value_cmp_level_zero * 1000.0 + 0.5);
    output[id.x * 22 + 9] = (uint)(value_cmp_level * 1000.0 + 0.5);
    output[id.x * 22 + 10] = (uint)(value_cmp_bias * 1000.0 + 0.5);
    output[id.x * 22 + 11] = (uint)(value_load * 1000.0 + 0.5);
    output[id.x * 22 + 12] = width;
    output[id.x * 22 + 13] = height;
    output[id.x * 22 + 14] = previous;
    output[id.x * 22 + 15] = raw_value;
    output[id.x * 22 + 16] = raw_previous;
    output[id.x * 22 + 17] = structured_value;
    output[id.x * 22 + 18] = structured_previous;
    output[id.x * 22 + 19] = structured_srv_value;
    output[id.x * 22 + 20] = structured_srv_offset_value;
    output[id.x * 22 + 21] = structured_compare_previous;
}
