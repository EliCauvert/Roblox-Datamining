local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.ChatCore)
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local IconName = FoundationModule.Enums.IconName

local function _(p1)
	return if p1.type == "resource_link" then p1.name else p1.resource.uri
end

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), Chip (copy), ChipSize (copy), IconName (copy), ChipVariant (copy), View (copy)
	local TestId = Frame.testId or "ChatUI.ResourceAttachmentList"
	local ItemTestIdPrefix = Frame.itemTestIdPrefix or `{TestId}.Attachment`
	local Elements = {}
	local NoOnActivateAttachment = Frame.onActivateAttachment == nil
	for LayoutOrder, attachment in Frame.attachments do
		local OnRemoveFunction = Frame.onRemove
		local OnActivateAttachmentFunction = Frame.onActivateAttachment
		Elements[`Attachment{LayoutOrder}`] = ReactModule.createElement(Chip, {
			LayoutOrder = LayoutOrder,
			onActivated = if NoOnActivateAttachment then nil else function()
				-- upvalues: OnActivateAttachmentFunction (copy), LayoutOrder (copy)
				if OnActivateAttachmentFunction ~= nil then
					OnActivateAttachmentFunction(LayoutOrder)
				end
			end,
			Selectable = not NoOnActivateAttachment and nil,
			size = ChipSize.Small,
			text = if attachment.type == "resource_link" then attachment.name else attachment.resource.uri,
			trailing = if OnRemoveFunction == nil then nil else {
				iconName = IconName.X,
				onActivated = function()
					-- upvalues: OnRemoveFunction (copy), LayoutOrder (copy)
					OnRemoveFunction(LayoutOrder)
				end
			},
			variant = ChipVariant.Standard,
			testId = `{ItemTestIdPrefix}.{LayoutOrder}`
		})
	end
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["row wrap gap-small size-full-0 auto-y"] = true,
			["align-x-right"] = Frame.alignRight == true
		},
		testId = TestId
	}, Elements)
end)