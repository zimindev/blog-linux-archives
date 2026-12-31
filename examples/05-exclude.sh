tar -czf site.tar.gz --exclude='*.log' --exclude=.git --exclude=cache site
tar -czf site.tar.gz --exclude-vcs -X exclude.txt site
