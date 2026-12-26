-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local _ = game:GetService("HttpService")
local Parent = PurchasePrompt.Parent
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local HttpModule = require(Parent.Http)
local ArgCheckModule = require(Parent.ArgCheck)
local PromiseModule = require(PurchasePrompt.Promise)
local IAPExperienceModule = require(Parent.IAPExperience)
local Logging = require(Parent.AppCommonLib).Logging
local _ = HttpModule.Url
local _ = HttpModule.PerformFetch
local IsEconomicRestrictionResponseFunction = IAPExperienceModule.Utility.isEconomicRestrictionResponse
local _ = require(PurchasePrompt.types)
local Methods = {
	new = function()
		return {
			purchased = false,
			productId = 0,
			reason = "",
			title = "",
			showDivId = "",
			shortfallPrice = 0,
			statusCode = 0
		}
	end
}

function Methods.fromJsonData(p1)
	-- upvalues: Methods (copy), ArgCheckModule (copy)
	local NewMethods = Methods.new()
	ArgCheckModule.isType(p1, "table", "PurchaseExperienceProduct.fromJsonData's jsonData")
	ArgCheckModule.isType(p1.purchased, "boolean", "PurchaseExperienceProduct.fromJsonData's jsonData.purchased")
	ArgCheckModule.isType(p1.productId, "number", "PurchaseExperienceProduct.fromJsonData's jsonData.productId")
	ArgCheckModule.isTypeOrNil(p1.reason, "string", "PurchaseExperienceProduct.fromJsonData's jsonData.reason")
	ArgCheckModule.isTypeOrNil(p1.title, "string", "PurchaseProduct.fromJsonData's jsonData.title")
	ArgCheckModule.isTypeOrNil(p1.showDivId, "string", "PurchaseProduct.fromJsonData's jsonData.showDivId")
	ArgCheckModule.isTypeOrNil(p1.shortfallPrice, "number", "PurchaseProduct.fromJsonData's jsonData.shortfallPrice")
	ArgCheckModule.isTypeOrNil(p1.statusCode, "number", "PurchaseProduct.fromJsonData's jsonData.statusCode")
	NewMethods.purchased = p1.purchased == true
	NewMethods.productId = tonumber(p1.productId)
	NewMethods.reason = p1.reason
	NewMethods.title = p1.title
	NewMethods.showDivId = p1.showDivId
	NewMethods.shortfallPrice = p1.shortfallPrice
	NewMethods.statusCode = p1.statusCode
	
	return NewMethods
end

return function(p1, p2, p3)
	-- upvalues: Logging (copy), PromiseModule (copy), PurchaseErrorModule (copy), IsEconomicRestrictionResponseFunction (copy), Methods (copy)
	return p1.performExperiencePurchase(p2, p3):andThen(function(Result)
		-- upvalues: Logging (upval), PromiseModule (upval), PurchaseErrorModule (upval), IsEconomicRestrictionResponseFunction (upval), Methods (upval)
		if type(Result) ~= "table" then
			Logging.warn("Response from performExperiencePurchase is malformed!")
			
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		elseif IsEconomicRestrictionResponseFunction(Result) then
			return PromiseModule.reject(Result)
		else
			local FromJsonDataResult = Methods.fromJsonData(Result)
			
			if FromJsonDataResult.purchased then
				return PromiseModule.resolve(FromJsonDataResult)
			elseif FromJsonDataResult.reason and FromJsonDataResult.reason == "InsufficientFunds" then
				return PromiseModule.reject(PurchaseErrorModule.NotEnoughRobux)
			else
				return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
			end
		end
	end, function(p4)
		-- upvalues: PromiseModule (upval)
		return PromiseModule.reject(p4)
	end)
end