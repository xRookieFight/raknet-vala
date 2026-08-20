project('raknet', 'vala', version: '0.1.0')

vala_files = run_command(
    'find',
    'src',
    '-type',
    'f',
    '-name',
    '*.vala',
    check: true
).stdout().strip().split('\n')

executable(
    'raknet',
    vala_files,
    dependencies: dependency('gio-2.0')
)