-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagEnableClientSummarySystemMessageOnLua = require(script:FindFirstAncestor("ExpChat").Parent.SharedFlags).FFlagEnableClientSummarySystemMessageOnLua
local EnableInExpChatSummaryOnLua4 = game:DefineFastFlag("EnableInExpChatSummaryOnLua4", false)

return game:GetEngineFeature("EnableInExpChatSummary2") and (EnableInExpChatSummaryOnLua4 or FFlagEnableClientSummarySystemMessageOnLua)