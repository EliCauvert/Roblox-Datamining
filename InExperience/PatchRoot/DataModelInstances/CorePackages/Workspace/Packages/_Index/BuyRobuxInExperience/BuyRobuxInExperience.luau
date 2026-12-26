-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local BuyRobuxRoutingModule = require(script.Parent.BuyRobuxRouting)

return {
	openBuyRobux = function(p1, Callback: (any) -> (), p2)
		-- upvalues: BuyRobuxRoutingModule (copy)
		BuyRobuxRoutingModule.logBuyRobuxRoutingCallsite(p2)
		local ResolveAndLogDestinationResult = BuyRobuxRoutingModule.resolveAndLogDestination(p1)
		
		if ResolveAndLogDestinationResult.kind == "web" then
			Callback(ResolveAndLogDestinationResult.url)
		else
			Callback(BuyRobuxRoutingModule.fallbackWebUrl(p1))
		end
	end,
	["jest.config"] = script["jest.config"]
}