#!/usr/bin/env sh

### /// ufw4alpine.sh // ConzZah // 2026-07-02 00:51 ///

## edit $PATH, so ufw can be found
PATH="$PATH:/usr/sbin:/sbin"

! command -v ufw >/dev/null && {
doas apk add ip6tables ufw 
doas ufw enable     # <-- enables firewall
doas rc-update add ufw # <-- adds init scripts
doas ufw default deny incoming # <-- deny all incoming traffic
doas ufw default allow outgoing # <-- allow all outgoing traffic
doas ufw limit SSH  # <-- open SSH port but protect against brute-force login attacks
doas ufw reload # <-- reload ufw when done
}
