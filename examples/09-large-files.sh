split -b 2G backup.tar.gz backup.part-
cat backup.part-* > backup.tar.gz
