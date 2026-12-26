-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceSave").Context.AvatarSaveContext)

return function(p1, p2, p3): boolean
	local List = {}
	local EquippedAssets = p1.equipped.EquippedAssets
	local EquippedAssets1 = p2.equipped.EquippedAssets
	
	if EquippedAssets == nil and EquippedAssets1 == nil then
		return true
	end
	if EquippedAssets == nil or EquippedAssets1 == nil then
		return false
	end
	for AssetTypeId, EquippedAsset in EquippedAssets do
		if p3[AssetTypeId] ~= nil then
			for ItemId, Value in EquippedAsset do
				if Value.order ~= nil then
					table.insert(List, {
						itemId = ItemId,
						assetTypeId = AssetTypeId,
						order = Value.order
					})
				end
			end
		end
	end
	for _, Value in p1.tryOn.OutfitTryOn.TryOnItems or {} do
		if p3[Value.itemSubType] ~= nil and Value.order ~= nil then
			table.insert(List, {
				itemId = Value.itemId,
				assetTypeId = Value.itemSubType,
				order = Value.order
			})
		end
	end
	table.sort(List, function(A, B): boolean
		return A.order < B.order
	end)
	local Order = nil
	local Flag = nil
	
	for _, Value in List do
		if Order == nil then
			Order = Value.order
		end
		if EquippedAssets1[Value.assetTypeId] == nil or EquippedAssets1[Value.assetTypeId][Value.itemId] == nil then
			Flag = false
			
			for _, Value1 in p2.tryOn.OutfitTryOn.TryOnItems or {} do
				if Value.itemId == Value1.itemId then
					if Value1.order == nil or Value1.order < Order then
						return false
					end
					Flag = true
					Order = Value1.order
					break
				end
			end
			if not Flag then
				return false
			end
		elseif not (EquippedAssets1[Value.assetTypeId][Value.itemId].order == nil or EquippedAssets1[Value.assetTypeId][Value.itemId].order < Order) then
			Order = EquippedAssets1[Value.assetTypeId][Value.itemId].order
		else
			return false
		end
	end
	return true
end