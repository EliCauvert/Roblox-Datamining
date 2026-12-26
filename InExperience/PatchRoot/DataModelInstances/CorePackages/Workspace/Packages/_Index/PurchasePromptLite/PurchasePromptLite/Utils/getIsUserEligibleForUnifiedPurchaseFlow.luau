-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AppStorageService = game:GetService("AppStorageService")
local Parent = script:FindFirstAncestor("PurchasePromptLite").Parent
local Url = require(Parent.Http).Url
local PromiseModule = require(Parent.Promise)

local function APIGetRobloxSubscriptionMetadata(Callback)
	-- upvalues: PromiseModule (copy), Url (copy)
	if Callback == nil then
		return PromiseModule.reject()
	else
		return Callback(string.format("%sroblox-subscriptions/v1/metadata", Url.APIS_URL), "GET"):andThen(function(Result)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve(Result.responseBody)
		end, function(p1)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject(p1)
		end)
	end
end

local function getUnifiedPurchaseFlowIsUserEligibleFromStorage(): boolean --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	return AppStorageService:GetItem("UnifiedPurchaseFlowIsUserEligible") == "true"
end

local function getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage(): number --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	return tonumber((AppStorageService:GetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC"))) or -1
end

local function persistUnifiedPurchaseFlowMetadata(IsUserEligibleForUnifiedPurchaseFlow, p1) --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	if IsUserEligibleForUnifiedPurchaseFlow then
		AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "true")
	else
		AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "false")
	end
	AppStorageService:SetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC", (tostring(p1)))
	AppStorageService:Flush()
end

return function(p1, p2)
	-- upvalues: PromiseModule (copy), AppStorageService (copy), APIGetRobloxSubscriptionMetadata (copy), getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage (copy), getUnifiedPurchaseFlowIsUserEligibleFromStorage (copy), persistUnifiedPurchaseFlowMetadata (copy)
	if p2 == "DeveloperSubscription" then
		return PromiseModule.resolve(true)
	end
	local Timestamp = os.time(os.date("!*t"))
	local UnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage: number = getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage()
	
	if UnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage ~= -1 and Timestamp < UnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage then
		local UnifiedPurchaseFlowIsUserEligibleFromStorage: boolean = getUnifiedPurchaseFlowIsUserEligibleFromStorage()
		
		return PromiseModule.resolve(UnifiedPurchaseFlowIsUserEligibleFromStorage)
	else
		return APIGetRobloxSubscriptionMetadata(p1):andThen(function(Result)
			-- upvalues: Timestamp (copy), AppStorageService (upval), PromiseModule (upval), persistUnifiedPurchaseFlowMetadata (upval)
			local UnifiedPurchaseFlowMetadata = Result.unifiedPurchaseFlowMetadata
			local IsUserEligibleForUnifiedPurchaseFlow = UnifiedPurchaseFlowMetadata.isUserEligibleForUnifiedPurchaseFlow
			local NewTimestamp = Timestamp + (UnifiedPurchaseFlowMetadata.expiresInSeconds or 0)
			persistUnifiedPurchaseFlowMetadata(IsUserEligibleForUnifiedPurchaseFlow, NewTimestamp)
			return PromiseModule.resolve(IsUserEligibleForUnifiedPurchaseFlow)
		end):catch(function(_)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve(false)
		end)
	end
end