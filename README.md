# Linux Archives: tar, gzip, zstd and zip 📦

![Linux Archives: tar, gzip, zstd and zip](cover.png)

> Create and unpack archives in Linux: tar with gzip, xz and zstd, zip for Windows, looking inside, excluding files and splitting.

📖 Read on the blog: [blog.zimin.dev/linux-archives-tar-gzip-zstd-zip-commands](https://blog.zimin.dev/linux-archives-tar-gzip-zstd-zip-commands/)

▶️ Live demo: [zimindev.github.io/blog-linux-archives](https://zimindev.github.io/blog-linux-archives/)

Hi, friends! There is a joke that nobody remembers the options of `tar`. Let's remember them once and for all: **c**reate, e**x**tract, lis**t**, and **f** for the file name. The rest is details, and we will compare them live.

```bash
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
```

## tar does not compress

`tar` glues many files into one and remembers the rights, owners and links. Another program compresses. That is why the extension is double: `.tar.gz`.

```bash
tar -czf site.tar.gz site     # gzip
tar -cJf site.tar.xz site     # xz
tar --zstd -cf site.tar.zst site
tar -caf site.tar.zst site    # -a chooses by the extension itself
```

When unpacking you do not need to say what it is packed with: `tar -xf file` will guess.

## Which one to choose

- **gzip**: everywhere, on any system. The usual choice.
- **zstd**: much quicker and compresses better. For your own backups.
- **xz**: the smallest size, but slow. For something that is packed once and downloaded thousands of times.
- **zip**: for people with Windows and Mac.

Photos, videos and music are already compressed, the archive will not make them smaller.

## Look first

```bash
tar -tf unknown.tar.gz | head
```

It happens that there is no common folder inside, and a hundred files fall into your home. Unpack someone else's archives into an empty folder: `mkdir new && tar -xf unknown.tar.gz -C new`.

## Take out one file

```bash
tar -xf backup.tar.gz site/config.php
tar -xOf backup.tar.gz site/config.php | less   # only read
```

Write the path exactly as `-t` showed it.

## Exclude

```bash
tar -czf site.tar.gz --exclude='*.log' --exclude=.git --exclude=cache site
tar -czf site.tar.gz --exclude-vcs -X exclude.txt site
```

Put `--exclude` **before** the name of the folder.

## zip

```bash
zip -r site.zip site -x 'site/node_modules/*'
unzip -l site.zip
unzip site.zip -d folder
zip -e secret.zip file.txt     # an old and weak encryption
```

For real encryption use GPG:

```bash
tar -cz private | gpg --symmetric --cipher-algo AES256 -o private.tar.gz.gpg
gpg -d private.tar.gz.gpg | tar -xz
```

## Without a file in the middle

An archive can go straight to another computer. No space is needed on the first one:

```bash
tar -cz /var/www/shop | ssh backup.example.com 'cat > shop.tar.gz'
ssh server.example.com 'tar -cz /var/www/shop' | tar -xz -C ./copy
```

## Large files

```bash
split -b 2G backup.tar.gz backup.part-
cat backup.part-* > backup.tar.gz
```

## All processor cores

```bash
tar -I 'zstd -T0 -10' -cf backup.tar.zst /srv
tar -I pigz -cf backup.tar.gz /srv
```

## Check your backups

`gzip -t` says that the file is not damaged. But only a real unpacking somewhere on the side once a month says that everything needed is inside.

Read more: [the GNU tar manual](https://www.gnu.org/software/tar/manual/).

## Code examples

The demo is in `index.html`, `style.css` and `script.js`. It runs a real Linux in the browser with [v86](https://github.com/copy/v86) and the system from [blog-linux-playground](https://github.com/zimindev/blog-linux-playground). All snippets from the article as separate files:

- [01-intro.sh](examples/01-intro.sh)
- [02-tar-does-not-compress.sh](examples/02-tar-does-not-compress.sh)
- [03-look-first.sh](examples/03-look-first.sh)
- [04-take-out-one-file.sh](examples/04-take-out-one-file.sh)
- [05-exclude.sh](examples/05-exclude.sh)
- [06-zip.sh](examples/06-zip.sh)
- [07-zip.sh](examples/07-zip.sh)
- [08-without-a-file-in-the-middle.sh](examples/08-without-a-file-in-the-middle.sh)
- [09-large-files.sh](examples/09-large-files.sh)
- [10-all-processor-cores.sh](examples/10-all-processor-cores.sh)

---

Author: [Sasha Zimin](https://zimin.dev) · Blog: [blog.zimin.dev](https://blog.zimin.dev)
