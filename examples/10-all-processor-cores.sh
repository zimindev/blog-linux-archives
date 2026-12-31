tar -I 'zstd -T0 -10' -cf backup.tar.zst /srv
tar -I pigz -cf backup.tar.gz /srv
