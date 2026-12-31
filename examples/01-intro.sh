mkdir -p project/{src,node_modules}
seq 1 30000 > project/src/data.txt
cp /etc/services project/src/
head -c 300K /dev/urandom > project/node_modules/lib.bin

# create without extra things
tar -czf project.tar.gz --exclude=node_modules project
tar -tzf project.tar.gz

# compare the size
tar -cf plain.tar project/src
for tool in 'gzip -9' 'xz -6' 'zstd -10 -q'; do
  $tool -k -c plain.tar > "plain.${tool%% *}"
done
ls -lS plain.* | awk '{print $5, $9}'

# unpack into another folder
mkdir restored
tar -xf project.tar.gz -C restored --strip-components=1
find restored -type f

# is the archive whole?
gzip -t project.tar.gz && echo 'The archive is good'
truncate -s -100 project.tar.gz
gzip -t project.tar.gz || echo 'The archive is damaged'
