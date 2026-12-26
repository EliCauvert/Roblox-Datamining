-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("CancelSubscriptionApp").Parent.React)
local CancelUserSubscriptionRequestPromptModule = require(script.Parent.CancelUserSubscriptionRequestPrompt)
local UseCancelUserSubscriptionRequestPromptPropsModule = require(script.Parent.useCancelUserSubscriptionRequestPromptProps)

return function()
	-- upvalues: UseCancelUserSubscriptionRequestPromptPropsModule (copy), ReactModule (copy), CancelUserSubscriptionRequestPromptModule (copy)
	return ReactModule.createElement(CancelUserSubscriptionRequestPromptModule, (UseCancelUserSubscriptionRequestPromptPropsModule()))
end