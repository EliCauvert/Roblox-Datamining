-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local _ = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local FetchAvatarInventoryPageModule = require(script.Parent.fetchAvatarInventoryPage)
local _ = require(script.Parent.AvatarInventoryStoreTypes)
local GetLocalPlayerUserIdFunction = DataHydrationUtilsModule.getLocalPlayerUserId

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), GetLocalPlayerUserIdFunction (copy), FetchAvatarInventoryPageModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local DataCacheModule = CreateDataCacheModule()
	local DataCacheModule1 = CreateDataCacheModule()
	local Count = 0
	
	local function storePage(Items)
		-- upvalues: DataCacheModule (copy), DataCacheModule1 (copy)
		local Buffer = table.create(#Items)
		local T = {}
		local T1 = {}
		
		for _, Item in Items do
			if Item.itemId ~= nil then
				local Text = tostring(Item.itemId)
				local ItemType = Item.itemCategory and Item.itemCategory.itemType
				
				if ItemType == Enum.AvatarItemType.Asset.Value then
					T[Text] = Item
					table.insert(Buffer, { itemType = "Asset", itemId = Text })
				elseif ItemType == Enum.AvatarItemType.Bundle.Value then
					T1[Text] = Item
					table.insert(Buffer, { itemType = "Outfit", itemId = Text })
				end
			end
		end
		DataCacheModule.replaceItems(T)
		DataCacheModule1.replaceItems(T1)
		
		return Buffer
	end
	
	return {
		fetchPage = function(p3, p4)
			-- upvalues: GetLocalPlayerUserIdFunction (upval), Count (ref), FetchAvatarInventoryPageModule (upval), Data (copy), storePage (copy)
			local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
			local Count1 = Count
			
			return FetchAvatarInventoryPageModule(p3, p4, Data):andThen(function(Result)
				-- upvalues: Count1 (copy), Count (upval), LocalPlayerUserId (copy), GetLocalPlayerUserIdFunction (upval), storePage (upval)
				if Count1 ~= Count or LocalPlayerUserId ~= GetLocalPlayerUserIdFunction() then
					error("AvatarInventory: dropped a page fetched before the store was reset")
				end
				return {
					items = storePage(Result.items),
					nextPageToken = Result.nextPageToken
				}
			end)
		end,
		getAsset = function(p3)
			-- upvalues: DataCacheModule (copy)
			return (DataCacheModule.getItem(p3))
		end,
		getOutfit = function(p3)
			-- upvalues: DataCacheModule1 (copy)
			return (DataCacheModule1.getItem(p3))
		end,
		clear = function()
			-- upvalues: Count (ref), DataCacheModule (copy), DataCacheModule1 (copy)
			Count += 1
			DataCacheModule.clear()
			DataCacheModule1.clear()
		end,
		dispose = function()
			-- upvalues: Count (ref), DataCacheModule (copy), DataCacheModule1 (copy)
			Count += 1
			DataCacheModule.dispose()
			DataCacheModule1.dispose()
		end
	}
end