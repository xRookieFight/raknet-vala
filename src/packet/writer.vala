public class PacketWriter {
    private uint8[] data;
    private int position = 0;

    public PacketWriter(int size = 2048) {
        data = new uint8[size];
    }

    public void write_uint8(uint8 value) {
        data[position++] = value;
    }

    public void write_uint16(uint16 value) {
        data[position++] = (uint8) (value >> 8);
        data[position++] = (uint8) value;
    }

    public void write_uint64(uint64 value) {
        for (int i = 7; i >= 0; i--) {
            data[position++] = (uint8) (value >> (i * 8));
        }
    }

    public void write_bytes(uint8[] bytes) {
        foreach (uint8 byte in bytes) {
            data[position++] = byte;
        }
    }

    public void write_string(string value) {
        write_uint16((uint16) value.data.length);
        write_bytes(value.data);
    }

    public uint8[] finish() {
        return data[0:position];
    }
}