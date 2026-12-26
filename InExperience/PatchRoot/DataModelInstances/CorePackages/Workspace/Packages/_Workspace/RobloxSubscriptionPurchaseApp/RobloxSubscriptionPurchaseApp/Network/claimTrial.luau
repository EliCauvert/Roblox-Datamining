-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local PromiseModule = require(Parent.Promise)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local ConstantsModule = require(RobloxSubscriptionPurchaseApp.Constants)
local HttpRequestModule = require(script.Parent.HttpRequest)
local _ = require(RobloxSubscriptionPurchaseApp.Enums.SubscriptionGrantType)
local RobloxSubscriptionProductType = ConstantsModule.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE
local NewUrlBuilder = UrlBuilder.new({
	path = "subscriptions/v2/products",
	base = UrlBase.APIS,
	query = {
		{
			name = "productType",
			optional = false,
			value = RobloxSubscriptionProductType
		},
		{
			name = "includePurchased",
			value = "false",
			optional = false
		},
		{
			name = "grantType",
			value = "{grantType}",
			optional = false
		}
	}
})
local NewUrlBuilder1 = UrlBuilder.new({
	base = UrlBase.APIS,
	path = "subscriptions/v2/products/" .. RobloxSubscriptionProductType .. "/{productId}/claim",
	query = {
		{
			name = "grantType",
			value = "{grantType}",
			optional = false
		}
	}
})

return function(GrantType)
	-- upvalues: HttpRequestModule (copy), NewUrlBuilder (copy), PromiseModule (copy), NewUrlBuilder1 (copy)
	local NewHttpRequest = HttpRequestModule.new()
	
	return NewHttpRequest:get((NewUrlBuilder({ grantType = GrantType }))):andThen(function(Result)
		-- upvalues: PromiseModule (upval), NewUrlBuilder1 (upval), GrantType (copy), NewHttpRequest (copy)
		local Product = Result and (Result.products and Result.products[1])
		local Id = Product and (Product.productKey and Product.productKey.id)
		
		if Id and Id ~= "" then
			return NewHttpRequest:post(NewUrlBuilder1({ productId = Id, grantType = GrantType }), {})
		else
			return PromiseModule.reject("No eligible trial product found")
		end
	end)
end