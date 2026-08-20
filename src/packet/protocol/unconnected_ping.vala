public class UnconnectedPing : RakNetPacket {
    public override uint8 id {
        get {
            return 0x01;
        }
    }

    public uint64 timestamp { get; private set; }
    public uint8[] magic { get; private set; }

    public override void decode(uint8[] data) throws Error {
        var reader = new PacketReader(data);

        reader.read_uint8();
        timestamp = reader.read_uint64();
        magic = reader.read_bytes(16);
    }

    public override uint8[] encode() throws Error {
        return {};
    }
}