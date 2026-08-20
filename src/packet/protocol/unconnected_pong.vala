public class UnconnectedPong : RakNetPacket {
    public override uint8 id {
        get {
            return 0x1c;
        }
    }

    public uint64 timestamp { get; set; }
    public uint64 server_id { get; set; }
    public uint8[] magic { get; set; }
    public string pong_data { get; set; }

    public override void decode(uint8[] data) throws Error {}

    public override uint8[] encode() throws Error {
        uint8[] pong_bytes = pong_data.data;
        uint16 pong_length = (uint16) pong_bytes.length;

        var data = new uint8[35 + pong_bytes.length];
        
        data[0] = id;

        for (int i = 0; i < 8; i++) {
            data[1 + i] = (uint8) (timestamp >> (56 - i * 8));
        }

        for (int i = 0; i < 8; i++) {
            data[9 + i] = (uint8) (server_id >> (56 - i * 8));
        }

        for (int i = 0; i < 16; i++) {
            data[17 + i] = magic[i];
        }

        data[33] = (uint8) (pong_length >> 8);
        data[34] = (uint8) pong_length;

        for (int i = 0; i < pong_bytes.length; i++) {
            data[35 + i] = pong_bytes[i];
        }

        return data;
    }
}