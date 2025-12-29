helpers = {}

helpers.has_been_quoted = function(prompt)
  local args = vim.split(prompt, "%s")
  local has_arg_starting_with_quotes = false
  local has_arg_ending_with_quotes = false
  local has_flag_arg = false

  for _, arg in pairs(args) do
    if vim.startswith(arg, '"') then
      has_arg_starting_with_quotes = true
    end
    if vim.endswith(arg, '"') then
      has_arg_ending_with_quotes = true
    end
    if vim.startswith(arg, '-') then
      has_flag_arg = true
    end
  end

  return has_arg_starting_with_quotes and has_arg_ending_with_quotes and has_flag_arg
end

helpers.quote = function(value, quote_char)
  local escaped = value:gsub(quote_char, "\\" .. quote_char)
  return quote_char .. escaped .. quote_char
end

return helpers
