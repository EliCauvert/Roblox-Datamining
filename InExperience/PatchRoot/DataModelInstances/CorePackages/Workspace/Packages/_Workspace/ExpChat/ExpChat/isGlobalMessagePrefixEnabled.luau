-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExpChatGlobalTabDefaultExperimentation = require(script:FindFirstAncestor("ExpChat").Parent.SocialExperiments).ExpChatGlobalTabDefaultExperimentation
local IsGlobalMessagePrefixEnabled = nil

return function()
	-- upvalues: IsGlobalMessagePrefixEnabled (ref), ExpChatGlobalTabDefaultExperimentation (copy)
	if IsGlobalMessagePrefixEnabled == nil then
		IsGlobalMessagePrefixEnabled = ExpChatGlobalTabDefaultExperimentation.getIsGlobalMessagePrefixEnabled()
	end
	return IsGlobalMessagePrefixEnabled
end