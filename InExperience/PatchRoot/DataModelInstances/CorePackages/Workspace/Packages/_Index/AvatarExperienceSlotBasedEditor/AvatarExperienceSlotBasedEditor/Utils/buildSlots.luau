-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local _ = require(script.Parent.Parent.Types)
local SlotTypeModule = require(script.Parent.Parent.Enums.SlotType)
local FFlagEnableSlotsHeadShapeThumbnail = require(Parent.AvatarExperienceFlags).FFlagEnableSlotsHeadShapeThumbnail

local function buildSlotSubcategory(SlotSubcategory, ThumbnailUrl, CurrentAssetType)
	return {
		nameTranslationKey = SlotSubcategory.nameTranslationKey,
		icon = SlotSubcategory.icon,
		thumbnailUrl = ThumbnailUrl,
		assetTypes = SlotSubcategory.assetTypes,
		editorSubcategory = SlotSubcategory.editorSubcategory,
		eligibleSubcategories = SlotSubcategory.eligibleSubcategories,
		currentAssetType = CurrentAssetType,
		hide = SlotSubcategory.hide,
		deselectable = SlotSubcategory.deselectable
	}
end

local function buildLayeredSlotSubcategory(LayeredSlotSubcategory, ThumbnailUrl, CurrentAssetType, LayerIndex)
	-- upvalues: SlotTypeModule (copy)
	return {
		nameTranslationKey = LayeredSlotSubcategory.nameTranslationKey,
		icon = LayeredSlotSubcategory.icon,
		thumbnailUrl = ThumbnailUrl,
		assetTypes = LayeredSlotSubcategory.assetTypes,
		editorSubcategory = LayeredSlotSubcategory.editorSubcategory,
		eligibleSubcategories = LayeredSlotSubcategory.eligibleSubcategories,
		currentAssetType = CurrentAssetType,
		hide = LayeredSlotSubcategory.hide,
		deselectable = LayeredSlotSubcategory.deselectable,
		slotType = SlotTypeModule.LayeredSlot,
		layerLimit = LayeredSlotSubcategory.layerLimit,
		layerIndex = LayerIndex
	}
end

local function getHeadShapeFromEquippedAssets(p1)
	local v1 = p1[tostring(Enum.AvatarAssetType.DynamicHead.Value)]
	
	if v1 then
		for _, Value in v1 do
			return if Value.headShape == "Default" then nil else Value.headShape
		end
	end
	return nil
end

local function getClassicFaceOrDynamicHeadThumbnail(p2, p3): string?
	local v2 = p2[if p3 then tostring(Enum.AvatarAssetType.DynamicHead.Value) else tostring(Enum.AvatarAssetType.Face.Value)]
	
	if v2 then
		for i, _ in v2 do
			return `rbxthumb://type=Asset&id={i}&w=150&h=150`
		end
	end
	return nil
end

return function(List, p4)
	-- upvalues: SlotTypeModule (copy), FFlagEnableSlotsHeadShapeThumbnail (copy), getClassicFaceOrDynamicHeadThumbnail (copy)
	local List1 = {}
	local Flag = false
	local Flag1 = false
	local HeadShape = nil
	local Flag3 = nil
	local Flag2 = nil
	
	for _, LayeredSlotSubcategory in List do
		if LayeredSlotSubcategory.slotType == SlotTypeModule.LayeredSlot then
			for i = 0, LayeredSlotSubcategory.layerLimit - 1 do
				Flag3 = false
				
				for _, AssetType in LayeredSlotSubcategory.assetTypes do
					local v3 = p4[tostring(AssetType.Value)]
					
					if v3 ~= nil and next(v3) then
						for i1, Value in v3 do
							if Value.order == i then
								table.insert(List1, {
									nameTranslationKey = LayeredSlotSubcategory.nameTranslationKey,
									icon = LayeredSlotSubcategory.icon,
									thumbnailUrl = `rbxthumb://type=Asset&id={i1}&w=150&h=150`,
									assetTypes = LayeredSlotSubcategory.assetTypes,
									editorSubcategory = LayeredSlotSubcategory.editorSubcategory,
									eligibleSubcategories = LayeredSlotSubcategory.eligibleSubcategories,
									currentAssetType = AssetType,
									hide = LayeredSlotSubcategory.hide,
									deselectable = LayeredSlotSubcategory.deselectable,
									slotType = SlotTypeModule.LayeredSlot,
									layerLimit = LayeredSlotSubcategory.layerLimit,
									layerIndex = i
								})
								Flag3 = true
								break
							end
						end
					end
				end
				if not Flag3 then
					table.insert(List1, {
						thumbnailUrl = nil,
						currentAssetType = nil,
						nameTranslationKey = LayeredSlotSubcategory.nameTranslationKey,
						icon = LayeredSlotSubcategory.icon,
						assetTypes = LayeredSlotSubcategory.assetTypes,
						editorSubcategory = LayeredSlotSubcategory.editorSubcategory,
						eligibleSubcategories = LayeredSlotSubcategory.eligibleSubcategories,
						hide = LayeredSlotSubcategory.hide,
						deselectable = LayeredSlotSubcategory.deselectable,
						slotType = SlotTypeModule.LayeredSlot,
						layerLimit = LayeredSlotSubcategory.layerLimit,
						layerIndex = i
					})
				end
			end
		else
			local AssetTypes = LayeredSlotSubcategory.assetTypes
			local Flag21 = false
			
			for _, AssetType in AssetTypes do
				local v4 = p4[tostring(AssetType.Value)]
				
				if v4 ~= nil and next(v4) then
					if AssetType == Enum.AvatarAssetType.Face then
						Flag1 = true
						continue
					end
					if AssetType == Enum.AvatarAssetType.DynamicHead then
						Flag = true
					end
					for i, _ in v4 do
						local RbxthumbName: string = `rbxthumb://type=Asset&id={i}&w=150&h=150`
						
						if Flag and FFlagEnableSlotsHeadShapeThumbnail then
							local v5 = p4[tostring(Enum.AvatarAssetType.DynamicHead.Value)]
							
							if v5 then
								Flag2 = false
								
								for _, Value1 in v5 do
									HeadShape = if Value1.headShape == "Default" then nil else Value1.headShape
									Flag2 = true
									break
								end
								if not Flag2 then
									HeadShape = nil
								end
							else
								HeadShape = nil
							end
							if HeadShape then
								RbxthumbName = `rbxthumb://type=Asset&id={i}&headshape={HeadShape}&w=150&h=150`
							end
						end
						table.insert(List1, {
							nameTranslationKey = LayeredSlotSubcategory.nameTranslationKey,
							icon = LayeredSlotSubcategory.icon,
							thumbnailUrl = RbxthumbName,
							assetTypes = LayeredSlotSubcategory.assetTypes,
							editorSubcategory = LayeredSlotSubcategory.editorSubcategory,
							eligibleSubcategories = LayeredSlotSubcategory.eligibleSubcategories,
							currentAssetType = AssetType,
							hide = LayeredSlotSubcategory.hide,
							deselectable = LayeredSlotSubcategory.deselectable
						})
						Flag21 = true
					end
				end
			end
			for _, AssetType1 in AssetTypes do
				if AssetType1 == Enum.AvatarAssetType.Face and (Flag or Flag1) then
					table.insert(List1, {
						nameTranslationKey = LayeredSlotSubcategory.nameTranslationKey,
						icon = LayeredSlotSubcategory.icon,
						thumbnailUrl = getClassicFaceOrDynamicHeadThumbnail(p4, Flag),
						assetTypes = LayeredSlotSubcategory.assetTypes,
						editorSubcategory = LayeredSlotSubcategory.editorSubcategory,
						eligibleSubcategories = LayeredSlotSubcategory.eligibleSubcategories,
						currentAssetType = AssetType1,
						hide = LayeredSlotSubcategory.hide,
						deselectable = LayeredSlotSubcategory.deselectable
					})
					Flag21 = true
				end
			end
			if not Flag21 then
				table.insert(List1, {
					thumbnailUrl = nil,
					currentAssetType = nil,
					nameTranslationKey = LayeredSlotSubcategory.nameTranslationKey,
					icon = LayeredSlotSubcategory.icon,
					assetTypes = LayeredSlotSubcategory.assetTypes,
					editorSubcategory = LayeredSlotSubcategory.editorSubcategory,
					eligibleSubcategories = LayeredSlotSubcategory.eligibleSubcategories,
					hide = LayeredSlotSubcategory.hide,
					deselectable = LayeredSlotSubcategory.deselectable
				})
			end
		end
	end
	return List1
end