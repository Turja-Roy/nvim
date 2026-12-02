return {
    'nvim-lualine/lualine.nvim',
    opts = {
        options = {
            icons_enabled = true,
            theme = 'auto', -- 'gruvbox', 'dracula'
            -- component_separators = '|',
            -- section_separators = '',
            section_separators = { left = '', right = '' },
            component_separators = { left = '', right = '' }
        },

        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diff' },
            lualine_c = { 'filename' },
            lualine_x = { 'encoding', 'fileformat', 'filetype' },
            -- lualine_y = { 'progress' },
            lualine_y = {
                function()
                    local curr = vim.fn.line('.')
                    local total = vim.fn.line('$')
                    return string.format('%d/%d', curr, total)
                end,
            },
            -- lualine_z = { 'location' },
            lualine_z = {
                function()
                    local curr_col = vim.fn.col('.')
                    -- Get the length of the current line to find the total columns
                    local total_col = vim.fn.col('$') - 1
                    return string.format('%d/%d', curr_col, total_col)
                end,
            },
        }
    }
}
