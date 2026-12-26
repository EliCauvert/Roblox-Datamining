-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.Parent.PurchasePromptLite)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.types)
local UnifiedPurchaseTelemetryModule = require(Parent.Events.UnifiedPurchaseTelemetry)
local LogUnifiedPurchaseTelemetryCounterModule = require(Parent.Utils.logUnifiedPurchaseTelemetryCounter)

local function buildCartPricingRequestBody(Items, UnselectedOffers) --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	local Data = { featureKey = "MARKETPLACE_CART", items = Items }
	
	if UnselectedOffers ~= nil then
		Data.unselectedOffers = UnselectedOffers
	end
	return Data
end

return function(p1, Items, UnselectedOffers, p2, p3)
	-- upvalues: PromiseModule (copy), LogUnifiedPurchaseTelemetryCounterModule (copy), UnifiedPurchaseTelemetryModule (copy), buildCartPricingRequestBody (copy)
	if Items == nil or #Items == 0 or p1.postCartPricing == nil then
		return PromiseModule.resolve(nil)
	end
	local PostCartPricingFunction = p1.postCartPricing
	return PostCartPricingFunction(buildCartPricingRequestBody(Items, UnselectedOffers)):andThen(function(Result)
		-- upvalues: LogUnifiedPurchaseTelemetryCounterModule (upval), UnifiedPurchaseTelemetryModule (upval), p2 (copy), p3 (copy)
		LogUnifiedPurchaseTelemetryCounterModule(UnifiedPurchaseTelemetryModule.UnifiedCartPricingFetchSucceededCounter, p2, p3)
		
		return Result
	end):catch(function(Err)
		-- upvalues: LogUnifiedPurchaseTelemetryCounterModule (upval), UnifiedPurchaseTelemetryModule (upval), p2 (copy), p3 (copy)
		LogUnifiedPurchaseTelemetryCounterModule(UnifiedPurchaseTelemetryModule.UnifiedCartPricingFetchFailedCounter, p2, p3)
		warn(string.format("postCartPricing failed: %s", (tostring(Err))))
		
		return nil
	end)
end