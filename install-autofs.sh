#!/usr/bin/bash

if [[ "$(ps -o command= -p $$)" =~ zsh ]] ; then
    # cf. https://stackoverflow.com/questions/3199893/howto-detect-bash-from-shell-script.
    #
    # DIR="$(builtin cd -q "$(dirname "${(%):-%N}")" > /dev/null && pwd)" will
    # not work in a subshell because of `builtin cd`.
    # Another solution (${0:a:h}) will not work in a subshell either because of `:h`.
    # Cf. https://blog.pixelastic.com/2023/03/20/current-script-folder-zsh/.
    # With dirname instead it seems to work.
    DIR="$(dirname "${0:a}")"
else
    DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
fi

sudo install -m 644 "$DIR/etc/auto.master.d/nas.autofs" /etc/auto.master.d/nas.autofs
sudo install -m 644 "$DIR/etc/auto.nas" /etc/auto.nas
sudo systemctl restart autofs

