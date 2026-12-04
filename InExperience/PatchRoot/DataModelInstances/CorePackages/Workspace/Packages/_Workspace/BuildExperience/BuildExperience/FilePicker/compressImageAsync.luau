local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local FIntBuildChatPhotoCompressMaxBytesModule: number = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMaxBytes)
local FIntBuildChatPhotoCompressMaxDimensionModule: number = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMaxDimension)
local GetLoadedFileServiceModule = require(script.Parent.getLoadedFileService)
local QualitySteps = {
	85,
	78,
	70,
	62,
	55
}
local config = {
	Encoding = "JPEG",
	MaxDimension = math.max(480, FIntBuildChatPhotoCompressMaxDimensionModule),
	SizeLimit = {
		MinDimension = 480,
		MaxBytes = math.max(1, FIntBuildChatPhotoCompressMaxBytesModule),
		QualitySteps = QualitySteps
	}
}
local config1 = {
	Encoding = "JPEG",
	MaxDimension = 480,
	Quality = QualitySteps[#QualitySteps]
}

return function(p1)
	-- upvalues: GetLoadedFileServiceModule (copy), config (copy), config1 (copy)
	local LoadedFileServiceModule = GetLoadedFileServiceModule()
	
	if LoadedFileServiceModule == nil then
		return { status = "LoadFailed" }
	end
	local function _(p2)
		-- upvalues: LoadedFileServiceModule (copy), p1 (copy)
		local Success, Result = pcall(function()
			-- upvalues: LoadedFileServiceModule (upval), p1 (upval), p2 (copy)
			return LoadedFileServiceModule:CompressImageAsync(p1, p2)
		end)
		
		return if Success then Result else nil
	end
	
	local Success, Result = pcall(function()
		-- upvalues: LoadedFileServiceModule (copy), p1 (copy), config (copy)
		return LoadedFileServiceModule:CompressImageAsync(p1, config)
	end)
	local Result1 = if Success then Result else nil
	
	if Result1 ~= nil and Result1.Status == "SizeLimitUnreachable" then
		local Success1, Result2 = pcall(function()
			-- upvalues: LoadedFileServiceModule (copy), p1 (copy), config1 (copy)
			return LoadedFileServiceModule:CompressImageAsync(p1, config1)
		end)
		Result1 = if Success1 then Result2 else nil
		
		if Result1 == nil or Result1.Status ~= "Success" then
			return { status = "LoadFailed" }
		end
	end
	if Result1 == nil then
		return { status = "LoadFailed" }
	end
	local Content = Result1.Content
	local MimeType = Result1.MimeType
	
	if Result1.Status == "UnsupportedFormat" then
		return { status = "NotSupported" }
	elseif Result1.Status == "TooLarge" then
		return { status = "TooLarge" }
	elseif Result1.Status == "Success" and Content ~= nil and MimeType ~= nil then
		local Resolution = Result1.Resolution
		
		return {
			status = "Success",
			content = Content,
			mimeType = MimeType,
			aspectRatio = if Resolution == nil or Resolution.Y <= 0 then nil else Resolution.X / Resolution.Y
		}
	else
		return { status = "LoadFailed" }
	end
end