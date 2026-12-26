-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Jest = require(script:FindFirstAncestor("AvatarSwitcher").Parent.Dev.JestGlobals).jest

return function()
	-- upvalues: Jest (copy)
	local FnResult = Jest.fn()
	
	return {
		addUnifiedEventLogging = FnResult,
		sendAXCounterV2 = Jest.fn(),
		useUnifiedEventListener = { useUnifiedEventListenerInExperience = Jest.fn() },
		UnifiedEventLogEnums = {
			MarketplaceUnifiedAction = { UI_ELEMENT_CLICK = "UI_ELEMENT_CLICK" }
		}
	}, FnResult
end