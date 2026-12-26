-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Map = {
	["catalog/sponsored-items"] = "avatar_experience_sponsored_items",
	["marketplace-widgets/v1/widgets?requestId"] = "avatar_experience_marketplace_widgets",
	["v3/outfits"] = "avatar_experience_outfits",
	["catalog/items/details"] = "avatar_experience_item_details",
	["recommendations/user-inventory"] = "avatar_experience_recommended_user_inventory",
	["v1/purchases/products"] = "avatar_experience_purchase_product",
	["autocomplete-avatar/v2/suggest"] = "avatar_experience_auto_complete",
	["topic/get-topics"] = "avatar_experience_get_topics",
	["widgets/search"] = "avatar_experience_widget_search",
	["widgets/hydrate"] = "avatar_experience_widget_hydrate",
	["marketplace-widgets/v1/pills"] = "avatar_experience_catalog_categories"
}
local Module = {
	isSuccessStatusCode = function(_, A: number): boolean
		return A >= 200 and A < 300
	end
}

function Module.getMatchingName(Text: string, p1): string
	-- upvalues: Module (copy), Map (copy)
	local v1: string? = nil
	local Text1 = tostring(p1)
	local ApiSuccess: string = if Module:isSuccessStatusCode(p1) then "api_success_" else "api_error_"
	
	for i, Value in Map do
		if string.find(Text, i, 1, true) then
			v1 = ApiSuccess .. Value .. "_" .. Text1
			
			return v1
		end
	end
	return v1
end

function Module.sendStatusCodeCounter(p2, p3, RbxAnalyticsService)
	-- upvalues: Module (copy)
	if not RbxAnalyticsService then
		RbxAnalyticsService = game:GetService("RbxAnalyticsService")
	end
	local MatchingName = Module.getMatchingName(p2, p3)
	
	if MatchingName and RbxAnalyticsService then
		RbxAnalyticsService:ReportCounter(MatchingName, 1)
	end
end

return Module