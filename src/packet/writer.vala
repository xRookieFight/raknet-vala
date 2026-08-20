public class PacketWriter {
    private uint8[] data;
    private int position = 0;

    public PacketWriter(int size) {
        data = new uint8[size];
    }

    public void write_uint8(uint8 val) {
        data[position++] = val;
    }

    public void write_uint64_be(uint64 val) {
        for (int i = 7; i >= 0; i--) {
            data[position++] = (uint8) (val >> (i * 8));
        }
    }

    public void write_bytes(uint8[] val) {
        foreach(uint8 byte in val) {
            data[position++] = byte;
        }
    }

    public uint8[] finish() {
        return data[0:position];
    }
}