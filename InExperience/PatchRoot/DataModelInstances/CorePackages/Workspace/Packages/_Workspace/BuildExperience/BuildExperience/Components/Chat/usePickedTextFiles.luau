local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local GetRemainingResourceAttachmentsModule = require(BuildExperience.Chat.getRemainingResourceAttachments)
local UsePickFilesModule = require(script.Parent.usePickFiles)
local PickerOptions = {
	Source = "Files",
	Extensions = { "txt", "md" },
	MimeTypes = { "text/plain", "text/markdown" }
}

return function(p1)
	-- upvalues: UsePickFilesModule (copy), PickerOptions (copy), GetRemainingResourceAttachmentsModule (copy)
	return UsePickFilesModule({
		pickerOptions = PickerOptions,
		remainingCount = GetRemainingResourceAttachmentsModule(p1.resourceAttachments),
		onAddPickedFiles = p1.onAddPickedTextFiles
	})
end