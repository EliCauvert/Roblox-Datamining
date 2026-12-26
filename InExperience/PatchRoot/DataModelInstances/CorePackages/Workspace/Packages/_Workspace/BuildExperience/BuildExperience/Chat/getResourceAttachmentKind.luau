-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.chatTypes)
local LibraryTypesModule = require(script:FindFirstAncestor("BuildExperience").Components.Library.LibraryTypes)
local PastedTextAttachmentModule = require(script.Parent.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(script.Parent.pickedTextFileAttachment)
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

return function(p1): string
	-- upvalues: LibraryTypesModule (copy), isProductUri (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy)
	return if p1.type == "resource_link" then if LibraryTypesModule.isResourceUri(p1.uri) then "Object" elseif isProductUri(p1.uri) then "MonetizationProduct" else "Other" elseif PastedTextAttachmentModule.getPastedText(p1) == nil then if PickedTextFileAttachmentModule.getFileName(p1) == nil then "Other" else "File" else "PastedText"
end