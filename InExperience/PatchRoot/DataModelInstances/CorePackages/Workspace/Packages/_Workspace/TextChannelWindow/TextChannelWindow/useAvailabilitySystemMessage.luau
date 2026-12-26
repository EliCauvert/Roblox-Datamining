-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script.Parent.Parent.React)
local UseRobloxSystemMessageModule = require(script.Parent.useRobloxSystemMessage)
local _ = require(script.Parent.ChatAvailabilityContext)

return function(p1, p2)
	-- upvalues: UseRobloxSystemMessageModule (copy), ReactModule (copy)
	local UseRobloxSystemMessageModuleResult = UseRobloxSystemMessageModule()
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRobloxSystemMessageModuleResult (copy)
		if p1.messageKey then
			UseRobloxSystemMessageModuleResult.displayRobloxSystemMessage(p1.messageKey, p1.messageFallback or "")
		end
		return UseRobloxSystemMessageModuleResult.clearAvailabilityMessage
	end, {
		UseRobloxSystemMessageModuleResult,
		p1.messageKey,
		p1.messageFallback,
		p2
	})
end