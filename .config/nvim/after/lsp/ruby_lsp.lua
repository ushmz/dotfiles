-- Prefer the ruby-lsp pinned in the project's Gemfile.lock so it runs on the
-- project's Ruby. Mason's ruby-lsp has the Ruby it was installed with baked
-- into its shebang, which breaks with Bundler::RubyVersionMismatch whenever a
-- project moves to a different Ruby. Fall back to it only for projects that
-- don't bundle ruby-lsp.

---@param root string?
---@return boolean
local function bundled(root)
  if not root then
    return false
  end
  local lock = root .. "/Gemfile.lock"
  if vim.fn.filereadable(lock) == 0 then
    return false
  end
  for _, line in ipairs(vim.fn.readfile(lock)) do
    if line:match("^    ruby%-lsp ") then
      return true
    end
  end
  return false
end

---@type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = bundled(config.root_dir) and { "bundle", "exec", "ruby-lsp" } or { "ruby-lsp" }
    return vim.lsp.rpc.start(cmd, dispatchers, { cwd = config.root_dir })
  end,
}
