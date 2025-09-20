---------------------------------------------------
-- => AutoUpdates
---------------------------------------------------
--  Automatically updates the buffer of a file
--  when the file opened changes on disk
--
---------------------------------------------------
-- => Variables
---------------------------------------------------

local files_watched = {}





---------------------------------------------------
-- => Keymap functions
---------------------------------------------------

function watchFile()
    local winid = vim.fn.win_getid()
    local buffer vim.api.nvim_win_get_buf(0)
    print(buffer)
    table.insert(files_watched, buffer)
end

function updateWatchedFiles()

    --print(files_watched[1])
    for i, bufnr in ipairs(files_watched) do
        print(vim.api.nvim_buf_is_loaded(bufnr)) --then
        --    print(bufnr, "is loaded!")
        --end
    end


    -- If i want to do ONLY the last one 'watched'
    --buffer = vim.api.nvim_win_get_buf(file_watched[table.getn(file_watched)])
end

---------------------------------------------------
-- => AutoUpdates
---------------------------------------------------

-- Update watched file
vim.keymap.set("n", "<leader>r", function()
    updateWatchedFiles()
end)

-- pin files to Watch
vim.keymap.set("n", "<leader>wf", function()
    watchFile()
end)
