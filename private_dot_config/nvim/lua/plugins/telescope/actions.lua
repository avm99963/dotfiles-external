local action_state = require'telescope.actions.state'
local helpers = require'plugins.telescope.helpers'

local actions = {}

local default_add_flag_opts = {
  quote_char = '"',
  flags = "",
  prepend = true,
}

actions.add_flags = function(opts)
  opts = opts or {}
  opts = vim.tbl_extend("force", default_add_flag_opts, opts)

  return function(prompt_bufnr)
    local picker = action_state.get_current_picker(prompt_bufnr)

    local prompt = vim.trim(picker:_get_prompt())
    if prompt ~= "" and not helpers.has_been_quoted(prompt) then
      prompt = helpers.quote(prompt, opts.quote_char)
    end

    if prompt == "" then
      prompt = opts.flags .. ' '
    elseif opts.prepend then
      prompt = opts.flags .. ' ' .. prompt .. ' '
    else
      prompt = prompt .. ' ' .. opts.flags .. ' '
    end
    picker:set_prompt(prompt)
  end
end


return actions
