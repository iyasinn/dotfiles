-- Clangd (C/C++) LSP configuration
local clangd_bin = 'clangd'
for _, path in ipairs({
  '/opt/homebrew/opt/llvm@20/bin/clangd',
  '/opt/homebrew/opt/llvm/bin/clangd',
}) do
  if vim.fn.executable(path) == 1 then
    clangd_bin = path
    break
  end
end

return {
  cmd = {
    clangd_bin,
    '--background-index',
    '--clang-tidy',
    '--header-insertion=iwyu',
    '--completion-style=detailed',
    '--function-arg-placeholders',
    '--fallback-style=llvm',
  },
}
