-- ===== Базовая конфигурация =====
vim.opt.encoding = "utf8"

-- Параметры сохранения позиции курсора в файлах
--   :<n> - сохранять историю команд в количестве <n> строк
--   % - сохранение списка буферов
--   h - не подсвечивать прошлый поиск при открытии файла
--   n - путь до ShaDa
vim.opt.shada = "'10,\"100,:20,%,h,n~/.viminfo"

-- Настройка переноса строк
vim.opt.wrap = false

vim.opt.smarttab = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

vim.opt.autoindent = true
vim.opt.smartindent = true

-- Перенос курсора в визуальном режиме на следующую/предыдущую строку при нажатии Backspace, Space, Left и Right
vim.opt.whichwrap = "b,s,<,>"

-- Отслеживание изменений в редактируемом файле вне редактора
vim.opt.autoread = true

-- Довольно удобная реализация поддержки русской раскладки (говорят официальная)
vim.opt.langmap = "ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz"

-- Читать первые и последние строки комментариев как настроечные в каждом файле
vim.opt.modeline = true

-- Стирать Backspace'ом отступы, начало строки и конец строчки
vim.opt.backspace = "indent,eol,start"


-- Линия вкладок
vim.opt.showtabline = 2
-- TODO: Переписать на Lua
vim.opt.tabline = "%!v:lua.require'justmyrc'.get_tab_line()"

-- Нумерация строк
-- Включает колонку нумерации строк
vim.opt.numberwidth = 4
-- Показывает относительные значения (от текущей строки)
vim.opt.relativenumber = true
-- Отображает номер у текущей строки в комбинации с относительной позицией при включенном relativenumber
vim.opt.number = true
-- Подсвечивает редактируемую строку
vim.opt.cursorline = true
-- При прокручивании страницы оставляет видимыми предыдущие/последующие строки (в количестве указанных)
vim.opt.scrolloff = 2

-- Поиск
-- Подсвечивание искомого текста
vim.opt.hlsearch = true
-- Направление поиска по нарастающей (от начала к концу)
vim.opt.incsearch = true

-- Вставка из primary и системного буфера обмена
vim.opt.clipboard:append("unnamedplus")

-- Окно подсказок команд
vim.opt.wildmenu = true
-- Игнорирование расширений в подсказках
vim.opt.wildignore = { '*.o', '*.obj', '*.pyc', '__pycache__' }

-- Не показывать режим (он отображается в кастомной строке статуса)
vim.opt.showmode = false

-- Режим отображения строки статуса (2 - всегда)
vim.opt.laststatus = 2

-- Определение содержания строки статуса
-- Начиная с версии 0.12.0 при назначении statusline пустой строки возвращается дефолтная настройка строки
vim.opt.statusline = "%#ModeNormalColor#"
vim.opt.statusline:append("%#StatusLineEditorMode# %{v:lua.require'justmyrc'.get_mode()} ")
vim.opt.statusline:append("%#StatusLineBranchName# %{v:lua.require'justmyrc'.get_branch_name()} ")
vim.opt.statusline:append("%#StatusLineFileFormat# %{&ff} ")
vim.opt.statusline:append("%#StatusLineReadOnlyFlag# %r ")
vim.opt.statusline:append("%#StatusLineEmpty# %= ")
vim.opt.statusline:append("%#StatusLineEncoding# %{&fileencoding?&fileencoding:&encoding} ")
vim.opt.statusline:append("%#StatusLineRuler# %v:%l (%p%%) ")
vim.opt.statusline:append("%#StatusLineFileType# %{&ft} ")

