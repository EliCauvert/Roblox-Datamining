-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConvertApiMomentCommentsModule = require(DataHydration.Moments.Util.convertApiMomentComments)

return function(List)
	-- upvalues: ConvertApiMomentCommentsModule (copy)
	local T = {}
	
	if List == nil then
		return T
	end
	for _, Value in List do
		local FeedItemId = Value.feedItemId
		
		if type(FeedItemId) == "string" and FeedItemId ~= "" then
			local ConvertApiMomentCommentsModuleResult = ConvertApiMomentCommentsModule(Value.comments)
			
			if ConvertApiMomentCommentsModuleResult ~= nil then
				T[FeedItemId] = ConvertApiMomentCommentsModuleResult
			end
		end
	end
	return T
end