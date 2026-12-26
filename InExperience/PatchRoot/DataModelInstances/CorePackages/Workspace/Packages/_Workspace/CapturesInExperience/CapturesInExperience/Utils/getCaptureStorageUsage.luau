-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CaptureService = game:GetService("CaptureService")
local Parent = script.Parent.Parent
local CaptureTypeModule = require(Parent.Enums.CaptureType)
local _ = require(Parent.Types)
local FFlagUseRbxstorageInGalleryModule = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScriptModule = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

function formatBytes(A: number): string
	local List = {
		"Bytes",
		"KB",
		"MB",
		"GB",
		"TB"
	}
	local Floored = math.floor(math.log(A) / 6.931471805599453)
	local Value = A / math.pow(1024, Floored)
	local Template = "%.2f%s"
	
	if Floored <= 2 then
		Value = math.round(Value)
		Template = "%d%s"
	end
	if List[Floored + 1] then
		return string.format(Template, Value, List[Floored + 1])
	else
		return ""
	end
end

return function(List)
	-- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScriptModule (copy), FFlagUseRbxstorageInGalleryModule (copy), CaptureTypeModule (copy), CaptureService (copy)
	if #List == 0 then return end
	local FilePaths = {}
	
	if not FFlagEnableCapturesGalleryRetrievalCoreScriptModule then
		for _, Value in ipairs(List) do
			if not FFlagUseRbxstorageInGalleryModule or Value.type ~= CaptureTypeModule.Video then
				table.insert(FilePaths, Value.filePath)
			end
		end
	end
	local _, Result = pcall(function()
		-- upvalues: CaptureService (upval), FilePaths (copy)
		return CaptureService:GetCaptureStorageSizeAsync(FilePaths)
	end)
	
	return formatBytes(Result)
end