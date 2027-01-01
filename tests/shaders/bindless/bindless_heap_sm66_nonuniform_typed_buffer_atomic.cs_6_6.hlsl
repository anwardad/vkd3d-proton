[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint lane = id.x & 1;
    Buffer<uint> source = ResourceDescriptorHeap[NonUniformResourceIndex(11 + lane)];
    RWBuffer<uint> destination = ResourceDescriptorHeap[NonUniformResourceIndex(13 + lane)];
    uint value = source[0] + id.x;
    InterlockedAdd(destination[id.x], value);

    uint previous;
    InterlockedCompareExchange(destination[id.x], value, value + 7, previous);

    /* A mismatched comparison must leave the value written by the first
     * compare-exchange untouched. */
    uint rejected_previous;
    InterlockedCompareExchange(destination[id.x], value, value + 13, rejected_previous);
}
