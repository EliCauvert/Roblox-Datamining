local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local ItemSlotCardBaseModule = require(script.Parent.ItemSlotCardBase)
local AssetSlotModule = require(script.Parent.AssetSlot)
local BodySlotModule = require(script.Parent.BodySlot)
local SkinColorSlotModule = require(script.Parent.SkinColorSlot)
local FFlagAvatarWorkshopSlotsHeadShapeModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopSlotsHeadShape)

return function(Frame)
	-- upvalues: ReactModule (copy), AssetSlotModule (copy), FFlagAvatarWorkshopSlotsHeadShapeModule (copy), BodySlotModule (copy), SkinColorSlotModule (copy), ItemSlotCardBaseModule (copy)
	local Element = nil
	local NoAssetId = false
	
	if Frame.slotType == "Asset" then
		local SlotContent = Frame.slotContent
		Element = ReactModule.createElement(AssetSlotModule, {
			assetId = SlotContent.assetId,
			placeholderIcon = SlotContent.placeholderIcon,
			headShape = if FFlagAvatarWorkshopSlotsHeadShapeModule then SlotContent.headShape else nil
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
			leftLeg = SlotContent.leftLeg,
			headShape = if FFlagAvatarWorkshopSlotsHeadShapeModule then SlotContent.headShape else nil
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