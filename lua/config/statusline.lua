local M = {}

function M.fileencoding()
    local buf_opt = vim.bo[vim.api.nvim_get_current_buf()]
    local ret = buf_opt.fileencoding
    if buf_opt.bomb then
        ret = string.format("%s-bom", ret)
    end
    return ret
end

function M.git_status()
    local status = vim.fn.FugitiveHead(7)
    if vim.b.flog_status_summary then
        if string.match(vim.b.flog_status_summary, "%d+") then
            status = status .. "*"
        end
    end
    return status, false
end

function M.just_status()
    local just = package.loaded["just"]
    if not just then
        return ""
    end

    local status = just.status()
    if not status.running then
        return ""
    end

    -- The first argument may be an option or a variable assignment, not a recipe.
    local name = status.task
    if name:sub(1, 1) == "-" or name:find("[=%%%s]") then
        return string.format("Just %ds", status.elapsed)
    end
    return string.format("Just: %s %ds", name, status.elapsed)
end

function M.indent()
    local ret = ""

    if vim.bo.buftype == "terminal" then
        return ret
    end

    if vim.bo.expandtab then
        ret = "sw=" .. vim.bo.shiftwidth
    else
        ret = "ts=" .. vim.bo.tabstop
    end

    if vim.bo.textwidth ~= 80 and vim.bo.textwidth < 9999 then
        -- If textwidth is very high, we are in 'soft' wrapping mode, don't
        -- display textwidth.
        ret = ret .. " tw=" .. vim.bo.textwidth
    end

    return ret
end

function M.search()
    if vim.v.hlsearch == 1 then
        local ok, searchcount = pcall(vim.fn.searchcount)

        if ok and searchcount["total"] > 0 then
            return "["
                .. searchcount["current"]
                .. "/"
                .. searchcount["total"]
                .. "]"
        end
    end
    return ""
end

function M.macro_recording()
    local reg = vim.fn.reg_recording()

    if reg ~= "" then
        return "recording @" .. reg
    end

    return ""
end

return M
