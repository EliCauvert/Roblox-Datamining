local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FoundationModule = require(AvatarWorkshop.Parent.Foundation)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local FFlagAvatarWorkshopSlotsHeadShapeModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopSlotsHeadShape)
local InventoryPagesDataModule = require(AvatarWorkshop.Constants.InventoryPagesData)
local InventorySlotsDataModule = require(AvatarWorkshop.Constants.InventorySlotsData)
local _ = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local BodyPartColorsModule = require(script.Parent.BodyPartColors)
local HumanoidDescriptionAssetsModule = require(script.Parent.HumanoidDescriptionAssets)
local GetEquippedAssetIdsOfTypesModule = require(script.Parent.getEquippedAssetIdsOfTypes)
local IconName = FoundationModule.Enums.IconName
local Inventory = ScreensModule.Inventory
local CirclePlus = IconName.CirclePlus

local function _(p1)
	-- upvalues: HumanoidDescriptionAssetsModule (copy)
	local HeadPartDescription = HumanoidDescriptionAssetsModule.getHeadPartDescription(p1)
	local HeadShape = if HeadPartDescription then HeadPartDescription.HeadShape else ""
	
	return if HeadShape == "" or HeadShape == "Default" then nil else HeadShape
end

local function getSlotAssetIds(Head, p1)
	-- upvalues: InventorySlotsDataModule (copy), InventoryPagesDataModule (copy), GetEquippedAssetIdsOfTypesModule (copy)
	local InventorySlotsDataModuleEntry = InventorySlotsDataModule[Head]
	local InventoryPagesDataModuleEntry = InventoryPagesDataModule[Head]
	local EquippedAssetTypes = InventorySlotsDataModuleEntry and InventorySlotsDataModuleEntry.equippedAssetTypes or InventoryPagesDataModuleEntry and InventoryPagesDataModuleEntry.assetTypes
	
	if EquippedAssetTypes == nil then
		return {}
	end
	local List = {}
	
	for _, value in GetEquippedAssetIdsOfTypesModule(p1, EquippedAssetTypes) do
		local Number: number? = tonumber(value)
		
		if Number then
			table.insert(List, Number)
		end
	end
	return List
end

return function(Head, p2)
	-- upvalues: InventorySlotsDataModule (copy), CirclePlus (copy), FFlagAvatarWorkshopSlotsHeadShapeModule (copy), HumanoidDescriptionAssetsModule (copy), BodyPartColorsModule (copy), getSlotAssetIds (copy), Inventory (copy)
	local InventorySlotsDataModuleEntry = InventorySlotsDataModule[Head]
	local PlaceholderIcon = if InventorySlotsDataModuleEntry then InventorySlotsDataModuleEntry.placeholderIcon else CirclePlus
	local config = {
		slotType = "Asset",
		content = { placeholderIcon = PlaceholderIcon }
	}
	
	if p2 == nil then
		return { config }
	end
	if InventorySlotsDataModuleEntry and InventorySlotsDataModuleEntry.showsBody then
		local HumanoidDescription = p2.humanoidDescription
		local config1 = {
			slotType = "Body",
			content = {
				head = HumanoidDescription.Head,
				torso = HumanoidDescription.Torso,
				rightArm = HumanoidDescription.RightArm,
				leftArm = HumanoidDescription.LeftArm,
				rightLeg = HumanoidDescription.RightLeg,
				leftLeg = HumanoidDescription.LeftLeg
			}
		}
		
		if FFlagAvatarWorkshopSlotsHeadShapeModule then
			local HeadPartDescription = HumanoidDescriptionAssetsModule.getHeadPartDescription(HumanoidDescription)
			local HeadShape = if HeadPartDescription then HeadPartDescription.HeadShape else ""
			config1.content.headShape = if HeadShape == "" or HeadShape == "Default" then nil else HeadShape
		end
		return { config1 }
	else
		if InventorySlotsDataModuleEntry and InventorySlotsDataModuleEntry.showsSkinColors then
			return {
				{
					slotType = "SkinColor",
					content = {
						skinColors = BodyPartColorsModule.getColors(p2.humanoidDescription)
					}
				}
			}
		end
		local SlotAssetIds = getSlotAssetIds(Head, p2)
		
		if #SlotAssetIds == 0 then
			return { config }
		end
		local List = {}
		
		for _, slotAssetId in SlotAssetIds do
			table.insert(List, {
				slotType = "Asset",
				content = { assetId = slotAssetId, placeholderIcon = PlaceholderIcon }
			})
		end
		if FFlagAvatarWorkshopSlotsHeadShapeModule and Head == Inventory.Body.Head then
			local HeadPartDescription = HumanoidDescriptionAssetsModule.getHeadPartDescription(p2.humanoidDescription)
			local HeadShape = if HeadPartDescription then HeadPartDescription.HeadShape else ""
			local HeadShape1 = if HeadShape == "" or HeadShape == "Default" then nil else HeadShape
			for _, value in List do
				value.content.headShape = HeadShape1
			end
		end
		return List
	end
end