-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatStickyTabs = require(ExpChat.Parent.SharedFlags).FFlagExpChatStickyTabs
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)

return function()
	-- upvalues: FFlagExpChatStickyTabs (copy), FFlagExpChatGlobalTabDefaultModule (copy)
	return FFlagExpChatStickyTabs or FFlagExpChatGlobalTabDefaultModule
end