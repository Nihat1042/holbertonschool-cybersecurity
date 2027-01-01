#!/bin/bash
cat > /usr/local/bin/audit-read-secret << 'EOF'
#!/bin/bash
/bin/cat /var/www/html/secret_config.php
EOF
chown root:root /usr/local/bin/audit-read-secret
chmod 755 /usr/local/bin/audit-read-secret
tmp=$(mktemp)
echo "$1 ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret \"\"" > "$tmp"
visudo -cf "$tmp" && install -m 440 "$tmp" /etc/sudoers.d/audit-read-secret
