local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)
local config = {
	TooLarge = "TooLarge",
	Unavailable = "Unavailable",
	InsufficientStorage = "InsufficientStorage",
	PlatformError = "PlatformError",
	Cancelled = "Cancelled"
}

return function(p1)
	-- upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule (copy), config (copy), GetUtf16LengthModule (copy)
	local Async = p1:LoadAsync({
		MaxSizeBytes = 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule + 3
	})
	local File = Async.File
	
	if Async.Status ~= "Success" or File == nil then
		return { status = config[Async.Status] or "PlatformError" }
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