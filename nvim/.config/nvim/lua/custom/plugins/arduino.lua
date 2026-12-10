return {
  -- 'stevearc/vim-arduino',
  'sbatin/platformio.nvim',
  dependencies = { 'numToStr/FTerm.nvim' },
  -- Upstream find_platformio_ini() walks `:h` up until dir == '/'. On an oil://
  -- buffer `:h` ends in 'oil:' -> '.' -> '.' and never reaches '/', so
  -- `nvim ~` / `nvim /` hung at 100% CPU (its plugin/ file runs load_envs() on load).
  -- Load only from a real C/C++/ini buffer, and replace the search for later calls.
  ft = { 'c', 'cpp', 'dosini' },
  config = function()
    require('platformio.core').find_platformio_ini = function()
      local name = vim.api.nvim_buf_get_name(0)
      if name == '' or name:match '^%a[%w+.-]*://' then return nil end
      return vim.fs.find('platformio.ini', { upward = true, path = vim.fs.dirname(name) })[1]
    end
  end,
}
