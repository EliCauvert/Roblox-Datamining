-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local FIntBuildChatPhotoMaxFileBytesModule = require(BuildExperience.Flags.FIntBuildChatPhotoMaxFileBytes)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local CompressImageAsyncModule = require(script.Parent.compressImageAsync)
local _ = require(script.Parent.getPhotoAttachmentFlow)
local Config = {
	Uncompressed = { ["image/png"] = true, ["image/jpeg"] = true },
	Compressed = {
		["image/png"] = true,
		["image/jpeg"] = true,
		["image/webp"] = true
	}
}

return function(p1, p2, Callback: () -> ())
	-- upvalues: FIntBuildChatPhotoMaxFileBytesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), Config (copy), CompressImageAsyncModule (copy)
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
	local Data = if FFlagBuildChatAttachmentTelemetryModule then { sizeBytes = File:GetSizeBytes() } else nil
	local MimeType = File:GetMimeType()
	
	if Config[p2][MimeType] then
		if p2 == "Compressed" then
			if not FFlagBuildChatAttachmentTelemetryModule or Data == nil then
				local CompressImageAsyncModuleResult = CompressImageAsyncModule(File)
				File:Destroy()
				
				return CompressImageAsyncModuleResult
			end
			if Callback ~= nil then
				Callback()
			end
			local ClockTime = os.clock()
			local CompressImageAsyncModuleResult, CompressImageAsyncModuleResult2 = CompressImageAsyncModule(File)
			Data.compressSeconds = os.clock() - ClockTime
			Data.encoding = CompressImageAsyncModuleResult2
			File:Destroy()
			
			return CompressImageAsyncModuleResult, Data
		else
			local Success1, Result1 = pcall(function()
				-- upvalues: File (copy)
				return File:CreateDataModelContentAsync()
			end)
			File:Destroy()
			
			if Success1 then
				if FFlagBuildChatAttachmentTelemetryModule then
					return {
						status = "Success",
						aspectRatio = nil,
						content = Result1,
						mimeType = MimeType
					}, Data
				else
					return {
						status = "Success",
						aspectRatio = nil,
						content = Result1,
						mimeType = MimeType
					}
				end
			elseif FFlagBuildChatAttachmentTelemetryModule then
				return { status = "LoadFailed" }, Data
			else
				return { status = "LoadFailed" }
			end
		end
	else
		File:Destroy()
		
		if FFlagBuildChatAttachmentTelemetryModule then
			return { status = "NotSupported" }, Data
		else
			return { status = "NotSupported" }
		end
	end
end