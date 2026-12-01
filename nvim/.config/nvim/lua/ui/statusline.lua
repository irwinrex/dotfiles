vim.opt.statusline = table.concat({
  "%#StatusLineAccent# %{toupper(mode())} ",
  "%#StatusLineAccent# %{&modified ? ' ●' : '  '} %f ",
  "%#StatusLine#%{&readonly ? '  ' : ''}",
  "%{%v:lua.vim.diagnostic.status()%}",
  "%=",
  "%#StatusLineMuted# %{v:lua.vim.ui.progress_status()} ",
  "%#StatusLineMuted# %y  %{&fileencoding !=# '' ? &fileencoding : &encoding} ",
  "%#StatusLineAccent# %l:%c  %p%% ",
})

vim.opt.showmode = false
