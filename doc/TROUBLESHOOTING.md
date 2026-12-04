# Troubleshooting

## E21: modifiable is off

The current buffer does not allow modifications.

Check:

```vim
:set modifiable?
```

Enable modifications when appropriate:

```vim
:set modifiable
```

This can happen in special buffers such as NERDTree.

## Clipboard does not work

Check Vim features:

```bash
vim --version
```

Look for clipboard support.

If Vim was compiled without clipboard support, install:

For X11:

```bash
sudo apt install xclip
```

For Wayland:

```bash
sudo apt install wl-clipboard
```

## Plugins are not loaded

Open Vim and execute:

```vim
:PlugStatus
```

Install missing plugins:

```vim
:PlugInstall
```

Update plugins:

```vim
:PlugUpdate
```

## coc.nvim is not working

Check:

```vim
:CocInfo
```

Check Node.js:

```bash
node --version
npm --version
```

Restart Coc:

```vim
:CocRestart
```

## Vim configuration errors

Test the configuration:

```bash
vim -Nu NONE -n -es \
    -c 'source ~/.vimrc' \
    -c 'qa!'
```

Check the exit code:

```bash
echo $?
```

A result of 0 indicates successful loading.

## Check current buffer

```vim
:set filetype?
:set buftype?
:set modifiable?
:set readonly?
```

