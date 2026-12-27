local FFlagAXBackgroundCycloramaRenderingModule = require(script.Parent.FFlagAXBackgroundCycloramaRendering)
local Success = pcall(function()
	return Enum.AvatarAssetType.AvatarBackground
end)

return require(script.Parent.FFlagAXBackgroundsRoot) and (FFlagAXBackgroundCycloramaRenderingModule and Success)