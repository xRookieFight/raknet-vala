project('raknet', 'vala', version: '0.1.0')

dependencies = [
    dependency('gio-2.0')
]

executable(
    'raknet',
    [
        'src/main.vala',
        'src/packet/packet.vala',
        'src/packet/writer.vala',
        'src/packet/reader.vala',
        'src/packet/factory.vala',
        'src/packet/protocol/unconnected_ping.vala',
        'src/packet/protocol/unconnected_pong.vala'
    ],
    dependencies: dependencies
)