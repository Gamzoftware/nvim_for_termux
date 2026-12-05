local M = {}

-- Actualizar información del cursor en el footer
local function update_footer(win)
    if not vim.api.nvim_win_is_valid(win) then
        return
    end

    local line, _ = unpack(vim.api.nvim_win_get_cursor(win))

    local col = vim.api.nvim_win_call(win, function()
        return vim.fn.virtcol('.')
    end)

    vim.api.nvim_win_set_config(win, {
        footer = string.format(
            ' q [Cerrar]  |  Ln %d, Col %d ',
            line,
            col
        ),
        footer_pos = 'center',
    })
end

local function update_title(win, buf, filename)
    if not vim.api.nvim_win_is_valid(win) then
        return
    end

    local is_modified = vim.bo[buf].modified
    local suffix = is_modified and '[+] ' or ''
    vim.api.nvim_win_set_config(win, {
        title = '~' .. filename:sub(#vim.env.HOME + 1) .. suffix,
        title_pos = 'center',
    })
end

local function highlight_cursor(win)
    if not vim.api.nvim_win_is_valid(win) then
        return
    end

    local curr_pos = vim.api.nvim_win_get_cursor(win)
    vim.cmd("normal! *")
    vim.api.nvim_win_set_cursor(win, curr_pos)
end

local function setup_keymaps(win, buf)
    -- Cerrar diálogo
    vim.keymap.set('n', 'q', function()

        if vim.bo[buf].modified then
            vim.notify(
                'El documento tiene cambios pendientes por guardar',
                vim.log.levels.WARN
            )
            return
        end

        if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_close(win, false)
            vim.cmd("nohlsearch")
        end

    end, {
        buffer = buf,
        desc = 'Close dialog',
    })
end

M.open_file = function(filename, line, col, opts)
    opts = opts or {}

    -- Obtener o crear buffer
    local buf = vim.fn.bufadd(filename)
    vim.fn.bufload(buf)

    -- Dimensiones
    local width = opts.width or math.floor(vim.o.columns * 0.75)
    local height = opts.height or math.floor(vim.o.lines * 0.70)

    -- Posición centrada
    local row = math.floor((vim.o.lines - height) / 2)
    local column = math.floor((vim.o.columns - width) / 2)

    -- Crear ventana
    local win = vim.api.nvim_open_win(buf, true, {
        relative = 'editor',
        width = width,
        height = height,
        row = row,
        col = column,
        style = 'minimal',
        border = opts.border or 'rounded',
        title = '~' .. filename:sub(#vim.env.HOME + 1),
        title_pos = 'center',
        footer = ' q [Cerrar]  |  Ln ' .. line .. ', Col ' .. col,
        footer_pos = 'center',
    })

    -- Centrar línea
    vim.api.nvim_win_call(win, function()
        vim.cmd('normal! zz')
    end)

    -- Grupo para autocomandos
    local group = vim.api.nvim_create_augroup(
        'Dialog_' .. win,
        { clear = true }
    )
    -- Actualizar footer al mover el cursor
    vim.api.nvim_create_autocmd(
        { 'CursorMoved', 'CursorMovedI' },
        {
            group = group,
            buffer = buf,
            callback = function()
                if vim.api.nvim_get_current_win() == win then
                    update_footer(win)
                end
            end,
        }
    )
    -- Actualizar título al modificar el buffer
    vim.api.nvim_create_autocmd(
        { 'TextChanged', 'TextChangedI', 'BufWritePost' },
        {
            group = group,
            buffer = buf,
            callback = function()
                if vim.api.nvim_get_current_win() == win then
                    update_title(win, buf, filename)
                end
            end,
        }
    )
    -- Acciones al iniciar la ventana
    vim.schedule(function()
        if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_call(win, function()
                setup_keymaps(win, buf)
                -- Mover cursor a la posición deseada
                vim.api.nvim_win_set_cursor(win,{
                    line,
                    col -1
                })
                -- Resaltar la  palabra de la línea actua
                highlight_cursor(win)
            end)
        end
    end)

    return win
end

return M
