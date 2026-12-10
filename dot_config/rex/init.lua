-- Rex config migrated from tmux, Herdr, Ghostty and iTerm2

-- cmd+k clears the terminal; the session picker moves to shift+cmd+k
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- Herdr (~/.config/herdr/config.toml)
-- alt+space starts every Herdr sequence; pass it through to programs
rex.bind("alt+space>alt+space", "pane.send_key", { key = "alt+space" })
rex.bind("alt+space>h", "pane.focus", { direction = "left" })
rex.bind("alt+space>j", "pane.focus", { direction = "down" })
rex.bind("alt+space>k", "pane.focus", { direction = "up" })
rex.bind("alt+space>l", "pane.focus", { direction = "right" })
rex.bind("alt+space>1", "client.tab.goto", { index = 1 })
rex.bind("alt+space>2", "client.tab.goto", { index = 2 })
rex.bind("alt+space>3", "client.tab.goto", { index = 3 })
rex.bind("alt+space>4", "client.tab.goto", { index = 4 })
rex.bind("alt+space>5", "client.tab.goto", { index = 5 })
rex.bind("alt+space>6", "client.tab.goto", { index = 6 })
rex.bind("alt+space>7", "client.tab.goto", { index = 7 })
rex.bind("alt+space>8", "client.tab.goto", { index = 8 })
rex.bind("alt+space>9", "client.tab.goto", { index = 9 })
rex.bind("alt+h", "client.tab.previous")
rex.bind("alt+l", "client.tab.next")
rex.bind("alt+k", "session.previous")
rex.bind("alt+j", "session.next")

-- ctrl+hjkl moves pane focus, like vim-tmux-navigator in tmux.conf.
-- If the pane runs vim, fzf or tmux, the key goes to it. vim moves between
-- its splits and runs `rex focus` at the edge (vim/plugin/rex_navigator.vim).
-- tmux moves between its own panes with the bindings in tmux.conf.

-- Same names as is_vim in tmux.conf: ^g?(view|l?n?vim?x?|fzf)(diff)?$
local function is_vim(name)
  name = name:lower():gsub("diff$", ""):gsub("^g", "")
  return name == "view" or name == "fzf" or name:match("^l?n?vim?x?$") ~= nil
end

local function wants_keys(name)
  return is_vim(name) or name:lower() == "tmux"
end

local function navigate(direction)
  return function(ctx)
    local info = rex.block.call("com.superlogical.terminal", "process",
      { block_id = ctx.block_id })
    local fg = info and info.foreground
    if fg and fg.name and wants_keys(fg.name) then
      return false -- send the key to the program
    end
    rex.session.focus_direction{ direction = direction, wrap = true }
    return true
  end
end

rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+j", navigate("down"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))
