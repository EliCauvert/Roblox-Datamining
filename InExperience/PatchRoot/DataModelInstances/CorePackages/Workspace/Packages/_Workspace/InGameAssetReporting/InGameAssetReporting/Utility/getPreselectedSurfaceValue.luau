local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local _ = require(InGameAssetReporting.Analysis.SceneAnalysis)
local IGARReportAnimatedImageEnabledModule = require(InGameAssetReporting.Flags.IGARReportAnimatedImageEnabled)

function getPreselectedSurfaceValue(p1)
	-- upvalues: IGARReportAnimatedImageEnabledModule (copy)
	if p1 == nil then
		return nil
	else
		local ExtractedAssets = p1.extractedAssets
		
		return if #p1.extractedPlayers > 0 then "avatar" elseif #ExtractedAssets.Image > 0 or #ExtractedAssets.Mesh > 0 or #ExtractedAssets.Model > 0 or #ExtractedAssets.Package > 0 or #ExtractedAssets.Video > 0 or IGARReportAnimatedImageEnabledModule and ExtractedAssets.AnimatedImage ~= nil then "item" elseif #ExtractedAssets.Text > 0 then "text" else nil
	end
end

return getPreselectedSurfaceValue