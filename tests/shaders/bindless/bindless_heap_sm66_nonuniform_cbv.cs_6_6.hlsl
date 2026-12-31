struct CbvData
{
    uint value;
};

[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    ConstantBuffer<CbvData> cb =
            ResourceDescriptorHeap[NonUniformResourceIndex(11 + (id.x & 3))];
    RWStructuredBuffer<uint> output = ResourceDescriptorHeap[10];
    output[id.x] = cb.value;
}
