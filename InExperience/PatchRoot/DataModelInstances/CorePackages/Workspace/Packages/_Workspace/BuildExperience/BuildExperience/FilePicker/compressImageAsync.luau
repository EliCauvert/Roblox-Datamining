-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatPhotoCompressQualityFlagsModule = require(BuildExperience.Flags.FFlagBuildChatPhotoCompressQualityFlags)
local FIntBuildChatPhotoCompressMaxBytesModule: number = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMaxBytes)
local FIntBuildChatPhotoCompressMaxDimensionModule: number = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMaxDimension)
local FIntBuildChatPhotoCompressMinDimensionModule: number = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMinDimension)
local FStringBuildChatPhotoCompressQualityStepsModule = require(BuildExperience.Flags.FStringBuildChatPhotoCompressQualitySteps)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local GetLoadedFileServiceModule = require(script.Parent.getLoadedFileService)
local ParseCompressQualityStepsModule = require(script.Parent.parseCompressQualitySteps)
local ParseCompressQualityStepsModuleResult = if FFlagBuildChatPhotoCompressQualityFlagsModule then ParseCompressQualityStepsModule(FStringBuildChatPhotoCompressQualityStepsModule) or {
	85,
	78,
	70,
	62,
	55
} else {
	85,
	78,
	70,
	62,
	55
}
local FIntBuildChatPhotoCompressMinDimensionModule1 = if FFlagBuildChatPhotoCompressQualityFlagsModule and FIntBuildChatPhotoCompressMinDimensionModule >= 1 then FIntBuildChatPhotoCompressMinDimensionModule else 480
local Data = {
	Encoding = "JPEG",
	MaxDimension = math.max(FIntBuildChatPhotoCompressMinDimensionModule1, FIntBuildChatPhotoCompressMaxDimensionModule),
	SizeLimit = {
		MaxBytes = math.max(1, FIntBuildChatPhotoCompressMaxBytesModule),
		QualitySteps = ParseCompressQualityStepsModuleResult,
		MinDimension = FIntBuildChatPhotoCompressMinDimensionModule1
	}
}
local Data1 = {
	Encoding = "JPEG",
	Quality = ParseCompressQualityStepsModuleResult[#ParseCompressQualityStepsModuleResult],
	MaxDimension = FIntBuildChatPhotoCompressMinDimensionModule1
}

return function(p1)
	-- upvalues: GetLoadedFileServiceModule (copy), Data (copy), FFlagBuildChatAttachmentTelemetryModule (copy), Data1 (copy)
	local LoadedFileServiceModule = GetLoadedFileServiceModule()
	
	if LoadedFileServiceModule == nil then
		return { status = "LoadFailed" }
	end
	local function compressAsync(p2)
		-- upvalues: LoadedFileServiceModule (copy), p1 (copy)
		local Success, Result = pcall(function()
			-- upvalues: LoadedFileServiceModule (upval), p1 (upval), p2 (copy)
			return LoadedFileServiceModule:CompressImageAsync(p1, p2)
		end)
		
		return if Success then Result else nil
	end
	
	local Success, Result = pcall(function()
		-- upvalues: LoadedFileServiceModule (copy), p1 (copy), Data (copy)
		return LoadedFileServiceModule:CompressImageAsync(p1, Data)
	end)
	local Result1 = if Success then Result else nil
	local EncodeAttempts = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
	local IsBudgetUnreachable = not FFlagBuildChatAttachmentTelemetryModule and nil
	
	if Result1 ~= nil and Result1.Status == "SizeLimitUnreachable" then
		if FFlagBuildChatAttachmentTelemetryModule then
			EncodeAttempts = Result1.EncodeAttempts
			IsBudgetUnreachable = true
		end
		local Success1, Result2 = pcall(function()
			-- upvalues: LoadedFileServiceModule (copy), p1 (copy), Data1 (copy)
			return LoadedFileServiceModule:CompressImageAsync(p1, Data1)
		end)
		Result1 = if Success1 then Result2 else nil
		
		if Result1 == nil or Result1.Status ~= "Success" then
			if FFlagBuildChatAttachmentTelemetryModule then
				return { status = "LoadFailed" }, {
					isBudgetUnreachable = true,
					attempts = if EncodeAttempts == nil then nil else EncodeAttempts + 1
				}
			else
				return { status = "LoadFailed" }
			end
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
	elseif Result1.Status ~= "Success" or Content == nil or MimeType == nil then
		return { status = "LoadFailed" }
	else
		local Resolution = Result1.Resolution
		local Data2 = {
			status = "Success",
			content = Content,
			mimeType = MimeType,
			aspectRatio = if Resolution == nil or not (Resolution.Y > 0) then nil else Resolution.X / Resolution.Y
		}
		
		if FFlagBuildChatAttachmentTelemetryModule then
			return Data2, {
				mimeType = MimeType,
				sizeBytes = Result1.SizeBytes,
				resolution = Resolution,
				quality = if IsBudgetUnreachable then Data1.Quality else Result1.Quality,
				attempts = if IsBudgetUnreachable then if EncodeAttempts == nil then nil else EncodeAttempts + 1 else Result1.EncodeAttempts,
				isBudgetUnreachable = IsBudgetUnreachable
			}
		else
			return Data2, nil
		end
	end
end