-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local CaptureTypeModule = require(Parent.Enums.CaptureType)
local RetrieveCapturesModule = require(Parent.Thunks.RetrieveCaptures)
local _ = require(Parent.Types)
local FFlagUseRbxstorageInGalleryModule = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScriptModule = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(List)
	-- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScriptModule (copy), FFlagUseRbxstorageInGalleryModule (copy), CaptureTypeModule (copy), CaptureService (copy), RetrieveCapturesModule (copy)
	local List1 = {}
	
	for _, Value in ipairs(List) do
		if FFlagEnableCapturesGalleryRetrievalCoreScriptModule then
			table.insert(List1, Value)
		elseif FFlagUseRbxstorageInGalleryModule and Value.type == CaptureTypeModule.Video then
			table.insert(List1, Value.videoCapture)
		elseif Value.type == CaptureTypeModule.Screenshot then
			table.insert(List1, Value.filePath)
		end
	end
	return function(p1)
		-- upvalues: CaptureService (upval), List1 (copy), RetrieveCapturesModule (upval)
		CaptureService:DeleteCapturesAsync(List1)
		p1:dispatch(RetrieveCapturesModule())
	end
end