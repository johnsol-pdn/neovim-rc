-- === Авто-команды ===
-- == Настройки для типов файлов ==
-- Python
local python_augroup = vim.api.nvim_create_augroup("Python", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufEnter" },
    {
        pattern = "*.py",
        group = python_augroup,
        callback = function()
            vim.keymap.set("n", "<F5>", ":!python3 %<CR>")
        end
    })

-- Markdown
local markdown_augroup = vim.api.nvim_create_augroup("Markdown", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufEnter" },
    {
        pattern = "*.md",
        group = markdown_augroup,
        callback = function()
            vim.opt.wrap = true
            vim.opt.colorcolumn = "80"
            vim.opt.textwidth = 80
        end
    })

vim.api.nvim_create_autocmd(
    { "BufLeave" },
    {
        pattern = "*.md",
        group = markdown_augroup,
        callback = function()
            vim.opt.wrap = false
            vim.opt.colorcolumn = "0"
            vim.opt.textwidth = 0
        end
    })

-- Язык C
local c_augroup = vim.api.nvim_create_augroup("C", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufEnter" },
    {
        pattern = "*.c",
        group = c_augroup,
        callback = function()
            vim.keymap.set("n", "<F5>", ":make<CR>")
        end
    })

-- Bash
local bash_augroup = vim.api.nvim_create_augroup("Bash", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufEnter" },
    {
        pattern = "*.sh",
        group = bash_augroup,
        callback = function()
            vim.keymap.set("n", "<F5>", ":!bash %<CR>")
        end
    })

-- Nftables
local nftables_augroup = vim.api.nvim_create_augroup("Nftables", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufRead", "BufNewFile" },
    {
        pattern = { "nftables.conf", "*.nft", "*/etc/nftables/*" },
        group = nftables_augroup,
        callback = function()
            vim.opt.filetype = "nftables"
        end
    })

-- Log файлы
local log_augroup = vim.api.nvim_create_augroup("LogFiles", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufRead", "BufNewFile" },
    {
        pattern = "*.log",
        group = log_augroup,
        callback = function()
            vim.opt.filetype = "messages"
        end
    })

-- Для всех типов файлов
local readonly_augroup = vim.api.nvim_create_augroup("ReadOnly", { clear = true })

vim.api.nvim_create_autocmd(
    { "VimEnter" },
    {
        pattern = "*",
        group = readonly_augroup,
        callback = function()
            if vim.opt.ro:get() then
                vim.opt.number = false
                vim.opt.relativenumber = false
                vim.opt.spell = false
                vim.opt.cmdheight = 1
            end
        end
    })

local startup_augroup = vim.api.nvim_create_augroup("Startup", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufReadPost" },
    {
        pattern = "*",
        group = startup_augroup,
        callback = function()
            local ln = vim.fn.line("'\"")

            if (ln >= 1 and ln <= vim.fn.line("$"))
                    and vim.opt.filetype:get() ~= "commit"
                    and vim.fn.index({ "xxd", "gitrebase" }, vim.opt.filetype:get()) == -1 then
                vim.cmd("normal! g`\"")
            end
        end
    })
