local keys = {
    { "<leader>rs", "<cmd>JustSelect<CR>", desc = "JustSelect" },
    { "<leader>rj", "<cmd>Just<CR>", desc = "Just" },
    { "<leader>rb", "<cmd>Just build<CR>", desc = "Just build" },
    { "<leader>rl", "<cmd>JustLast!<CR>", desc = "Just restart last task" },
    { "<leader>rh", "<cmd>JustHistory<CR>", desc = "Just task history" },
    { "<leader>ro", "<cmd>JustOutput<CR>", desc = "Just task output" },
    { "<leader>re", "<cmd>JustEdit<CR>", desc = "Just edit justfile" },
    { "<leader>rc", "<cmd>JustStop<CR>", desc = "Just stop task" },
}

if vim.fn.maparg("<leader>rr", "n") == "" then
    table.insert(keys, {
        "<leader>rr",
        function()
            local path = vim.api.nvim_buf_get_name(0)
            if vim.bo.buftype ~= "" or path == "" or vim.fn.isdirectory(path) == 1 then
                vim.notify("Just run requires a named file buffer", vim.log.levels.WARN)
                return
            end
            -- Modified new files are written by save_before_run.
            if not vim.bo.modified and vim.fn.filereadable(path) == 0 then
                vim.notify("File is not readable: " .. path, vim.log.levels.WARN)
                return
            end
            require("just.task").run_task({ fargs = { "run", path } })
        end,
        desc = "Just run file",
    })
end

return {
    "fcying/just.nvim",
    cmd = { "Just", "JustSelect", "JustLast", "JustHistory", "JustOutput", "JustEdit", "JustStop", "JustCreateTemplate" },
    keys = keys,
    dependencies = {
        "j-hui/fidget.nvim",     -- task progress (optional)
    },
    config = function()
        require("just").setup({
            save_before_run = "current",
            open_qf_on_error = false,
            open_qf_on_start = true,
            close_qf_on_success = false,
            post_run = function(ret)
                if Option.just_post_run then
                    return Option.just_post_run(ret)
                end
                return nil
            end,
            global_justfile = vim.g.config_dir .. "/etc/justfile",
            justfile_name = "justfile",
            justfile_template = [[
# https://just.systems
# Document public recipes, prefix private ones with _, and use arg for choices.
set unstable
set export
set default-script
set script-interpreter := ["bash", "-eu"]

_default: build

[arg("mode", pattern="debug|release", help="Build project")]
build mode="debug":
    echo "Building project ({{mode}})..."
]],
        })
    end
}
