tar -cz /var/www/shop | ssh backup.example.com 'cat > shop.tar.gz'
ssh server.example.com 'tar -cz /var/www/shop' | tar -xz -C ./copy
