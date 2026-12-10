return {
    "jake-stewart/multicursor.nvim",
    config = function()
        local mc = require("multicursor-nvim")

        mc.setup()

        -- Add a cursor at the next matching word or selection.
        vim.keymap.set({ "n", "x" }, "<c-n>", function() mc.matchAddCursor(1) end)
        -- Skip the next matching word or selection.
        vim.keymap.set({ "n", "x" }, "q", function() mc.matchSkipCursor(1) end)

        -- Original mappings kept for comparison:
        -- vim.keymap.set({ "n", "v" }, "<c-n>", function() mc.addCursor("*") end)
        -- vim.keymap.set({ "n", "v" }, "q", function() mc.skipCursor("*") end)

        -- -- Delete the main cursor.
        -- vim.keymap.set({ "n", "v" }, "<leader>x", mc.deleteCursor)

        vim.keymap.set("n", "<esc>", function()
            if mc.hasCursors() then
                mc.clearCursors()
            else
                if vim.v.hlsearch == 1 then
                    vim.cmd("noh")
                end
                -- require("notify").dismiss({})
            end
        end)

        -- Append/insert for each line of visual selections.
        -- vim.keymap.set("v", "I", mc.insertVisual)
        -- vim.keymap.set("v", "A", mc.appendVisual)

        -- Customize how cursors look.
        vim.api.nvim_set_hl(0, "MultiCursorCursor", { link = "Cursor" })
        vim.api.nvim_set_hl(0, "MultiCursorVisual", { link = "Visual" })
        vim.api.nvim_set_hl(0, "MultiCursorDisabledCursor", { link = "Visual" })
        vim.api.nvim_set_hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
    end,
}
