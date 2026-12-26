-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local SignalsModule = require(CorePackages.Packages.Signals)
local InExperienceOffersModule = require(CorePackages.Workspace.Packages.InExperienceOffers)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local LocalStoreModule = require(script:FindFirstAncestor("Chrome").ChromeShared.Service.LocalStore)
local FFlagOfferNotifyOnGlobalIcon = SharedFlagsModule.FFlagOfferNotifyOnGlobalIcon
local GetOffersStoreFunction = InExperienceOffersModule.getOffersStore
local IsNotificationEligibleFunction = InExperienceOffersModule.Utils.isNotificationEligible
local NotificationLocation = InExperienceOffersModule.NotificationLocation
local InExperienceOfferExposureStorageKey = game:DefineFastString("InExperienceOfferExposureStorageKey", "InExperienceOfferExposure")
local InExperienceOfferExposureMaxStoredOffers = game:DefineFastInt("InExperienceOfferExposureMaxStoredOffers", 50)
local T = {}

local function loadPersistedTally()
	-- upvalues: LocalStoreModule (copy), InExperienceOfferExposureStorageKey (copy)
	local ForLocalPlayer = LocalStoreModule.loadForLocalPlayer(InExperienceOfferExposureStorageKey)
	local T = {}
	
	if type(ForLocalPlayer) ~= "table" then
		return T
	end
	for i, Value in ForLocalPlayer do
		if type(i) == "string" and type(Value) == "table" and type(Value.exposureCount) == "number" and type(Value.lastExposureUTCTime) == "string" then
			T[i] = {
				exposureCount = Value.exposureCount,
				lastExposureUTCTime = Value.lastExposureUTCTime
			}
		end
	end
	return T
end

local function withOldestEvicted(List)
	-- upvalues: InExperienceOfferExposureMaxStoredOffers (copy)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	if #List1 <= InExperienceOfferExposureMaxStoredOffers then
		return List
	end
	table.sort(List1, function(A, B): boolean
		-- upvalues: List (copy)
		return List[B].lastExposureUTCTime < List[A].lastExposureUTCTime
	end)
	local T = {}
	
	for i1 = 1, InExperienceOfferExposureMaxStoredOffers do
		local Item = List1[i1]
		T[Item] = List[Item]
	end
	return T
end

local function tallyExposures(Offers, OfferExposureSnapshot)
	-- upvalues: T (copy), IsNotificationEligibleFunction (copy), loadPersistedTally (copy), withOldestEvicted (copy), LocalStoreModule (copy), InExperienceOfferExposureStorageKey (copy)
	if Offers == nil or OfferExposureSnapshot == nil then return end
	local OfferIds = {}
	
	for _, Offer in Offers do
		for _, Value in Offer do
			if not T[Value.offerId] and IsNotificationEligibleFunction(Value, OfferExposureSnapshot) then
				T[Value.offerId] = true
				table.insert(OfferIds, Value.offerId)
			end
		end
	end
	if #OfferIds == 0 then return end
	local PersistedTally = loadPersistedTally()
	local IsoDate = DateTime.now():ToIsoDate()
	
	for _, OfferId in OfferIds do
		local PersistedTallyEntry = PersistedTally[OfferId]
		PersistedTally[OfferId] = {
			exposureCount = if PersistedTallyEntry == nil then 1 else PersistedTallyEntry.exposureCount + 1,
			lastExposureUTCTime = IsoDate
		}
	end
	LocalStoreModule.storeForLocalPlayer(InExperienceOfferExposureStorageKey, (withOldestEvicted(PersistedTally)))
end

return function()
	-- upvalues: ReactModule (copy), GetOffersStoreFunction (copy), loadPersistedTally (copy), SignalsModule (copy), FFlagOfferNotifyOnGlobalIcon (copy), NotificationLocation (copy), tallyExposures (copy)
	ReactModule.useEffect(function()
		-- upvalues: GetOffersStoreFunction (upval), loadPersistedTally (upval), SignalsModule (upval), FFlagOfferNotifyOnGlobalIcon (upval), NotificationLocation (upval), tallyExposures (upval)
		local OffersStore = GetOffersStoreFunction(false)
		OffersStore.hydrateOfferExposureSnapshot((loadPersistedTally()))
		
		return SignalsModule.createEffect(function(p1)
			-- upvalues: FFlagOfferNotifyOnGlobalIcon (upval), OffersStore (copy), NotificationLocation (upval), tallyExposures (upval)
			if FFlagOfferNotifyOnGlobalIcon then
				if OffersStore.getOfferNotificationShownWithEnum(p1) == NotificationLocation.None then return end
			elseif not OffersStore.getIsShopAvailable(p1) then
				return
			end
			tallyExposures(OffersStore.getOffers(p1), OffersStore.getOfferExposureSnapshot(p1))
		end)
	end, {})
end