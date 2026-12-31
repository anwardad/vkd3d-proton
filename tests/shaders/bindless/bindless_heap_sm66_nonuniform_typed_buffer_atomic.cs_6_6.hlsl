[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint lane = id.x & 1;
    Buffer<uint> source = ResourceDescriptorHeap[NonUniformResourceIndex(11 + lane)];
    RWBuffer<uint> destination = ResourceDescriptorHeap[NonUniformResourceIndex(13 + lane)];
    InterlockedAdd(destination[id.x], source[0] + id.x);
}
