local nvlsp = require("nvchad.configs.lspconfig")
local servers = { "clangd", "basedpyright", "neocmake" }

nvlsp.defaults()

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders",
    "--fallback-style=llvm",
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = {
    "compile_commands.json",
    ".clangd",
    ".clang-tidy",
    ".clang-format",
    "compile_flags.txt",
    "configure.ac",
    ".git",
  },
})

-- Neocmake configuration
vim.lsp.config("neocmake", {
  cmd = { "neocmakelsp", "stdio" },
  filetypes = { "cmake" },
  root_markers = { "CMakeLists.txt", ".git" },
  single_file_support = true,
  capabilities = nvlsp.capabilities,
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
})

vim.lsp.enable(servers)
