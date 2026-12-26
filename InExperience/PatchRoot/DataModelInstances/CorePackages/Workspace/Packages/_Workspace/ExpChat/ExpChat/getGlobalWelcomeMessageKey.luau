-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ExpChatGlobalTabDefaultExperimentation = require(script:FindFirstAncestor("ExpChat").Parent.SocialExperiments).ExpChatGlobalTabDefaultExperimentation
local GlobalWelcomeMessageKey = nil

return function()
	-- upvalues: GlobalWelcomeMessageKey (ref), ExpChatGlobalTabDefaultExperimentation (copy)
	if GlobalWelcomeMessageKey == nil then
		GlobalWelcomeMessageKey = ExpChatGlobalTabDefaultExperimentation.getGlobalWelcomeMessageKey()
	end
	return GlobalWelcomeMessageKey
end