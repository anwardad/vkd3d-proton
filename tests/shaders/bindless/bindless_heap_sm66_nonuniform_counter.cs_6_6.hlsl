cbuffer Cbuf : register(b0)
{
    uint descriptor_index;
    uint decrement;
};

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    RWStructuredBuffer<uint> Buf =
            ResourceDescriptorHeap[NonUniformResourceIndex(descriptor_index + (id.x & 1))];
    uint previous_value;

    if (decrement != 0)
    {
        uint value = Buf.DecrementCounter();
        InterlockedAdd(Buf[0], value, previous_value);
    }
    else
    {
        InterlockedAdd(Buf[0], 3u, previous_value);
        Buf.IncrementCounter();
    }
}
