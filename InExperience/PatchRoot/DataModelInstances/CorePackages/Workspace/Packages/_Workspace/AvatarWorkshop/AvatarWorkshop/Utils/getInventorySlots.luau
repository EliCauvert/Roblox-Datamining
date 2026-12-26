-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FoundationModule = require(AvatarWorkshop.Parent.Foundation)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local InventoryPagesDataModule = require(AvatarWorkshop.Constants.InventoryPagesData)
local InventorySlotsDataModule = require(AvatarWorkshop.Constants.InventorySlotsData)
local _ = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local BodyPartColorsModule = require(script.Parent.BodyPartColors)
local GetEquippedAssetIdsOfTypesModule = require(script.Parent.getEquippedAssetIdsOfTypes)
local CirclePlus = FoundationModule.Enums.IconName.CirclePlus

local function getSlotAssetIds(p1, p2)
	-- upvalues: InventorySlotsDataModule (copy), InventoryPagesDataModule (copy), GetEquippedAssetIdsOfTypesModule (copy)
	local InventorySlotsDataModuleEntry = InventorySlotsDataModule[p1]
	local InventoryPagesDataModuleEntry = InventoryPagesDataModule[p1]
	local EquippedAssetTypes = InventorySlotsDataModuleEntry and InventorySlotsDataModuleEntry.equippedAssetTypes or InventoryPagesDataModuleEntry and InventoryPagesDataModuleEntry.assetTypes
	
	if EquippedAssetTypes == nil then
		return {}
	end
	local Numbers = {}
	
	for _, Value in GetEquippedAssetIdsOfTypesModule(p2, EquippedAssetTypes) do
		local Number: number? = tonumber(Value)
		
		if Number then
			table.insert(Numbers, Number)
		end
	end
	return Numbers
end

return function(p3, p4)
	-- upvalues: InventorySlotsDataModule (copy), CirclePlus (copy), BodyPartColorsModule (copy), getSlotAssetIds (copy)
	local InventorySlotsDataModuleEntry = InventorySlotsDataModule[p3]
	local PlaceholderIcon = if InventorySlotsDataModuleEntry then InventorySlotsDataModuleEntry.placeholderIcon else CirclePlus
	local Data = {
		slotType = "Asset",
		content = { placeholderIcon = PlaceholderIcon }
	}
	
	if p4 == nil then
		return { Data }
	end
	if InventorySlotsDataModuleEntry and InventorySlotsDataModuleEntry.showsBody then
		local HumanoidDescription = p4.humanoidDescription
		
		return {
			{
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
		}
	end
	if InventorySlotsDataModuleEntry and InventorySlotsDataModuleEntry.showsSkinColors then
		return {
			{
				slotType = "SkinColor",
				content = {
					skinColors = BodyPartColorsModule.getColors(p4.humanoidDescription)
				}
			}
		}
	end
	local SlotAssetIds = getSlotAssetIds(p3, p4)
	
	if #SlotAssetIds == 0 then
		return { Data }
	end
	local List = {}
	
	for _, SlotAssetId in SlotAssetIds do
		table.insert(List, {
			slotType = "Asset",
			content = { assetId = SlotAssetId, placeholderIcon = PlaceholderIcon }
		})
	end
	return List
end