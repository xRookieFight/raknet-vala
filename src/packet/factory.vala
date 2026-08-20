public class RakNetPacketFactory {
    public static RakNetPacket? create(uint8 id) {
        switch (id) {
            case 0x01:
                return new UnconnectedPing();
            case 0x1c:
                return new UnconnectedPong();
            case 0x05:
                return null; // OC Request 1
            case 0x06:
                return null; // OC Reply 1
            case 0x07:
                return null; // OC Request 2
            case 0x08:
                return null; // OC Reply 2
            default:
                return null;
        }
    }
}