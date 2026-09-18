-- CONFIGS
vim.opt.autoindent = true
vim.opt.autoread = true
vim.opt.autowrite = true
vim.opt.autowriteall = true
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = 'both'
vim.opt.expandtab = true
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.inccommand = 'split'
vim.opt.incsearch = true
vim.opt.list = true
vim.opt.listchars = { tab = '> ' }
vim.opt.mouse = 'nv'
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
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.termguicolors = true
vim.opt.ttimeout = true
vim.opt.ttimeoutlen = 100
vim.opt.wildmenu = true
vim.opt.wildmode = 'longest:list'
vim.opt.wrap = false


-- CLIPBOARD
-- remember to install a provider so clipboard can works. check :h provider-clipboard
-- vim.schedule(function() vim.opt.clipboard = 'unnamedplus" end)
vim.opt.clipboard = 'unnamedplus'


-- DIAGNOSTIC
vim.diagnostic.config({
    severity = {
        vim.diagnostic.severity.ERROR,
        vim.diagnostic.severity.WARN,
    },
    update_in_insert = false,
    virtual_text = {
        spacing = 2
    },
    severity_sort = true,
    --[[
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = 'Error',
            [vim.diagnostic.severity.WARN] = 'Warn',
            ...
        }
    },
    --]]
})
vim.diagnostic.enable(true)


-- CUSTOM KEYS
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('n', '<esc>', function() vim.opt.hlsearch = false end)

-- move between splits
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- move lines
vim.keymap.set('n', '<M-j>', ':m +1<CR>', { silent = true })
vim.keymap.set('n', '<M-k>', ':m -2<CR>', { silent = true })
vim.keymap.set('v', '<M-j>', ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set('v', '<M-k>', ":m '<-2<CR>gv=gv", { silent = true })

-- auto close html tags with tab
vim.keymap.set('i', '><Tab>', '><Esc>F<lyt>o</<C-r>"><Esc>O<Tab>')


-- AUTOCOMPLETE
vim.opt.autocomplete = true
--vim.opt.complete = ".^6,w^6,b^6,u^6,"
vim.opt.complete:append('o')
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }

-- LSP (INSTALL LSPs MANUALLY VIA PACKAGE MANAGER)
vim.pack.add({
    { name = "nvim-lspconfig", src = 'https://github.com/neovim/nvim-lspconfig' },
})
vim.lsp.enable('clangd')

vim.api.nvim_create_augroup("OnLSPAttach", { clear = true })
vim.api.nvim_create_autocmd('LspAttach', {
    group = "OnLSPAttach",
    callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        vim.lsp.completion.enable(true, client.id, args.buf, {
            autotrigger = true,
            convert = function(item)
                return { abbr = item.label }
            end
        })
    end,
})

local function tab_complete()
    if vim.fn.pumvisible() == 1 then
        return '<c-n>'
    end
    if vim.snippet.active({ direction = 1}) then
        return '<Cmd>lua vim.snippet.jump(1)<CR>'
    end
    return '<Tab>'
end

local function shift_tab_complete()
    if vim.fn.pumvisible() == 1 then
        return '<c-p>'
    end
    if vim.snippet.active({ direction = -1}) then
        return '<Cmd>lua vim.snippet.jump(-1)<CR>'
    end
    return '<S-Tab>'
end

vim.api.nvim_create_autocmd("LspAttach", {
    group = "OnLSPAttach",
    callback = function(args)
        local set = function(mode, rhs, lhs, opts) 
            if vim.tbl_isempty(opts) then opts = { buffer = args.buf, silent = true } end
            vim.keymap.set(mode, rhs, lhs, opts)
        end

        -- open/move in suggestion box
        set('i', '<c-space>', function() vim.lsp.completion.get() end, {})
        set('i', '<Tab>', tab_complete, { expr = true })
        set('i', '<S-Tab>', shift_tab_complete, { expr = true })

        set('n', 'gd', function() vim.lsp.buf.definition() end, {})
        set('n', 'gD', function() vim.lsp.buf.implementation() end, {})
        set('n', 'K', function() vim.lsp.buf.hover() end, {})
        set('n', '<leader>re', function() vim.lsp.buf.rename() end, {})
        set('n', '<leader>ca', function() vim.lsp.buf.code_action() end, {})
    end,
})


-- AUTOCOMMANDS
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = {'*.html', '*.css', ".json"},
    command = 'setlocal shiftwidth=2',
})

vim.api.nvim_create_autocmd("BufWinEnter", {
    pattern = { "*.txt" },
    callback = function()
        if vim.o.filetype == 'help' then vim.cmd.wincmd("L") end
    end,
    desc = "helpfiles in right split"
})

vim.api.nvim_create_autocmd({ "BufWritePre", "FileWritePre" }, {
    command = "call mkdir(expand('<afile>:p:h'), 'p')"
})

-- COLORSCHEME
-- using native nvim package manager
vim.pack.add({
    { name = 'gruvbox', src = 'https://github.com/ellisonleao/gruvbox.nvim' },
})

require('gruvbox').setup()
vim.opt.background = 'dark'
vim.cmd.colorscheme('gruvbox')


-- STATUSLINE
vim.opt.laststatus = 2
vim.opt.statusline = "%m%f %y%=%l/%L %c %p%%"

