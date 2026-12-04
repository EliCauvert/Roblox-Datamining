local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local GetRemainingImageAttachmentsModule = require(BuildExperience.Chat.getRemainingImageAttachments)
local GetPhotoAttachmentFlowModule = require(BuildExperience.FilePicker.getPhotoAttachmentFlow)
local UsePickFilesModule = require(script.Parent.usePickFiles)
local PickerOptions = { Source = "Library", MediaTypes = { "Image" } }

return function(p1)
	-- upvalues: ReactModule (copy), GetPhotoAttachmentFlowModule (copy), UsePickFilesModule (copy), PickerOptions (copy), GetRemainingImageAttachmentsModule (copy)
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: GetPhotoAttachmentFlowModule (upval)
		return GetPhotoAttachmentFlowModule() ~= nil
	end, {})
	
	return UsePickFilesModule({
		pickerOptions = PickerOptions,
		remainingCount = GetRemainingImageAttachmentsModule(p1.images),
		onAddPickedFiles = if UseMemoResult then p1.onAddPickedImages else nil
	})
end