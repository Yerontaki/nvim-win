return {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
        local mc = require("multicursor-nvim")
        mc.setup()

        local set = vim.keymap.set

        -- Ctrl+D: Επιλογή επόμενης ίδιας λέξης (Sublime style)
        set({"n", "x"}, "<C-d>", function() mc.matchAddCursor(1) end)

        -- Ctrl+Shift+D: Επιλογή προηγούμενης
        set({"n", "x"}, "<C-S-d>", function() mc.matchAddCursor(-1) end)

        -- Alt+K: Skip current occurrence
        set({"n", "x"}, "<M-k>", function() mc.matchSkipCursor(1) end)

        -- Alt+Click: Προσθήκη cursor με ποντίκι
        set("n", "<M-leftmouse>", mc.handleMouse)
        set("n", "<M-leftdrag>", mc.handleMouseDrag)
        set("n", "<M-leftrelease>", mc.handleMouseRelease)

        -- Up/Down: Προσθήκη cursor πάνω/κάτω
        set({"n", "x"}, "<up>", function() mc.lineAddCursor(-1) end)
        set({"n", "x"}, "<down>", function() mc.lineAddCursor(1) end)

        -- Ctrl+Q: Toggle cursors
        set({"n", "x"}, "<c-q>", mc.toggleCursor)

        -- ΣΗΜΑΝΤΙΚΟ: Keymap layer για όταν έχεις πολλαπλά cursors
        mc.addKeymapLayer(function(layerSet)
            -- Πλοήγηση μεταξύ cursors
            layerSet({"n", "x"}, "<left>", mc.prevCursor)
            layerSet({"n", "x"}, "<right>", mc.nextCursor)

            -- Διαγραφή cursor
            layerSet({"n", "x"}, "<leader>x", mc.deleteCursor)

            -- Esc: Clear cursors
            layerSet("n", "<esc>", function()
                if not mc.cursorsEnabled() then
                    mc.enableCursors()
                else
                    mc.clearCursors()
                end
            end)
        end)

        -- Highlighting
        local hl = vim.api.nvim_set_hl
        hl(0, "MultiCursorCursor", { reverse = true })
        hl(0, "MultiCursorVisual", { link = "Visual" })
        hl(0, "MultiCursorSign", { link = "SignColumn"})
        hl(0, "MultiCursorMatchPreview", { link = "Search" })
    end,
}
