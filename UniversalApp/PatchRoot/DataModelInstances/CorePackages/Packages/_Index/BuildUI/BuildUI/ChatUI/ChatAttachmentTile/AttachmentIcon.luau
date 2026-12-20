local BuildUI = script:FindFirstAncestor("BuildUI")
local ChatCoreModule = require(BuildUI.ChatCore)
local IconName = require(BuildUI.Parent.Foundation).Enums.IconName
local PastedTextAttachment = ChatCoreModule.pastedTextAttachment
local PickedTextFileAttachment = ChatCoreModule.pickedTextFileAttachment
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

local function _(Text: string): boolean
	-- upvalues: ChatCoreModule (copy)
	return string.sub(Text, 1, #ChatCoreModule.DataModelPath.URI_PREFIX) == ChatCoreModule.DataModelPath.URI_PREFIX or string.sub(Text, 1, 6) == "rbx://"
end

return {
	PastedText = ClipboardPencil,
	TextFile = TextTSerif,
	fromResourceAttachment = function(p1)
		-- upvalues: ChatCoreModule (copy), IconName (copy), isProductUri (copy), PastedTextAttachment (copy), ClipboardPencil (copy), PickedTextFileAttachment (copy), TextTSerif (copy)
		if p1.type == "resource_link" then
			local Uri: string = p1.uri
			local IsSegmentMatch: boolean = string.sub(Uri, 1, #ChatCoreModule.DataModelPath.URI_PREFIX) == ChatCoreModule.DataModelPath.URI_PREFIX or string.sub(Uri, 1, 6) == "rbx://"
			
			return if IsSegmentMatch or string.sub(p1.uri, 1, 9) == "rbxassetid" or string.find(p1.uri, "/library/", 1, true) ~= nil then IconName.Cube elseif isProductUri(p1.uri) then IconName.Robux else IconName.ChainLink
		else
			return if PastedTextAttachment.getPastedText(p1) == nil then if PickedTextFileAttachment.getFileName(p1) == nil then IconName.ChainLink else TextTSerif else ClipboardPencil
		end
	end
}