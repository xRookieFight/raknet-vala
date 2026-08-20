using GLib;

void main() {
    try {
        var socket = new Socket(
            SocketFamily.IPV4,
            SocketType.DATAGRAM,
            SocketProtocol.UDP
        );

        var address = new InetSocketAddress(
            new InetAddress.from_string("0.0.0.0"),
            19132
        );

        socket.bind(address, true);

        print("RakNet server started\n");

        var buffer = new uint8[2048];

        while (true) {
            SocketAddress? source;

            var length = socket.receive_from(out source, buffer);

            if (length <= 0 || source == null) {
                continue;
            }

            uint8[] packet_data = buffer[0:length];

            var packet = RakNetPacketFactory.create(packet_data[0]);

            if (packet == null) {
                print("Unknown packet: 0x%02x\n", packet_data[0]);
                continue;
            }

            try {
                packet.decode(packet_data);

                print("Received packet: 0x%02x\n", packet.id);

                handlePacket(socket, source, packet);
            } catch (Error e) {
                print("Failed to decode packet 0x%02x: %s\n", packet.id, e.message);
            }
        }
    } catch (Error e) {
        print("Error: %s\n", e.message);
    }
}

private void handlePacket(Socket socket, SocketAddress source, RakNetPacket packet) throws Error {
    if (packet is UnconnectedPing) {
        var ping = (UnconnectedPing) packet;

        var pong = (UnconnectedPong) RakNetPacketFactory.create(0x1c);

        pong.timestamp = ping.timestamp;
        pong.server_id = 1;
        pong.magic = ping.magic;
        pong.pong_data = "MCPE;raknet.vala;2168;1.26.44;0;20;13253860892328930865;Powered by Vala;Survival;1;19132;19133";

        var data = pong.encode();

        print("Pong size: %d\n", data.length);


        foreach (uint8 byte in data) {
            print("%02x ", byte);
        }

        var sent = socket.send_to(source, data);

        print("Pong sent: %ld bytes\n", sent);
    }
}