public abstract class RakNetPacket {
    public abstract uint8 id { get; }

    public abstract void decode(uint8[] data) throws Error;

    public abstract uint8[] encode() throws Error;
}