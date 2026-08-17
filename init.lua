-- configs
vim.opt.autocomplete = true
vim.opt.autoindent = true
vim.opt.autoread = true
vim.opt.autowriteall = true
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "both"
vim.opt.expandtab = true
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.mouse = "nv"
vim.opt.mousefocus = false
vim.opt.mousehide = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 5
vim.opt.shiftwidth = 4
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.showmode = true
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.smoothscroll = true
vim.opt.termguicolors = true
vim.opt.ttimeout = true
vim.opt.ttimeoutlen = 100
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:list"
vim.opt.wrap = false

vim.o.splitbelow = true
vim.o.splitright = true


-- clipboard
-- remember to install a provider so clipboard can works. check :h provider-clipboard
vim.api.nvim_set_option_value("clipboard", "unnamedplus", { scope = "global" })


-- diagnostic
vim.diagnostic.config({
    severity = {
        vim.diagnostic.severity.ERROR,
        vim.diagnostic.severity.WARN,
    },
    virtual_text = true,
    update_in_insert = false,
    severity_sort = true,
    --[[
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "Error",
            [vim.diagnostic.severity.WARN] = "Warn",
            ...
        }
    },
    --]]
    signs = true,
})
vim.diagnostic.enable(true)


-- custom keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set('n', '<esc>', function() vim.opt.hlsearch = false end)

vim.keymap.set('n', '<leader>o', 'o<esc>')
vim.keymap.set('n', '<leader>O', 'O<esc>')

-- move between splits
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- move lines
vim.keymap.set('n', '<M-j>', ':m +1<CR>', { silent = true })
vim.keymap.set('n', '<M-k>', ':m -2<CR>', { silent = true })
vim.keymap.set("v", "<M-j>", ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set("v", "<M-k>", ":m '<-2<CR>gv=gv", { silent = true })

-- LSP (install LSPs manually via package manager)
vim.lsp.config('Clangd', {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'h' }
})
vim.lsp.enable('Clangd')


-- colorscheme
-- using native nvim package manager
vim.pack.add({
    {
        src = "https://github.com/ellisonleao/gruvbox.nvim",
        name = "gruvbox"
    }
})

require("gruvbox").setup()
vim.o.background = "dark"
vim.cmd.colorscheme("gruvbox")


-- statusline
vim.opt.laststatus = 2
vim.opt.statusline = "%m%f %y%=%l/%L %c %p%%"
