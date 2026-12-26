-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("CancelSubscriptionApp").Parent.React)
local CancelUserSubscriptionErrorPromptModule = require(script.Parent.CancelUserSubscriptionErrorPrompt)
local UseCancelUserSubscriptionErrorPromptPropsModule = require(script.Parent.useCancelUserSubscriptionErrorPromptProps)

return function()
	-- upvalues: UseCancelUserSubscriptionErrorPromptPropsModule (copy), ReactModule (copy), CancelUserSubscriptionErrorPromptModule (copy)
	return ReactModule.createElement(CancelUserSubscriptionErrorPromptModule, (UseCancelUserSubscriptionErrorPromptPropsModule()))
end