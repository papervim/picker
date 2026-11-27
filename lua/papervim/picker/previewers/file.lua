---@param path string
---@param filetype? string
---@return integer buf
return function(path, filetype)
  local buf = vim.fn.bufnr(path)
  if buf ~= -1 then return buf end
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_set_option_value("bufhidden", "wipe", { buf = buf })
  vim.api.nvim_buf_set_name(buf, path)

  if vim.uv.fs_stat(path).type == "file" then
    -- TODO: binary file
    pcall(vim.api.nvim_buf_set_lines, buf, 0, -1, false, vim.fn.readfile(path, nil, 1000))
    vim.api.nvim_set_option_value("modifiable", false, { buf = buf })

    local ft = filetype or vim.filetype.match { buf = buf }
    if ft then
      vim.api.nvim_set_option_value("filetype", ft, { buf = buf })
    end
  end

  return buf
end
