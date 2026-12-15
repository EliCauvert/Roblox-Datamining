local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local FIntBuildChatTextFileLoadMaxBytesModule = require(BuildExperience.Flags.FIntBuildChatTextFileLoadMaxBytes)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)
local config = {
	TooLarge = "TooLarge",
	Unavailable = "Unavailable",
	InsufficientStorage = "InsufficientStorage",
	PlatformError = "PlatformError",
	Cancelled = "Cancelled"
}

local function _(): number
	-- upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule (copy)
	return 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule + 3
end

local function readLoadedTextFileAsync(Object)
	-- upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule (copy), GetUtf16LengthModule (copy)
	local config = { sizeBytes = Object:GetSizeBytes() }
	
	if config.sizeBytes == 0 then
		Object:Destroy()
		
		return { status = "Empty" }, config
	end
	if 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule + 3 < config.sizeBytes then
		Object:Destroy()
		
		return { status = "TooLarge" }, config
	end
	local Success, Result = pcall(function()
		-- upvalues: Object (copy), config (copy)
		return Object:ReadBytesAsync(0, config.sizeBytes)
	end)
	Object:Destroy()
	
	if not Success or Result == nil then
		return { status = "ReadFailed" }, config
	end
	local Text = buffer.tostring(Result)
	
	if string.sub(Text, 1, 3) == "﻿" then
		Text = string.sub(Text, 4)
	end
	if Text == "" then
		return { status = "Empty" }, config
	elseif utf8.len(Text) == nil or string.find(Text, "\0", 1, true) ~= nil then
		return { status = "NotText" }, config
	else
		local Utf16LengthModule = GetUtf16LengthModule(Text)
		config.sizeUtf16 = Utf16LengthModule
		
		if FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule < Utf16LengthModule then
			return { status = "TooLarge" }, config
		else
			return { status = "Success", text = Text }, config
		end
	end
end

return function(p1)
	-- upvalues: FFlagBuildChatAttachmentTelemetryModule (copy), FIntBuildChatTextFileLoadMaxBytesModule (copy), FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule (copy), config (copy), readLoadedTextFileAsync (copy), GetUtf16LengthModule (copy)
	local Async = p1:LoadAsync({
		MaxSizeBytes = if FFlagBuildChatAttachmentTelemetryModule then math.max(FIntBuildChatTextFileLoadMaxBytesModule, 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule + 3) else 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule + 3
	})
	local File = Async.File
	
	if Async.Status ~= "Success" or File == nil then
		return { status = config[Async.Status] or "PlatformError" }
	end
	if FFlagBuildChatAttachmentTelemetryModule then
		return readLoadedTextFileAsync(File)
	end
	local SizeBytes = File:GetSizeBytes()
	
	if SizeBytes == 0 then
		File:Destroy()
		
		return { status = "Empty" }
	end
	local Success, Result = pcall(function()
		-- upvalues: File (copy), SizeBytes (copy)
		return File:ReadBytesAsync(0, SizeBytes)
	end)
	File:Destroy()
	
	if not Success or Result == nil then
		return { status = "ReadFailed" }
	end
	local Text = buffer.tostring(Result)
	
	if string.sub(Text, 1, 3) == "﻿" then
		Text = string.sub(Text, 4)
	end
	return if Text == "" then { status = "Empty" } elseif utf8.len(Text) == nil or string.find(Text, "\0", 1, true) ~= nil then { status = "NotText" } elseif FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule < GetUtf16LengthModule(Text) then { status = "TooLarge" } else { status = "Success", text = Text }
end