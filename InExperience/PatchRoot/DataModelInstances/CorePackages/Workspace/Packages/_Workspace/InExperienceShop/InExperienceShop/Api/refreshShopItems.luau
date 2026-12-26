-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)
local _ = require(script.Parent.multiGetProductInfo)
local ShopItemMappingModule = require(script.Parent.shopItemMapping)
local MakeRequestKeyFunction = ShopItemMappingModule.makeRequestKey
local ToShopItemFunction = ShopItemMappingModule.toShopItem

local function refreshShopItemFromProductInfo(p1, p2)
	-- upvalues: ToShopItemFunction (copy)
	local ShopItem = ToShopItemFunction(p2, p1.itemType, (tonumber(p1.id)))
	
	return {
		id = p1.id,
		itemType = p1.itemType,
		isOwned = p1.isOwned,
		creator = ShopItem.creator or p1.creator,
		universeId = p1.universeId,
		originalIndex = p1.originalIndex,
		name = ShopItem.name,
		thumbnail = ShopItem.thumbnail,
		price = ShopItem.price,
		userBasePriceInRobux = ShopItem.userBasePriceInRobux,
		description = ShopItem.description,
		updated = ShopItem.updated
	}
end

return {
	infoTypeForShopItemType = function(p1)
		return if p1 == "Product" then Enum.InfoType.Product elseif p1 == "GamePass" then Enum.InfoType.GamePass else nil
	end,
	buildRequestsFromSections = function(List)
		-- upvalues: MakeRequestKeyFunction (copy)
		local List1 = {}
		local T = {}
		
		for _, Value in ipairs(List) do
			for _, Item in ipairs(Value.items) do
				local ItemType = Item.itemType
				local Product = if ItemType == "Product" then Enum.InfoType.Product elseif ItemType == "GamePass" then Enum.InfoType.GamePass else nil
				
				if Product ~= nil then
					local Number: number? = tonumber(Item.id)
					
					if Number ~= nil then
						local RequestKey = MakeRequestKeyFunction(Number, Product)
						
						if not T[RequestKey] then
							T[RequestKey] = true
							table.insert(List1, { id = Number, infoType = Product })
						end
					end
				end
			end
		end
		return List1
	end,
	appendFailedItemRequests = function(List, List1)
		-- upvalues: MakeRequestKeyFunction (copy)
		local T = {}
		
		for _, Value in ipairs(List) do
			T[MakeRequestKeyFunction(Value.id, Value.infoType)] = true
		end
		for _, Value1 in ipairs(List1) do
			local RequestKey = MakeRequestKeyFunction(Value1.id, Value1.infoType)
			
			if not T[RequestKey] then
				T[RequestKey] = true
				table.insert(List, { id = Value1.id, infoType = Value1.infoType })
			end
		end
		return List
	end,
	refreshShopItemFromProductInfo = refreshShopItemFromProductInfo,
	mergeProductInfoIntoSections = function(List, List1)
		-- upvalues: MakeRequestKeyFunction (copy), refreshShopItemFromProductInfo (copy)
		local T = {}
		
		for _, Value in ipairs(List1) do
			T[MakeRequestKeyFunction(Value.request.id, Value.request.infoType)] = Value
		end
		local Buffer = table.create(#List)
		
		for i, Value1 in ipairs(List) do
			local Items = nil
			
			for i1, Item in ipairs(Value1.items) do
				local ItemType = Item.itemType
				local Product = if ItemType == "Product" then Enum.InfoType.Product elseif ItemType == "GamePass" then Enum.InfoType.GamePass else nil
				local Number: number? = tonumber(Item.id)
				local Entry = if Product ~= nil and Number ~= nil then T[MakeRequestKeyFunction(Number, Product)] else nil
				
				if Entry ~= nil and Entry.ok then
					if Items == nil then
						Items = table.create(#Value1.items)
						
						for i2 = 1, i1 - 1 do
							Items[i2] = Value1.items[i2]
						end
					end
					Items[i1] = refreshShopItemFromProductInfo(Item, Entry.value)
				elseif Items ~= nil then
					Items[i1] = Item
				end
			end
			if Items == nil then
				Buffer[i] = Value1
			else
				Buffer[i] = {
					id = Value1.id,
					name = Value1.name,
					items = Items,
					categoryType = Value1.categoryType,
					stableCategoryId = Value1.stableCategoryId,
					categoryGroup = Value1.categoryGroup,
					paymentSessionId = Value1.paymentSessionId,
					bonusJwt = Value1.bonusJwt,
					robuxPackages = Value1.robuxPackages
				}
			end
		end
		return Buffer
	end,
	insertRecoveredItemsIntoSections = function(List2, List3, List4)
		-- upvalues: MakeRequestKeyFunction (copy), ToShopItemFunction (copy)
		local T = {}
		
		for _, Value in ipairs(List3) do
			T[MakeRequestKeyFunction(Value.request.id, Value.request.infoType)] = Value
		end
		local T1 = {}
		local List5 = {}
		
		for i, Value1 in ipairs(List4) do
			local Entry = T[MakeRequestKeyFunction(Value1.id, Value1.infoType)]
			
			if Entry == nil or not Entry.ok then
				table.insert(List5, Value1)
			else
				local List1 = T1[Value1.sectionId]
				
				if List1 == nil then
					List1 = {}
					T1[Value1.sectionId] = List1
				end
				local ShopItem = ToShopItemFunction(Entry.value, Value1.itemType, Value1.id)
				ShopItem.originalIndex = Value1.originalIndex
				table.insert(List1, ShopItem)
			end
		end
		local Buffer = table.create(#List2)
		
		for i, Value2 in ipairs(List2) do
			local List = T1[Value2.id]
			
			if List == nil then
				Buffer[i] = Value2
				continue
			end
			table.sort(List, function(A, B): boolean
				return (A.originalIndex or 0) < (B.originalIndex or 0)
			end)
			local Buffer1 = table.create(#Value2.items + #List)
			local Index = 1
			local Index1 = 1
			while Index <= #Value2.items or Index1 <= #List do
				local Item = Value2.items[Index]
				local Item1 = List[Index1]
				
				if Item1 == nil then
					table.insert(Buffer1, Item)
					Index += 1
				elseif Item == nil then
					table.insert(Buffer1, Item1)
					Index1 += 1
				elseif (Item.originalIndex or 0) <= (Item1.originalIndex or 0) then
					table.insert(Buffer1, Item)
					Index += 1
				else
					table.insert(Buffer1, Item1)
					Index1 += 1
				end
			end
			Buffer[i] = {
				id = Value2.id,
				name = Value2.name,
				items = Buffer1,
				categoryType = Value2.categoryType,
				stableCategoryId = Value2.stableCategoryId,
				categoryGroup = Value2.categoryGroup,
				paymentSessionId = Value2.paymentSessionId,
				bonusJwt = Value2.bonusJwt,
				robuxPackages = Value2.robuxPackages
			}
		end
		return Buffer, List5
	end
}