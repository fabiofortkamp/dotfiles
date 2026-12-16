-- The lang.dotnet extra asks Mason for netcoredbg, but Mason's macOS asset
-- for it 404s, so every startup retried and failed the install. F# scripts
-- (dotnet fsi) don't need a debugger; drop it until upstream is fixed.
return {
  "mason-org/mason.nvim",
  opts = function(_, opts)
    opts.ensure_installed = vim.tbl_filter(function(tool)
      return tool ~= "netcoredbg"
    end, opts.ensure_installed or {})
  end,
}
