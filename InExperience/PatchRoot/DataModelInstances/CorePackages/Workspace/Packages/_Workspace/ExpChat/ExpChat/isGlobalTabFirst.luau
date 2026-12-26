-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ExpChatGlobalTabDefaultExperimentation = require(Parent.SocialExperiments).ExpChatGlobalTabDefaultExperimentation
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local IsGlobalTabDefault = nil

return function()
	-- upvalues: IsGlobalTabDefault (ref), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), ExpChatGlobalTabDefaultExperimentation (copy)
	if IsGlobalTabDefault == nil then
		IsGlobalTabDefault = GetFFlagTextChatEnableUniverseChatTabsFunction() and ExpChatGlobalTabDefaultExperimentation.getIsGlobalTabDefault()
	end
	return IsGlobalTabDefault
end