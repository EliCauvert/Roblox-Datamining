-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local DeveloperSubscriptionModule = require(Parent.DataHydration.DeveloperSubscription)
local PromiseModule = require(Parent.Promise)
local FFlagBuildExperienceManageMonetizationTool = require(Parent.SharedFlags).FFlagBuildExperienceManageMonetizationTool
local _ = require(script.Parent.chatTypes)
local _ = require(script.Parent.localToolOverlay)
local CreateManageSubscriptionStoreModule = require(script.Parent.createManageSubscriptionStore)
local CreateMonetizationToolControllerModule = require(script.Parent.createMonetizationToolController)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local ProductStatusType = DeveloperSubscriptionModule.ProductStatusType
local Data = {
	consumable = DeveloperSubscriptionModule.DeveloperSubscriptionProductType.Consumable,
	currency = DeveloperSubscriptionModule.DeveloperSubscriptionProductType.Currency,
	durable = DeveloperSubscriptionModule.DeveloperSubscriptionProductType.Durable
}
local v1 = nil

local function getStore() --[[ Line: 26 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), CreateManageSubscriptionStoreModule (copy)
	if v1 == nil then
		v1 = CreateManageSubscriptionStoreModule()
	end
	return v1
end

local function deletionResult(Id, p1)
	-- upvalues: ProductStatusType (copy)
	return if p1 == nil or p1.productStatusType == ProductStatusType.Deleted then { deleted = true, id = Id } else {
		deleted = false,
		deletionAccepted = true,
		id = Id,
		productStatusType = p1.productStatusType
	}
end

local Data1 = {
	itemKind = "subscription",
	resultKey = "subscription",
	tool = if FFlagBuildExperienceManageMonetizationTool then CreatorAgentChatModule.StudioManageMonetizationTool.forKind("subscription") else CreatorAgentChatModule.StudioManageSubscriptionTool,
	list = function(p1)
		-- upvalues: v1 (ref), CreateManageSubscriptionStoreModule (copy), PromiseModule (copy), getStore (copy)
		return getStore().list(p1):andThen(function(Result)
			return {
				count = #Result.developerSubscriptions,
				subscriptions = Result.developerSubscriptions,
				nextCursor = Result.nextCursor,
				truncated = Result.isIncomplete == true
			}
		end, function(p2)
			-- upvalues: PromiseModule (upval)
			if typeof(p2) == "table" and p2.code == "IncompleteDeveloperSubscriptionList" then
				return {
					truncated = true,
					count = #p2.developerSubscriptions,
					subscriptions = p2.developerSubscriptions,
					nextCursor = p2.nextCursor,
					truncatedReason = p2.message
				}
			else
				return PromiseModule.reject(p2)
			end
		end)
	end,
	mutate = function(p1, p2)
		-- upvalues: ToolControllerUtilsModule (copy), v1 (ref), CreateManageSubscriptionStoreModule (copy), Data (copy), DeveloperSubscriptionModule (copy), deletionResult (copy), PromiseModule (copy), getStore (copy)
		local SubscriptionId = p2.subscriptionId
		
		if p2.action == "create" then
			return ToolControllerUtilsModule.withGeneratedImage(p2.imageAssetId, "The subscription image could not be loaded. No subscription was created.", function(ImageFile)
				-- upvalues: v1 (upval), CreateManageSubscriptionStoreModule (upval), p1 (copy), p2 (copy), Data (upval), DeveloperSubscriptionModule (upval), getStore (upval)
				return getStore().create(p1, {
					isRegionalPricingEnabled = true,
					name = p2.name,
					description = p2.description,
					productType = Data[p2.productType],
					currencyType = DeveloperSubscriptionModule.CurrencyType.Robux,
					priceInRobux = p2.priceInRobux,
					imageFile = ImageFile
				})
			end)
		end
		if p2.action == "update" then
			return ToolControllerUtilsModule.withGeneratedImage(p2.imageAssetId, "The subscription image could not be loaded. No changes were made.", function(ImageFile)
				-- upvalues: v1 (upval), CreateManageSubscriptionStoreModule (upval), p1 (copy), SubscriptionId (copy), p2 (copy), DeveloperSubscriptionModule (upval), getStore (upval)
				return getStore().update(p1, SubscriptionId, {
					description = p2.description,
					currencyType = if p2.priceInRobux == nil then nil else DeveloperSubscriptionModule.CurrencyType.Robux,
					priceInRobux = p2.priceInRobux,
					isRegionalPricingEnabled = p2.priceInRobux ~= nil or nil,
					imageFile = ImageFile
				})
			end)
		end
		if p2.action == "activate" then
			return getStore().activate(p1, SubscriptionId)
		elseif p2.action == "deactivate" then
			return getStore().deactivate(p1, SubscriptionId, p2.cancelRenewals == true)
		else
			if p2.action ~= "delete" then
				return PromiseModule.reject({
					errorMessage = ("Unsupported action '%s'."):format((tostring(p2.action)))
				})
			end
			return getStore().delete(p1, SubscriptionId):andThen(function(Result)
				-- upvalues: deletionResult (upval), SubscriptionId (copy)
				return (deletionResult(SubscriptionId, Result))
			end)
		end
	end,
	itemIdOf = function(p1)
		return p1.subscriptionId
	end,
	cardFields = function(p1)
		return {
			productType = p1.productType,
			cancelRenewals = p1.cancelRenewals,
			imageAssetId = p1.imageAssetId
		}
	end
}

return function(p1, p2, p3, p4)
	-- upvalues: CreateMonetizationToolControllerModule (copy), Data1 (copy)
	return CreateMonetizationToolControllerModule(Data1, p1, p2, p3, p4)
end