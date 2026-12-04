-- LaTeX: VimTeX compiles with latexmk (continuous, rebuilds on every save) and
-- shows the PDF in evince, which reloads by itself after each build.
-- \ll is all you need: the viewer opens on its own after the first build.
-- Needs TeX Live + latexmk: install.sh installs them (unless --no-tex).
--
--   \ll  start/stop continuous compile     \lv  open the PDF (evince)
--   \lb  open the PDF in the browser       \le  show errors/warnings
--   \lk  stop compiling                    \lc  delete aux files
--   \lt  table of contents                 \li  VimTeX info
return {
  "lervag/vimtex",
  -- master needs neovim >= 0.12.4; Gentoo still ships 0.11. Drop this once nvim is updated.
  version = vim.fn.has "nvim-0.12.4" == 1 and false or "v2.18",
  lazy = false, -- VimTeX's docs ask for this: it sets up its own filetype autocmds
  init = function()
    vim.g.tex_flavor = "latex" -- empty/new .tex files are LaTeX, not plain TeX
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_view_method = "general"
    -- evince on Linux; otherwise the system PDF viewer (Preview on macOS)
    vim.g.vimtex_view_general_viewer = vim.fn.executable "evince" == 1 and "evince"
      or (vim.fn.has "mac" == 1 and "open" or "xdg-open")
    -- don't pop the quickfix list open for warnings, only for real errors
    vim.g.vimtex_quickfix_open_on_warning = 0

    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "tex", "plaintex", "bib" },
      group = vim.api.nvim_create_augroup("TexKeys", { clear = true }),
      callback = function(ev)
        vim.keymap.set("n", "<localleader>lb", function()
          -- same lookup VimTeX's own viewers use
          local pdf = vim.fn.exists "*b:vimtex.compiler.get_file" == 1 and vim.fn.eval "b:vimtex.compiler.get_file('pdf')" or ""
          if pdf == "" or vim.fn.filereadable(pdf) == 0 then
            return vim.notify("No PDF yet, compile first (\\ll)", vim.log.levels.WARN)
          end
          if vim.fn.executable "firefox" == 1 then
            vim.system { "firefox", pdf }
          else
            vim.system { "open", "-a", "Firefox", pdf } -- macOS
          end
        end, { buffer = ev.buf, desc = "Open PDF in browser" })
        -- which-key group label for VimTeX's \l... maps
        local ok, wk = pcall(require, "which-key")
        if ok then
          wk.add { { "<localleader>l", group = "latex", buffer = ev.buf } }
        end
      end,
    })
  end,
}
