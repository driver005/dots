return {
  "dnlhc/glance.nvim",
  cmd = "Glance",
  opts = {},
  keys = {
    { "gL", "<cmd>Glance definitions<cr>", desc = "Peek Definition" },
    { "gR", "<cmd>Glance references<cr>", desc = "Peek References" },
    { "gY", "<cmd>Glance type_definitions<cr>", desc = "Peek Type Definition" },
    { "gM", "<cmd>Glance implementations<cr>", desc = "Peek Implementations" },
  },
}
