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

    public override void decode(uint8[] data) throws Error {
    }

    public override uint8[] encode() throws Error {
        var writer = new PacketWriter();

        writer.write_uint8(id);
        writer.write_uint64(timestamp);
        writer.write_uint64(server_id);
        writer.write_bytes(magic);
        writer.write_string(pong_data);

        return writer.finish();
    }
}