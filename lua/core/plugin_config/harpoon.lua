local harpoon = require "harpoon"

-- =========================================================
-- HARPOON V2
-- GLOBAL LIST
-- =========================================================

harpoon:setup {
  settings = {
    -- Semua project / folder / drive menggunakan list yang sama
    key = function()
      return "global"
    end,

    save_on_change = true,
    save_on_toggle = false,
    sync_on_ui_close = false,

    enter_on_sendcmd = false,
    tmux_autoclose_windows = false,

    excluded_filetypes = {
      "harpoon",
    },

    mark_branch = false,
    tabline = false,
    tabline_prefix = "   ",
    tabline_suffix = "   ",
  },

  default = {

    -- =====================================================
    -- CREATE LIST ITEM
    -- =====================================================

    create_list_item = function(config, name)
      name = name or vim.api.nvim_buf_get_name(vim.api.nvim_get_current_buf())

      -- Selalu simpan absolute path
      name = vim.fn.fnamemodify(name, ":p")

      local bufnr = vim.fn.bufnr(name, false)
      local pos = { 1, 0 }

      if bufnr ~= -1 then
        pos = vim.api.nvim_win_get_cursor(0)
      end

      return {
        value = name,

        context = {
          row = pos[1],
          col = pos[2],
        },
      }
    end,

    -- =====================================================
    -- SELECT / OPEN FILE
    -- =====================================================

    select = function(list_item, list, options)
      local path = list_item.value

      -- Buka file secara langsung.
      -- fnameescape aman untuk path Windows.
      vim.cmd("silent keepjumps edit " .. vim.fn.fnameescape(path))

      -- Kembalikan posisi cursor
      if list_item.context then
        pcall(vim.api.nvim_win_set_cursor, 0, {
          list_item.context.row or 1,
          list_item.context.col or 0,
        })
      end
    end,

    -- Simpan posisi kursor buffer yang ditinggalkan ke list Harpoon
    BufLeave = function(evt, list)
      local buf = evt.buf
      if not buf or not vim.api.nvim_buf_is_valid(buf) then
        return
      end

      local name = vim.api.nvim_buf_get_name(buf)
      if name == "" then
        return
      end

      local function norm(p)
        p = vim.fn.fnamemodify(p, ":p"):gsub("\\", "/")
        if vim.fn.has "win32" == 1 then
          p = p:lower()
        end
        return p
      end

      local target = norm(name)
      local win = vim.fn.bufwinid(buf)
      if win == -1 then
        return
      end

      local pos = vim.api.nvim_win_get_cursor(win)
      for _, item in ipairs(list.items) do
        if item and item.value and norm(item.value) == target then
          item.context = item.context or {}
          item.context.row = pos[1]
          item.context.col = pos[2]
          break
        end
      end
    end,
  },
} -- end setup harpoon

-- =========================================================
-- highlight the current active buffer
-- =========================================================
local harpoon_extensions = require "harpoon.extensions"
harpoon:extend(harpoon_extensions.builtins.highlight_current_file())

-- =========================================================
-- PREVIOUS / NEXT
-- =========================================================

vim.keymap.set("n", "<leader>h", function()
  harpoon:list():prev {
    ui_nav_wrap = true,
  }
end, {
  desc = "harpoon prev",
})

vim.keymap.set("n", "<leader>l", function()
  harpoon:list():next {
    ui_nav_wrap = true,
  }
end, {
  desc = "harpoon next",
})

-- =========================================================
-- ADD / DELETE
-- =========================================================

vim.keymap.set("n", "<leader>sa", function()
  harpoon:list():add()
end, {
  desc = "Add file (harpoon)",
})

vim.keymap.set("n", "<leader>sd", function()
  harpoon:list():remove()
end, {
  desc = "Remove mark (harpoon)",
})

-- =========================================================
-- HARPOON BUILT-IN MENU
-- =========================================================

vim.keymap.set("n", "<leader><localleader>", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, {
  desc = "Menu (Harpoon)",
})
