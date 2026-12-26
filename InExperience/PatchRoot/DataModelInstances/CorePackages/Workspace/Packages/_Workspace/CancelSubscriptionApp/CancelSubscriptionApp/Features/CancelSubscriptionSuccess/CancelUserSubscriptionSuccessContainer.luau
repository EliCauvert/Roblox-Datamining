-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("CancelSubscriptionApp").Parent.React)
local CancelUserSubscriptionSuccessPromptModule = require(script.Parent.CancelUserSubscriptionSuccessPrompt)
local UseCancelUserSubscriptionSuccessPromptPropsModule = require(script.Parent.useCancelUserSubscriptionSuccessPromptProps)

return function()
	-- upvalues: UseCancelUserSubscriptionSuccessPromptPropsModule (copy), ReactModule (copy), CancelUserSubscriptionSuccessPromptModule (copy)
	return ReactModule.createElement(CancelUserSubscriptionSuccessPromptModule, (UseCancelUserSubscriptionSuccessPromptPropsModule()))
end