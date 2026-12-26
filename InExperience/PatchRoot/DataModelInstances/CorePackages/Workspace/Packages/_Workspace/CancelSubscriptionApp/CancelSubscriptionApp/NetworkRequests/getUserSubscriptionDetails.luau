-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PromiseModule = require(script:FindFirstAncestor("CancelSubscriptionApp").Parent.Promise)
local MarketplaceService = game:GetService("MarketplaceService")

return function(_, SubscriptionId)
	-- upvalues: PromiseModule (copy), MarketplaceService (copy)
	return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
		-- upvalues: MarketplaceService (upval), SubscriptionId (copy)
		local Success, Result = pcall(function()
			-- upvalues: MarketplaceService (upval), SubscriptionId (upval)
			return MarketplaceService:GetUserSubscriptionDetailsInternalAsync(SubscriptionId)
		end)
		
		if Success then
			Callback(Result)
		else
			Callback1(Result)
		end
	end)
end