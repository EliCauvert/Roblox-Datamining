-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagExpChatScrollbarInsetModule = require(script:FindFirstAncestor("ExpChat").Flags.FFlagExpChatScrollbarInset)
local ExpChatVisibleARButtonPadding = game:DefineFastInt("ExpChatVisibleARButtonPadding", 42)
local ExpChatVisibleARButtonPaddingInset = game:DefineFastInt("ExpChatVisibleARButtonPaddingInset", 34)

return if FFlagExpChatScrollbarInsetModule then ExpChatVisibleARButtonPaddingInset else ExpChatVisibleARButtonPadding