-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagExpChatScrollbarInsetModule = require(script:FindFirstAncestor("ExpChat").Flags.FFlagExpChatScrollbarInset)
local ExpChatDefaultARButtonPadding = game:DefineFastInt("ExpChatDefaultARButtonPadding", 9)
local ExpChatDefaultARButtonPaddingInset = game:DefineFastInt("ExpChatDefaultARButtonPaddingInset", 1)

return if FFlagExpChatScrollbarInsetModule then ExpChatDefaultARButtonPaddingInset else ExpChatDefaultARButtonPadding