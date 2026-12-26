-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FoundationModule = require(BuildExperience.Parent.Foundation)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local LibraryTypesModule = require(BuildExperience.Components.Library.LibraryTypes)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local GetResourceAttachmentKindModule = require(BuildExperience.Chat.getResourceAttachmentKind)
local IconName = FoundationModule.Enums.IconName
local ClipboardPencil = IconName.ClipboardPencil
local TextTSerif = IconName.TextTSerif
local Patterns = {
	"/developer-products/",
	"/game-passes/",
	"/experience-subscriptions/"
}

local function isProductUri(Text: string): boolean
	-- upvalues: Patterns (copy)
	for _, Pattern in Patterns do
		if string.find(Text, Pattern, 1, true) ~= nil then
			return true
		end
	end
	return false
end

return {
	PastedText = ClipboardPencil,
	TextFile = TextTSerif,
	fromResourceAttachment = function(p1)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (copy), GetResourceAttachmentKindModule (copy), IconName (copy), ClipboardPencil (copy), TextTSerif (copy), LibraryTypesModule (copy), isProductUri (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy)
		if FFlagBuildChatAttachmentTelemetryModule then
			local ResourceAttachmentKindModule = GetResourceAttachmentKindModule(p1)
			
			return if ResourceAttachmentKindModule == "Object" then IconName.Cube elseif ResourceAttachmentKindModule == "MonetizationProduct" then IconName.Robux elseif ResourceAttachmentKindModule == "PastedText" then ClipboardPencil elseif ResourceAttachmentKindModule == "File" then TextTSerif else IconName.ChainLink
		else
			return if p1.type == "resource_link" then if LibraryTypesModule.isResourceUri(p1.uri) then IconName.Cube elseif isProductUri(p1.uri) then IconName.Robux else IconName.ChainLink elseif PastedTextAttachmentModule.getPastedText(p1) == nil then if PickedTextFileAttachmentModule.getFileName(p1) == nil then IconName.ChainLink else TextTSerif else ClipboardPencil
		end
	end
}