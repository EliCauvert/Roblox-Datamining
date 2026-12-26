-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AvatarExperienceCommon)
local ImpressionEnums = require(Parent.AvatarExperienceAnalytics).Enums.ImpressionEnums
local UseCatalogPageMonolithDependenciesModule = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)

return function(Callback, p1)
	-- upvalues: UseCatalogPageMonolithDependenciesModule (copy), ReactModule (copy), ImpressionEnums (copy)
	local CatalogAnalytics = UseCatalogPageMonolithDependenciesModule().catalogAnalytics
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: CatalogAnalytics (copy), p1 (copy), ImpressionEnums (upval), Callback (copy)
		CatalogAnalytics.widgetInteractionV2(p1, ImpressionEnums.ActionType.SEE_ALL)
		
		if Callback then
			Callback()
		end
	end, { Callback, CatalogAnalytics, p1 })
	
	if Callback then
		return UseRefResult, UseResult
	else
		return UseRefResult, nil
	end
end