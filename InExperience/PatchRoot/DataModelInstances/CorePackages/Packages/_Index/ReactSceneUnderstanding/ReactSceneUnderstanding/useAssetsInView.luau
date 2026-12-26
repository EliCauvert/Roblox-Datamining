-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local _ = require(ReactSceneUnderstanding.Parent.SceneUnderstanding)
local SceneAnalysisContextModule = require(ReactSceneUnderstanding.SceneAnalysisContext)
local UseSourceAssetsModule = require(ReactSceneUnderstanding.useSourceAssets)

return function(p1)
	-- upvalues: SceneAnalysisContextModule (copy), UseSourceAssetsModule (copy)
	local UseResult = SceneAnalysisContextModule.use()
	
	return UseSourceAssetsModule({
		viewportQueryOptions = if p1 then p1 else UseResult.viewportQueryOptions
	}).assetsInView
end