-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataStatus = DataHydrationModule.DataStatus
local _ = require(Gifting.Models.CanGiftResponseModel)
local _ = require(Gifting.Stores.createCanGiftStore)
local GetCanGiftStoreModule = require(Gifting.Stores.getCanGiftStore)
local GiftEligibilityModule = require(Gifting.Enums.GiftEligibility)
local ItemGiftabilityCacheKeyModule = require(Gifting.Stores.itemGiftabilityCacheKey)
local _ = require(Gifting.Types)
local BuildItemGiftabilityKeyFunction = ItemGiftabilityCacheKeyModule.buildItemGiftabilityKey
local T = {}

local function buildItemsSignature(Current): string?
	-- upvalues: BuildItemGiftabilityKeyFunction (copy)
	if Current == nil or #Current == 0 then
		return nil
	end
	local List = {}
	
	for _, Value in Current do
		table.insert(List, BuildItemGiftabilityKeyFunction(Value))
	end
	return table.concat(List, ",")
end

local function createEligibilitySignal(Store, Current)
	-- upvalues: SignalsModule (copy), GiftEligibilityModule (copy), T (copy), DataStatus (copy)
	local Enabled: boolean = Current ~= nil and #Current > 0
	local SenderEligibility = Store.getSenderEligibility()
	local T1 = if Current == nil or #Current <= 0 then {} else Store.getAndFetchItemGiftabilities(Current)
	
	return SignalsModule.createComputed(function(p1)
		-- upvalues: SenderEligibility (copy), GiftEligibilityModule (upval), T (upval), T1 (copy), DataStatus (upval), Enabled (copy)
		local StatusResult = SenderEligibility.status(p1)
		local DataResult = SenderEligibility.data(p1)
		local Unknown = if DataResult == nil then GiftEligibilityModule.Unknown else DataResult.eligibility
		local T2 = if DataResult == nil then T else DataResult.requiredActions
		local Flag = false
		local Flag1 = false
		local Flag2 = false
		
		for _, Value in T1 do
			local StatusResult1 = Value.status(p1)
			
			if StatusResult1 == DataStatus.NotReady then
				Flag = true
			elseif StatusResult1 == DataStatus.Failed then
				Flag1 = true
			end
			local DataResult1 = Value.data(p1)
			
			if DataResult1 == nil or not DataResult1.isGiftable then
				Flag2 = true
			end
		end
		local IsStatusResultMatch: boolean = StatusResult == DataStatus.NotReady or Flag
		local IsStatusResultMatch1: boolean = StatusResult == DataStatus.Failed or Flag1
		
		return {
			canGift = not IsStatusResultMatch and (not IsStatusResultMatch1 and (Unknown == GiftEligibilityModule.Eligible and not Flag2)),
			areItemsGiftable = Enabled and (not Flag and (not Flag1 and not Flag2)),
			senderEligibility = Unknown,
			requiredActions = T2,
			isLoading = IsStatusResultMatch,
			hasFailed = IsStatusResultMatch1
		}
	end)
end

return function(Current, p1)
	-- upvalues: GetCanGiftStoreModule (copy), buildItemsSignature (copy), ReactModule (copy), createEligibilitySignal (copy), SignalsReactModule (copy)
	local Store = (if p1 then p1.store else nil) or GetCanGiftStoreModule(false)
	local ItemsSignature = buildItemsSignature(Current)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: createEligibilitySignal (upval), Store (copy), UseRefResult (copy)
		return createEligibilitySignal(Store, UseRefResult.current)
	end, { Store, ItemsSignature })))
end