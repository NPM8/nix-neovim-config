local status_ok, companion = pcall(require, "codecompanion")
if not status_ok then
  print("‼ This plugin requires `codecompanion`")
  return
end

vim.env.CODECOMPANION_TOKEN_PATH = vim.fn.expand("~/.config")
companion.setup({
  interactions = {
    chat = {
      adapter = { name = "openai", model = "gpt-5" },
      slash_commands = {
        file = { opts = { provider = "telescope" } },
        buffer = { opts = { provider = "telescope" } },
      },
    },
    inline = { adapter = "copilot" },
    shared = {
      keymaps = {
        accept_change = { modes = { n = "ga" } },
        reject_change = { modes = { n = "gr" } },
      },
    },
  },
  display = {
    action_palette = {
      width = 95,
      height = 10,
      prompt = "Prompt ",
      provider = "telescope",
    },
    diff = { enabled = true },
  },
})

vim.cmd([[cab cc CodeCompanion]])
