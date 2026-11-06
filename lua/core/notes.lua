local TEMPLATE_DIR = vim.fn.stdpath("config") .. "/templates"
local NOTES_DIR = vim.fn.expand("~/Notes")

local function read_file(path)
    local f = io.open(path, "r")
    if not f then return nil end
    local content = f:read("*a")
    f:close()
    return content
end

local function substitute(template, vars)
    return template:gsub("{{(%w+)}}", function(key)
        return vars[key] or ""
    end)
end

local function load_template_body(kind)
    local path = TEMPLATE_DIR .. "/" .. kind .. ".md.tpl"
    local content = read_file(path)
    if content then return content end
    if kind ~= "default" then
        content = read_file(TEMPLATE_DIR .. "/default.md.tpl")
    end
    return content
end

vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = { NOTES_DIR .. "/*.md", NOTES_DIR .. "/**/*.md" },
    group = vim.api.nvim_create_augroup("NotesTemplates", { clear = true }),
    callback = function()
        local kind = vim.env.NOTE_KIND or "default"
        local template = load_template_body(kind)
        if not template then return end

        local filename = vim.fn.expand("%:t:r")
        local vars = {
            title = filename,
            date = os.date("%Y-%m-%d"),
            time = os.date("%H:%M"),
            datetime = os.date("%Y-%m-%d %H:%M"),
        }
        local content = substitute(template, vars)
        vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.split(content, "\n"))

        local _, e = content:find("---\n")
        if e then
            vim.api.nvim_win_set_cursor(0, { vim.fn.count(content, "\n") + 1, 0 })
        end
    end,
})
