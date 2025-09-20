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
-- => AutoCmd's
---------------------------------------------------

vim.api.nvim_create_autocmd('FileChangedShellPost', {
    group = vim.api.nvim_create_augroup('custom-autoscrol', {
        clear = true
    }),

    callback = function()
        vim.cmd("normal G")
    end
})

---------------------------------------------------
-- => Keymap functions
---------------------------------------------------

function watchFile()
    --local winid = vim.fn.win_getid()
    local buffer = vim.api.nvim_win_get_buf(0)

    -- Inserts both key and value as buffer
    table.insert(files_watched, buffer, buffer)

    print("watching buffer:", buffer)
end

function dropFile()
    local buffer = vim.api.nvim_win_get_buf(0)

    if files_watched[buffer] then
        files_watched[buffer] = nil
        print("remove buffer", buffer)
    end
end

function updateWatchedFiles()

    local working_win = vim.api.nvim_get_current_win()

    --print(files_watched[1])
    for i, bufnr in pairs(files_watched) do
        if vim.api.nvim_buf_is_loaded(bufnr) then
            -- Temporarally change buffer to update it
            winid = vim.fn.bufwinid(bufnr)
            vim.api.nvim_set_current_win(winid)
            
            -- Updates file and scrols down
            vim.cmd("checktime")
            
            vim.api.nvim_set_current_win(working_win)
            print("Check-timed buffer:", bufnr)
        else
            files_watched[buffer] = nil
        end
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

vim.keymap.set("n", "<leader>df", function()
    dropFile()
end)

