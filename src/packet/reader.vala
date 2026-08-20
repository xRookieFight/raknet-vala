public class PacketReader {
    private uint8[] data;
    private int position = 0;

    public PacketReader(uint8[] data) {
        this.data = data;
    }

    public uint8 read_uint8() {
        return data[position++];
    }

    public uint64 read_uint64() {
        uint64 value = 0;

        for (int i = 0; i < 8; i++) {
            value = (value << 8) | data[position++];
        }

        return value;
    }

    public uint8[] read_bytes(int length) {
        var result = data[position:position + length];
        position += length;
        return result;
    }
}