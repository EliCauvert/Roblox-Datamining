-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local PromiseModule = require(Parent.Promise)
local GetRobloxSubscriptionProductsModelModule = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local _ = require(Parent.LuauPolyfill)
local ConstantsModule = require(RobloxSubscriptionPurchaseApp.Constants)
local MarketplaceService = game:GetService("MarketplaceService")

return function()
	-- upvalues: PromiseModule (copy), MarketplaceService (copy), ConstantsModule (copy), GetRobloxSubscriptionProductsModelModule (copy)
	return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
		-- upvalues: MarketplaceService (upval), ConstantsModule (upval), GetRobloxSubscriptionProductsModelModule (upval)
		local Success, Result = pcall(function()
			-- upvalues: MarketplaceService (upval), ConstantsModule (upval)
			return MarketplaceService:GetAvailableSubscriptionProductsAsync(ConstantsModule.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE)
		end)
		
		if Success then
			Callback((GetRobloxSubscriptionProductsModelModule.format(Result or {})))
		else
			Callback1((tostring(Result)))
		end
	end)
end