local g = vim.g
local o = vim.o
local cmd = vim.cmd
local opt = vim.opt

-- Map <leader> to space
g.mapleader = " "
g.maplocalleader = ";"

cmd "syntax on"
vim.api.nvim_command "filetype plugin indent on"

-- Set completeopt to have a better completion experience
o.completeopt = "menuone,noinsert,noselect"
-- Avoid showing message extra message when using completion
opt.shortmess:append { c = true }

-- scheme
opt.termguicolors = true
-- o.background = 'dark'

-- Do not save when switching buffers
-- o.hidden = true

-- Decrease update time
o.timeoutlen = 400
o.updatetime = 400

-- Number of screen lines to keep above and below the cursor
o.scrolloff = 8

-- Better editor UI
o.number = true
o.encoding = "utf-8"
o.numberwidth = 2
o.relativenumber = false
o.signcolumn = "yes"
o.cursorline = true
opt.guicursor = "i:block"

-- Better editing experience
o.conceallevel = 1
o.expandtab = true
o.smarttab = true
o.cindent = true
o.autoindent = true
o.wrap = true
-- o.textwidth = 300
o.tabstop = 4
o.shiftwidth = 4
o.softtabstop = -1 -- If negative, shiftwidth value is used
o.list = true
o.listchars = "trail:·,nbsp:◇,tab:  ,extends:▸,precedes:◂"
-- o.listchars = 'eol:¬,space:·,lead: ,trail:·,nbsp:◇,tab:→-,extends:▸,precedes:◂,multispace:···⬝,leadmultispace:│   ,'
-- o.formatoptions = 'qrn1'
o.errorbells = false

-- Makes neovim and host OS clipboard play nicely with each other
o.clipboard = "unnamedplus"

-- Case insensitive searching UNLESS /C or capital in search
o.ignorecase = true
o.smartcase = true

-- Undo and backup options
o.backup = false
o.writebackup = false
o.undofile = true
o.swapfile = false
-- o.backupdir = '/tmp/'
-- o.directory = '/tmp/'
-- o.undodir = '/tmp/'

-- Remember 50 items in commandline history
o.history = 50

-- Better buffer splitting
o.splitright = true
o.splitbelow = true

-- Enable autocompletion
--o.wildmode = "longest,list:longest,full"
o.wildmenu = true
o.wildmode = "longest,full"
o.wildoptions = "pum"
o.pumblend = 5
o.pumheight = 15
o.wildignorecase = true -- Ignore case when completing file names and directories

-- Preserve view while jumping
-- BUG This option causes an error!
-- o.jumpoptions = 'view'

-- BUG: this won't update the search count after pressing `n` or `N`
-- When running macros and regexes on a large file, lazy redraw tells neovim/vim not to draw the screen
-- o.lazyredraw = true

-- Better folds (don't fold by default), now it deals with autocmd
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldlevelstart = 99
opt.foldnestmax = 3
opt.foldminlines = 1
opt.fillchars = {
  vert = "▕", -- alternatives │
  stlnc = "",
  fold = " ",
  eob = " ", -- suppress ~ at EndOfBuffer
  diff = "╱", -- alternatives = ⣿ ░ ─
  msgsep = "‾",
  foldopen = "",
  foldsep = "│",
  foldclose = "",
}
opt.mouse = "a" --helps cluade scrolling the respon with mousewheel

opt.formatoptions:append "o" -- Auto-insert list marker after 'o' or 'O' in Normal mode

-- Fungsi untuk menyesuaikan cmdheight berdasarkan lebar terminal
local function adjust_cmdheight()
  local min_width = 70 -- Ubah angka ini sesuai batas "sempit" yang Anda mau
  if o.columns < min_width then
    opt.cmdheight = 2
  else
    opt.cmdheight = 1
  end
end

-- Jalankan saat Neovim baru dibuka dan setiap kali ukuran jendela berubah
vim.api.nvim_create_autocmd({ "VimEnter", "VimResized" }, {
  callback = adjust_cmdheight,
})
