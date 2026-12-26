-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local HttpService = game:GetService("HttpService")
local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local DataHydrationModule = require(Parent.DataHydration)
local PromiseModule = require(Parent.Promise)
local CreateDataCacheFunction = DataHydrationModule.createDataCache
local CreateDataResolverFunction = DataHydrationModule.createDataResolver
local _ = require(Gifting.Models.CanGiftResponseModel)
local _ = require(Gifting.Models.FindRecipientsResponseModel)
local GiftModelUtilsModule = require(Gifting.Models.GiftModelUtils)
local PostCanGiftModule = require(Gifting.WebApi.postCanGift)
local PostFindRecipientsModule = require(Gifting.WebApi.postFindRecipients)
local ItemGiftabilityCacheKeyModule = require(Gifting.Stores.itemGiftabilityCacheKey)
local _ = require(Gifting.Types)
local DataStatus = DataHydrationModule.DataStatus
local BuildItemGiftabilityKeyFunction = ItemGiftabilityCacheKeyModule.buildItemGiftabilityKey
local ParseItemGiftabilityKeyFunction = ItemGiftabilityCacheKeyModule.parseItemGiftabilityKey

local function buildRecipientsKey(p1)
	-- upvalues: BuildItemGiftabilityKeyFunction (copy), HttpService (copy)
	local List = {}
	
	for _, Item in p1.items do
		table.insert(List, BuildItemGiftabilityKeyFunction(Item))
	end
	return HttpService:JSONEncode({ List, p1.searchTerm or "", p1.cursor or "" })
end

return function(p2)
	-- upvalues: PostCanGiftModule (copy), PostFindRecipientsModule (copy), CreateDataCacheFunction (copy), CreateDataResolverFunction (copy), ParseItemGiftabilityKeyFunction (copy), BuildItemGiftabilityKeyFunction (copy), DataStatus (copy), PromiseModule (copy), GiftModelUtilsModule (copy), buildRecipientsKey (copy)
	local PostCanGift = if p2 and p2.postCanGift then p2.postCanGift else PostCanGiftModule
	local PostFindRecipients = if p2 and p2.postFindRecipients then p2.postFindRecipients else PostFindRecipientsModule
	local Network = if p2 then p2.network else nil
	local DataCache = CreateDataCacheFunction(45)
	local DataCache1 = CreateDataCacheFunction(45)
	local DataResolver = CreateDataResolverFunction({
		replaceItems = true,
		requestBatchSize = 20,
		queueProcessDelaySec = 0,
		cache = DataCache1,
		fetchFn = function(List)
			-- upvalues: ParseItemGiftabilityKeyFunction (upval), PostCanGift (copy), Network (copy), DataCache (copy), BuildItemGiftabilityKeyFunction (upval), DataStatus (upval), PromiseModule (upval)
			local Items = {}
			
			for i in List do
				local ParseItemGiftabilityKeyResult = ParseItemGiftabilityKeyFunction(i)
				
				if ParseItemGiftabilityKeyResult ~= nil then
					table.insert(Items, ParseItemGiftabilityKeyResult)
				end
			end
			return PostCanGift({ items = Items }, Network):andThen(function(Result)
				-- upvalues: DataCache (upval), BuildItemGiftabilityKeyFunction (upval)
				DataCache.replaceItem("sender", {
					eligibility = Result.eligibility,
					requiredActions = Result.requiredActions
				})
				local T = {}
				
				for _, Item in Result.items do
					T[BuildItemGiftabilityKeyFunction(Item.item)] = Item
				end
				return T
			end):catch(function(Err)
				-- upvalues: DataCache (upval), DataStatus (upval), PromiseModule (upval)
				if DataCache.getItem("sender").status(false) ~= DataStatus.Ready then
					DataCache.markItemsAsFailed({ "sender" })
				end
				return PromiseModule.reject(Err)
			end)
		end
	})
	
	local function isValidItem(p3) --[[ Line: 139 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: GiftModelUtilsModule (upval)
		return p3 ~= nil and GiftModelUtilsModule.nonEmptyString(p3.itemId)
	end
	
	local function invalidItemResult() --[[ Line: 144 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DataCache1 (copy)
		local InvalidItem = DataCache1.getItem("invalid")
		DataCache1.markItemsAsFailed({ "invalid" })
		
		return InvalidItem
	end
	
	local T = {}
	local DataResolver1 = CreateDataResolverFunction({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheFunction(45, 0),
		fetchFn = function(p3)
			-- upvalues: T (ref), PostFindRecipients (copy), Network (copy)
			local Entry = T[p3]
			
			return PostFindRecipients({
				limit = 25,
				items = Entry.items,
				searchTerm = if Entry.searchTerm == "" then nil else Entry.searchTerm,
				cursor = Entry.cursor
			}, Network)
		end
	})
	
	local function recipientsKeyFor(p3) --[[ Line: 169 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: buildRecipientsKey (upval), T (ref)
		local RecipientsKey = buildRecipientsKey(p3)
		T[RecipientsKey] = p3
		
		return RecipientsKey
	end
	
	return {
		getSenderEligibility = function()
			-- upvalues: DataCache (copy)
			return (DataCache.getItem("sender"))
		end,
		getAndFetchItemGiftability = function(p3)
			-- upvalues: GiftModelUtilsModule (upval), DataCache1 (copy), DataResolver (copy), BuildItemGiftabilityKeyFunction (upval), invalidItemResult (copy), isValidItem (copy)
			if isValidItem(p3) then
				return (DataResolver.getAndFetchItem(BuildItemGiftabilityKeyFunction(p3)))
			else
				return invalidItemResult()
			end
		end,
		getAndFetchItemGiftabilities = function(List)
			-- upvalues: GiftModelUtilsModule (upval), BuildItemGiftabilityKeyFunction (upval), DataResolver (copy), DataCache1 (copy), invalidItemResult (copy), isValidItem (copy)
			local List1 = {}
			local Flag = false
			
			for _, Value in List do
				if isValidItem(Value) then
					table.insert(List1, BuildItemGiftabilityKeyFunction(Value))
				else
					Flag = true
				end
			end
			local AndFetchItems = DataResolver.getAndFetchItems(List1)
			
			if Flag then
				AndFetchItems.invalid = invalidItemResult()
			end
			return AndFetchItems
		end,
		getAndFetchRecipients = function(p3)
			-- upvalues: DataResolver1 (copy), buildRecipientsKey (upval), T (ref), recipientsKeyFor (copy)
			local GetAndFetchItemFunction = DataResolver1.getAndFetchItem
			
			return (GetAndFetchItemFunction(recipientsKeyFor(p3)))
		end,
		clear = function()
			-- upvalues: DataCache (copy), DataResolver (copy), T (ref), DataResolver1 (copy)
			DataCache.clear()
			DataResolver.clear()
			T = {}
			DataResolver1.clear()
		end,
		dispose = function()
			-- upvalues: DataCache (copy), DataResolver (copy), T (ref), DataResolver1 (copy)
			DataCache.dispose()
			DataResolver.dispose()
			T = {}
			DataResolver1.dispose()
		end
	}
end