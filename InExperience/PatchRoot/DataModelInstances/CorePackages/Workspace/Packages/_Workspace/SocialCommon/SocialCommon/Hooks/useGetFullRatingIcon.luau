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