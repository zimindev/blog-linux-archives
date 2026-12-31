tar -cz private | gpg --symmetric --cipher-algo AES256 -o private.tar.gz.gpg
gpg -d private.tar.gz.gpg | tar -xz
