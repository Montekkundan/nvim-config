local ok_pairs, autopairs = pcall(require, "nvim-autopairs")
if ok_pairs then
  autopairs.setup({})
end

local ok_cmp, cmp = pcall(require, "cmp")
local ok_cmp_pairs, cmp_autopairs = pcall(require, "nvim-autopairs.completion.cmp")
if ok_cmp and ok_cmp_pairs then
  cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
end

local ok_autotag, autotag = pcall(require, "nvim-ts-autotag")
if ok_autotag then
  autotag.setup({})
end
