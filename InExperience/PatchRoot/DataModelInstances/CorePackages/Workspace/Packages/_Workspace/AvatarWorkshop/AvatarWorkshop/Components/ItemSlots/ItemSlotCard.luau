-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local ItemSlotCardBaseModule = require(script.Parent.ItemSlotCardBase)
local AssetSlotModule = require(script.Parent.AssetSlot)
local BodySlotModule = require(script.Parent.BodySlot)
local SkinColorSlotModule = require(script.Parent.SkinColorSlot)

return function(Frame)
	-- upvalues: ReactModule (copy), AssetSlotModule (copy), BodySlotModule (copy), SkinColorSlotModule (copy), ItemSlotCardBaseModule (copy)
	local Element = nil
	local NoAssetId = false
	
	if Frame.slotType == "Asset" then
		local SlotContent = Frame.slotContent
		Element = ReactModule.createElement(AssetSlotModule, {
			assetId = SlotContent.assetId,
			placeholderIcon = SlotContent.placeholderIcon
		})
		NoAssetId = SlotContent.assetId == nil
	elseif Frame.slotType == "Body" then
		local SlotContent = Frame.slotContent
		Element = ReactModule.createElement(BodySlotModule, {
			head = SlotContent.head,
			torso = SlotContent.torso,
			rightArm = SlotContent.rightArm,
			leftArm = SlotContent.leftArm,
			rightLeg = SlotContent.rightLeg,
			leftLeg = SlotContent.leftLeg
		})
	elseif Frame.slotType == "SkinColor" then
		Element = ReactModule.createElement(SkinColorSlotModule, { skinColors = Frame.slotContent.skinColors })
	end
	return ReactModule.createElement(ItemSlotCardBaseModule, {
		title = Frame.text,
		selected = Frame.selected,
		transparent = NoAssetId,
		onActivated = function()
			-- upvalues: Frame (copy)
			Frame.onActivated(Frame.id)
		end,
		LayoutOrder = Frame.LayoutOrder
	}, { SlotContent = Element })
end