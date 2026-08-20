public class UnconnectedPing : RakNetPacket {
    public override uint8 id {
        get { return 0x01; }
    }

    public uint64 timestamp { get; private set; }
    public uint8[] magic { get; private set; }

    public override void decode(uint8[] data) throws Error {
        if (data.length < 25) { 
            throw new IOError.INVALID_DATA("Invalid unconnected ping data");
        }

        timestamp = 0;

        for (int i = 0; i < 8; i++) {
            timestamp = (timestamp << 8) | data[i + 1];
        }

        magic = data[9:25];
    }

    public override uint8[] encode() throws Error {
        return {};
    }
}