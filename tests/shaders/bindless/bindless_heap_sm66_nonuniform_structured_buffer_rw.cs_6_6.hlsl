[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint lane = id.x & 1;
    StructuredBuffer<uint> source = ResourceDescriptorHeap[NonUniformResourceIndex(11 + lane)];
    RWStructuredBuffer<uint> destination = ResourceDescriptorHeap[NonUniformResourceIndex(13 + lane)];
    destination[id.x] = source[0] + id.x;
}
