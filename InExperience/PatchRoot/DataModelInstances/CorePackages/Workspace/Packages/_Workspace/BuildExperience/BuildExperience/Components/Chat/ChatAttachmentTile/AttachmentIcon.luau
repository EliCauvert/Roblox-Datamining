local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local LibraryTypesModule = require(BuildExperience.Components.Library.LibraryTypes)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local IconName = require(BuildExperience.Parent.Foundation).Enums.IconName
local ClipboardPencil = IconName.ClipboardPencil
local TextTSerif = IconName.TextTSerif
local Patterns = {
	"/developer-products/",
	"/game-passes/",
	"/experience-subscriptions/"
}

local function isProductUri(Text: string): boolean
	-- upvalues: Patterns (copy)
	for _, pattern in Patterns do
		if string.find(Text, pattern, 1, true) ~= nil then
			return true
		end
	end
	return false
end

return {
	PastedText = ClipboardPencil,
	TextFile = TextTSerif,
	fromResourceAttachment = function(p1)
		-- upvalues: LibraryTypesModule (copy), IconName (copy), isProductUri (copy), PastedTextAttachmentModule (copy), ClipboardPencil (copy), PickedTextFileAttachmentModule (copy), TextTSerif (copy)
		return if p1.type == "resource_link" then if LibraryTypesModule.isResourceUri(p1.uri) then IconName.Cube elseif isProductUri(p1.uri) then IconName.Robux else IconName.ChainLink elseif PastedTextAttachmentModule.getPastedText(p1) == nil then if PickedTextFileAttachmentModule.getFileName(p1) == nil then IconName.ChainLink else TextTSerif else ClipboardPencil
	end
}