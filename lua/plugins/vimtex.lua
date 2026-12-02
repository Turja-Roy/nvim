return { -- Working with latex files
	"lervag/vimtex",
	init = function()
		vim.g.tex_flavor = "latex"
        vim.g.vimtex_compiler_latexmk_engines = {
            _ = "-lualatex"
        }
        -- vim.g.vimtex_compiler_latexmk = {
        --     engine = 'xelatex', -- options: pdflatex, xelatex, lualatex
        --     callback = 0,  -- Disable callback to prevent premature viewer open
        -- }
        vim.g.vimtex_view_method = "zathura"
        vim.g.vimtex_quickfix_mode = 0 -- still fills quickfix, never opens window
        -- Mirror compile errors from quickfix into inline diagnostics
        -- (warnings skipped: their log line numbers often point at the wrong file)
        local ns = vim.api.nvim_create_namespace("vimtex_compile")
        vim.api.nvim_create_autocmd("User", {
            pattern = { "VimtexEventCompileSuccess", "VimtexEventCompileFailed" },
            callback = function()
                vim.diagnostic.reset(ns)
                local by_buf = {}
                for _, d in ipairs(vim.diagnostic.fromqflist(vim.fn.getqflist())) do
                    if d.severity == vim.diagnostic.severity.ERROR then
                        by_buf[d.bufnr] = by_buf[d.bufnr] or {}
                        table.insert(by_buf[d.bufnr], d)
                    end
                end
                for buf, diags in pairs(by_buf) do
                    if vim.api.nvim_buf_is_valid(buf) then vim.diagnostic.set(ns, buf, diags) end
                end
            end,
        })
        vim.g.vimtex_matchparens_enabled = 0
        -- vim.g.vimtex_compiler_latexmk = {
        --     build_dir = '',
        --     continuous = 1,
        --     options = {
        --         '-verbose',
        --         '-file-line-error',
        --         '-synctex=1',
        --         '-interaction=nonstopmode',
        --     },
        -- }
        vim.g.vimtex_quickfix_ignore_filters = {
            'Underfull \\hbox',
            'Overfull \\hbox',
            'Package.*Warning',
        }
        vim.o.conceallevel = 1
        vim.cmd.syntax("enable")
        vim.api.nvim_create_autocmd("VimLeave", {
            pattern = "*.tex",
            callback = function()
                os.execute([[
                  find . -type f \( -name "*.aux" -o -name "*.log" -o -name "*.synctex.gz" \
                  -o -name "*.bbl" -o -name "*.blg" -o -name "*.fls" \
                  -o -name "*.fdb_latexmk" -o -name "*.out" \
                  -o -name "*.lof" -o -name "*.lot" \) -delete
                ]])
            end,
        })
    end,
    ft = "tex",
}
