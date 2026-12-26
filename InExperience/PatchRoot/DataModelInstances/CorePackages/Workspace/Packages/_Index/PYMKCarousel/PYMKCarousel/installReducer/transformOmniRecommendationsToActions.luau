-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local Parent = PYMKCarousel.Parent
local Llama = require(PYMKCarousel.dependencies).llama
local SocialCommonModule = require(Parent.SocialCommon)
local _ = require(PYMKCarousel.Common.OmniTypes)
local GetRecommendationsMetadataModule = require(script.Parent.getRecommendationsMetadata)
local ContextualInfoTypes = SocialCommonModule.Enums.ContextualInfoTypes

local function v7(p1, TreatmentType)
	-- upvalues: Llama (copy)
	local Sorts = p1.sorts or {}
	local Where = Llama.List.findWhere(Sorts, function(p2): boolean
		-- upvalues: TreatmentType (copy)
		return p2.treatmentType == TreatmentType
	end)
	
	return if Where then Sorts[Where] else nil
end

return function(List, p1, Callback1, Callback)
	-- upvalues: GetRecommendationsMetadataModule (copy), v7 (copy), Llama (copy), ContextualInfoTypes (copy)
	local PushResult = {}
	local ContentType = p1.contentType
	local TreatmentType = p1.treatmentType
	
	for _, Value in pairs(List) do
		local RecommendationsMetadataModule = GetRecommendationsMetadataModule(Value, ContentType)
		local v1 = v7(Value, TreatmentType)
		local Recommendations = if v1 then v1.recommendations or {} else {}
		
		if #Recommendations ~= 0 then
			if Callback then
				PushResult = Llama.List.push(PushResult, Callback(v1, RecommendationsMetadataModule))
			end
			PushResult = Llama.List.reduce(Recommendations, function(p2, p3, p4)
				-- upvalues: ContextualInfoTypes (upval), RecommendationsMetadataModule (copy), Callback1 (copy), Llama (upval)
				local RecommendationsMetadataModuleEntry = RecommendationsMetadataModule[if p3.contentMetadata.contextType == ContextualInfoTypes.Contacts then p3.contentStringId else tostring(p3.contentId)]
				local ContentMetadata = p3.contentMetadata
				
				if not RecommendationsMetadataModuleEntry then
					return p2
				elseif Callback1 then
					return Llama.List.push(p2, Callback1(RecommendationsMetadataModuleEntry, p4, ContentMetadata))
				else
					return p2
				end
			end, PushResult)
		end
	end
	return PushResult
end