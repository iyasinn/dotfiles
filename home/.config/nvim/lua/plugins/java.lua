return {
  "mfussenegger/nvim-jdtls",
  opts = function(_, opts)
    -- Run Eclipse on a newer JDK while Gradle uses the project's Java 21.
    local java = "/opt/homebrew/opt/openjdk/bin/java"
    if vim.fn.executable(java) == 1 then
      table.insert(opts.cmd, "--java-executable=" .. java)
    end
    local jdk21 = "/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"
    if vim.fn.executable(jdk21 .. "/bin/java") == 1 then
      opts.settings.java.import = { gradle = { java = { home = jdk21 } } }
    end
  end,
}
