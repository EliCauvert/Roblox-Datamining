-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ExpChatGlobalTabDefaultExperimentation = require(script:FindFirstAncestor("ExpChat").Parent.SocialExperiments).ExpChatGlobalTabDefaultExperimentation
local IsGlobalBubbleChatEnabled = nil

return function()
	-- upvalues: IsGlobalBubbleChatEnabled (ref), ExpChatGlobalTabDefaultExperimentation (copy)
	if IsGlobalBubbleChatEnabled == nil then
		IsGlobalBubbleChatEnabled = ExpChatGlobalTabDefaultExperimentation.getIsGlobalBubbleChatEnabled()
	end
	return IsGlobalBubbleChatEnabled
end