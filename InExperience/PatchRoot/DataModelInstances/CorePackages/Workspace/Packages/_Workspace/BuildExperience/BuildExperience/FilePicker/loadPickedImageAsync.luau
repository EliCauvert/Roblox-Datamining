local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local FIntBuildChatPhotoMaxFileBytesModule = require(BuildExperience.Flags.FIntBuildChatPhotoMaxFileBytes)
local CompressImageAsyncModule = require(script.Parent.compressImageAsync)
local _ = require(script.Parent.getPhotoAttachmentFlow)
local config = {
	Uncompressed = { ["image/png"] = true, ["image/jpeg"] = true },
	Compressed = {
		["image/png"] = true,
		["image/jpeg"] = true,
		["image/webp"] = true
	}
}

return function(p1, p2)
	-- upvalues: FIntBuildChatPhotoMaxFileBytesModule (copy), config (copy), CompressImageAsyncModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), FIntBuildChatPhotoMaxFileBytesModule (upval)
		return p1:LoadAsync({ MaxSizeBytes = FIntBuildChatPhotoMaxFileBytesModule })
	end)
	
	if not Success then
		return { status = "LoadFailed" }
	end
	local File = Result.File
	
	if Result.Status ~= "Success" or File == nil then
		return {
			status = if Result.Status == "TooLarge" then "TooLarge" else "LoadFailed"
		}
	end
	local MimeType = File:GetMimeType()
	
	if not config[p2][MimeType] then
		File:Destroy()
		
		return { status = "NotSupported" }
	elseif p2 == "Compressed" then
		local CompressImageAsyncModuleResult = CompressImageAsyncModule(File)
		File:Destroy()
		
		return CompressImageAsyncModuleResult
	else
		local Success1, Result1 = pcall(function()
			-- upvalues: File (copy)
			return File:CreateDataModelContentAsync()
		end)
		File:Destroy()
		
		return if Success1 then {
			status = "Success",
			aspectRatio = nil,
			content = Result1,
			mimeType = MimeType
		} else { status = "LoadFailed" }
	end
end