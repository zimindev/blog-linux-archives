tar -czf site.tar.gz site     # gzip
tar -cJf site.tar.xz site     # xz
tar --zstd -cf site.tar.zst site
tar -caf site.tar.zst site    # -a chooses by the extension itself
