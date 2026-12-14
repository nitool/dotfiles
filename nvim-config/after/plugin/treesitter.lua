vim.api.nvim_create_autocmd("FileType", {
    pattern = "php",
    callback = function(args)
        vim.treesitter.start(args.buf)
        vim.treesitter.get_parser(args.buf):parse()
    end,
})
