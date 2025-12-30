# Neovim config for entering 2026

Dec 30, 2025. After using Omarchy's lazyvim-like bloated full of autocompletion and not liking it.

## Intro 

I got a new computer for christmas, and I wanted to try Omarchy on it.

Overall it's a good distro for having a hyprland based system that is plug and play, with good defaults its more than ok for getting things done quickly without messing too much with configs, but the nvim config that comes with it although having things like treesitter that can be trick to configure and that is arguably good, comes with just too much autocompletion, something that I am not used too, and it feels like some basic vim shortcuts, like 's' for substitution dont work as expected.

Editing a markdown like this one is specially painful on  DHH's nvim, I guess he is using Typora instead, it is not possible, entering a backticks for code for example is stupid,it tries to render stuff in the editor and match open/close symbols, super annoying. And the already mentioned crazy unexpected behavior of the letter s, I to this moment dont know what it does that is not entering edit mode substituting the selection... I am unable to use this lazyvim... really.

So instead of trying to strip that out top to bottom, I decided to have a different alias for my nvim, made bottom up, yet again, and gradually get to a better experience starting from scratch. The other aspects of my system like window manager, shortcuts for desktop environment, menus and etc I dont mind just borrowing the decisions from  DHH, but my vim... well, my vim config I care and want to make it mine. A rubyist wont know what's really good for a text based editor, I know better than him :)

## Separate alias for launching this particular nvim

After having a clone of this repo on a directory, replace the "repo_dir" part on the command bellow, and "nv" for whatever command you want for the alternative nvim:

```
alias nv="nvim -u /path/to/this_repo"

```

