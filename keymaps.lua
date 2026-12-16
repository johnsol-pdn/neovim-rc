-- === Горячие клавиши ===
-- Отключение подсветки поиска по нажатию Space в нормальном режиме
vim.keymap.set("n", "<Space>", function()
    vim.opt.hlsearch = false
end)

-- Удобный бинд, чтобы каждый раз не тянуться до Esc в режиме вставки
vim.keymap.set("i", "jk", "<Esc>")
