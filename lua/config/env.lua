-- .env 読み込み（Windows BOM/CRLF対策入り）
local env_file = vim.fn.stdpath("config") .. "/.env"
local f = io.open(env_file, "r")
if f then
  for line in f:lines() do
    line = line:gsub("\r", "")             -- CRLF対策
    line = line:gsub("^\239\187\191", "")  -- BOM除去

    if not line:match("^%s*#") and line:match("=") then
      local key, value = line:match("^%s*([^=]+)%s*=%s*(.-)%s*$")
      if key and value then
        key = key:gsub("^%s+", ""):gsub("%s+$", "")
        value = value:gsub("^%s+", ""):gsub("%s+$", "")
        vim.env[key] = value
      end
    end
  end
  f:close()
end

