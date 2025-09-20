# GPG key signing with NVIM

as described in this [article](https://sbulav.github.io/vim/neovim-signing-git-commits/)
You will need to do some changes to `~/.gnupg/gpg-agent.conf`

```
allow-loopback-pinentry
```

and to your `~/.gnupg/gpg-agent.conf`

```
use-agent
pinentry-mode loopback
```

This should make signing of git-commits in NeoVim possible
But also makes the *'quality'* of the gpg password pinentry *'inferiour'*

