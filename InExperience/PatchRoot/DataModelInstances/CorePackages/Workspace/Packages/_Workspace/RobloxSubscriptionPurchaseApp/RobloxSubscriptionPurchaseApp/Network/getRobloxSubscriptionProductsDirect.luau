-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Url = require(RobloxSubscriptionPurchaseApp.Parent.Http).Url
local GetRobloxSubscriptionProductsModelModule = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local ConstantsModule = require(RobloxSubscriptionPurchaseApp.Constants)
local HttpRequestModule = require(script.Parent.HttpRequest)
local Text = Url.APIS_URL .. "subscriptions/v2/products?"

return function(p1, p2)
	-- upvalues: Text (copy), Url (copy), ConstantsModule (copy), HttpRequestModule (copy), GetRobloxSubscriptionProductsModelModule (copy)
	local Text1 = Text .. Url:makeQueryString({
		includePurchased = "false",
		productType = ConstantsModule.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE,
		referrerId = tostring(p1 or 0),
		includeUpgrades = if p2 == nil then nil else tostring(p2)
	})
	
	return HttpRequestModule.new():get(Text1):andThen(function(Result)
		-- upvalues: GetRobloxSubscriptionProductsModelModule (upval)
		return (GetRobloxSubscriptionProductsModelModule.formatFromRest(Result or {}))
	end)
end