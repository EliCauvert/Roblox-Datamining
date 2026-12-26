-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AppStorageService = game:GetService("AppStorageService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PromiseModule = require(PurchasePrompt.Promise)
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local FFlagShipUnifiedPurchaseInExperience = require(Parent.SharedFlags).FFlagShipUnifiedPurchaseInExperience

local function getUnifiedPurchaseFlowIsUserEligibleFromStorage(): boolean --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	return AppStorageService:GetItem("UnifiedPurchaseFlowIsUserEligible") == "true"
end

local function getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage(): number --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	return tonumber((AppStorageService:GetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC"))) or -1
end

local function persistUnifiedPurchaseFlowMetadata(IsUserEligibleForUnifiedPurchaseFlow, p1) --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	if IsUserEligibleForUnifiedPurchaseFlow then
		AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "true")
	else
		AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "false")
	end
	AppStorageService:SetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC", (tostring(p1)))
	AppStorageService:Flush()
end

return function(p1, DeveloperSubscription)
	-- upvalues: ProductTypeEnum (copy), PromiseModule (copy), FFlagShipUnifiedPurchaseInExperience (copy), AppStorageService (copy), getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage (copy), getUnifiedPurchaseFlowIsUserEligibleFromStorage (copy), persistUnifiedPurchaseFlowMetadata (copy)
	if DeveloperSubscription == ProductTypeEnum.DeveloperSubscription then
		return PromiseModule.resolve(true)
	elseif DeveloperSubscription == ProductTypeEnum.VIPServer then
		return PromiseModule.resolve(true)
	elseif FFlagShipUnifiedPurchaseInExperience then
		return PromiseModule.resolve(true)
	else
		local Timestamp = os.time(os.date("!*t"))
		local UnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage: number = getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage()
		
		if UnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage ~= -1 and Timestamp < UnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage then
			local UnifiedPurchaseFlowIsUserEligibleFromStorage: boolean = getUnifiedPurchaseFlowIsUserEligibleFromStorage()
			
			return PromiseModule.resolve(UnifiedPurchaseFlowIsUserEligibleFromStorage)
		else
			return p1.getUnifiedPurchaseFlowUserEligibility():andThen(function(Result)
				-- upvalues: PromiseModule (upval), Timestamp (copy), AppStorageService (upval), persistUnifiedPurchaseFlowMetadata (upval)
				if not Result then
					return PromiseModule.reject(false)
				end
				local UnifiedPurchaseFlowMetadata = Result.unifiedPurchaseFlowMetadata
				local IsUserEligibleForUnifiedPurchaseFlow = UnifiedPurchaseFlowMetadata.isUserEligibleForUnifiedPurchaseFlow
				local NewTimestamp = Timestamp + (UnifiedPurchaseFlowMetadata.expiresInSeconds or 0)
				persistUnifiedPurchaseFlowMetadata(IsUserEligibleForUnifiedPurchaseFlow, NewTimestamp)
				return PromiseModule.resolve(IsUserEligibleForUnifiedPurchaseFlow)
			end, function(_)
				-- upvalues: PromiseModule (upval)
				return PromiseModule.resolve(false)
			end):catch(function(_)
				-- upvalues: PromiseModule (upval)
				return PromiseModule.resolve(false)
			end)
		end
	end
end