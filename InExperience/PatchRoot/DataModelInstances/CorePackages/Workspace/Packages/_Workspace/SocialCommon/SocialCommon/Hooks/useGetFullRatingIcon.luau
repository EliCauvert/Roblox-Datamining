-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local UseGetRatingDisplayByUniverseIdModule = require(script.Parent.useGetRatingDisplayByUniverseId)

return function(p1)
	-- upvalues: UseGetRatingDisplayByUniverseIdModule (copy)
	local UseGetRatingDisplayByUniverseIdModuleResult = UseGetRatingDisplayByUniverseIdModule(if p1 == "" then nil else p1)
	local FullIconVariant = if type(UseGetRatingDisplayByUniverseIdModuleResult) == "table" then UseGetRatingDisplayByUniverseIdModuleResult.fullIconVariant else nil
	local ContentId = if type(FullIconVariant) == "table" then FullIconVariant.contentId else nil
	local AspectRatio = if type(FullIconVariant) == "table" then FullIconVariant.aspectRatio else nil
	
	if type(ContentId) == "string" and ContentId ~= "" and type(AspectRatio) == "number" and AspectRatio > 0 then
		return ContentId, AspectRatio
	else
		return nil, nil
	end
end