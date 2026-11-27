local cc = require("codecompanion")

cc.setup({
    interactions = {
        chat = {
            adapter = {
                name = "openai",
                model = "gpt-6.2-sol",
            },
            tools = {
                opts = {
                    default_tools = { "agent" },
                },
            },
        },

        inline = {
            adapter = {
                name = "openai",
                model = "gpt-6.2-sol",
            },
        },
    },

    display = {
        chat = {
            window = {
                layout = "vertical",
                width = 0.35,
            },
        },
    },

    opts = {
        log_level = "ERROR",
    },
})

-- Keymaps
local map = vim.keymap.set

map({ "n", "v" }, "<leader>at",
    "<cmd>CodeCompanionChat Toggle<CR>",
    { desc = "AI: Toggle chat" }
)

map({ "n", "v" }, "<leader>aa",
    "<cmd>CodeCompanionActions<CR>",
    { desc = "AI: Actions" }
)

map("v", "<leader>ai",
    "<cmd>CodeCompanionChat Add<CR>",
    { desc = "AI: Add selection" }
)

map({ "n", "v" }, "<leader>ae",
    ":CodeCompanion ",
    { desc = "AI: Edit code" }
)

map("n", "<leader>ar",
    "<cmd>CodeCompanionCodeReview<CR>",
    { desc = "AI: Review changes" }
)
