-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("InGameAssetReporting").Analysis.SceneAnalysis)

function getPreselectedSurfaceValue(p1)
	if p1 == nil then
		return nil
	else
		local ExtractedAssets = p1.extractedAssets
		
		return if #p1.extractedPlayers > 0 then "avatar" elseif #ExtractedAssets.Image > 0 or #ExtractedAssets.Mesh > 0 or #ExtractedAssets.Model > 0 or #ExtractedAssets.Package > 0 or #ExtractedAssets.Video > 0 then "item" elseif #ExtractedAssets.Text > 0 then "text" else nil
	end
end

return getPreselectedSurfaceValue