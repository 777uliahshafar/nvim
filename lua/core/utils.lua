local utils = {}

local scopes = { o = vim.o, b = vim.bo, w = vim.wo }

function utils.opt(scope, key, value)
  scopes[scope][key] = value
  if scope ~= "o" then
    scopes["o"][key] = value
  end
end

function utils.map(mode, lhs, rhs, opts)
  local options = { noremap = true }
  if opts then
    options = vim.tbl_extend("force", options, opts)
  end
  vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

-- utils untuk membuka tab sebelah kanan (atau kiri jika di tab terakhir) menjadi vertical split
function utils.merge_adjacent_tab_vsplit()
  local current_tab = vim.api.nvim_get_current_tabpage()
  local tabs = vim.api.nvim_list_tabpages()

  if #tabs < 2 then
    vim.notify("Hanya ada 1 tab yang terbuka.", vim.log.levels.WARN)
    return
  end

  local current_idx
  for i, t in ipairs(tabs) do
    if t == current_tab then
      current_idx = i
      break
    end
  end

  local target_tab
  local split_cmd

  if tabs[current_idx - 1] then
    -- Prioritaskan tab di sebelah kiri -> buka split di sisi kiri
    target_tab = tabs[current_idx - 1]
    split_cmd = "leftabove vsplit"
  elseif tabs[current_idx + 1] then
    -- Fallback jika berada di Tab 1 -> buka split di sisi kanan
    target_tab = tabs[current_idx + 1]
    split_cmd = "rightbelow vsplit"
  end

  if target_tab then
    local target_win = vim.api.nvim_tabpage_get_win(target_tab)
    local target_buf = vim.api.nvim_win_get_buf(target_win)
    local target_cursor = vim.api.nvim_win_get_cursor(target_win)

    local orig_win = vim.api.nvim_get_current_win()
    local orig_cursor = vim.api.nvim_win_get_cursor(orig_win)

    vim.cmd(split_cmd)
    local new_win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_buf(new_win, target_buf)

    -- Pulihkan posisi kursor di buffer yang baru di-split (dari tab sebelah)
    pcall(vim.api.nvim_win_set_cursor, new_win, target_cursor)

    -- Kembalikan focus dan posisi kursor ke window asal
    vim.api.nvim_set_current_win(orig_win)
    pcall(vim.api.nvim_win_set_cursor, orig_win, orig_cursor)
  end
end

vim.api.nvim_create_user_command("Vt", utils.merge_adjacent_tab_vsplit, {
  desc = "Buka tab sebelah kiri/kanan sebagai vertical split sesuai posisinya",
})

function utils.clean_workspace()
  vim.cmd "tabonly!"

  local current_buf = vim.api.nvim_get_current_buf()
  local visible = {}
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    visible[vim.api.nvim_win_get_buf(win)] = true
  end

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) then
      local is_other_unnamed = (buf ~= current_buf)
        and (vim.api.nvim_buf_get_name(buf) == "")
        and (vim.bo[buf].buftype == "")

      -- Hapus jika tersembunyi di luar tab aktif, atau berupa [No Name] di split lain
      if not visible[buf] or is_other_unnamed then
        pcall(vim.api.nvim_buf_delete, buf, { force = true })
      end
    end
  end
end

return utils
