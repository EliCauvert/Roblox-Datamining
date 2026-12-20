local _ = script:FindFirstAncestor("SponsoredTile").Parent
local HttpService = game:GetService("HttpService")

return function()
	-- upvalues: HttpService (copy)
	local t = {}
	
	return function(p1, p2, p3, p4)
		-- upvalues: t (copy), HttpService (upval)
		local NativeAdData = p3.native_ad_data
		local Text: string = `{p1}:{p2}:{p3.universe_id or ""}:{if typeof(NativeAdData) == "string" then NativeAdData else ""}`
		local Entry = t[Text]
		
		if Entry == nil then
			Entry = HttpService:GenerateGUID(false):lower()
			t[Text] = Entry
		end
		return Entry, if typeof(NativeAdData) == "string" and NativeAdData ~= "" then NativeAdData else nil, if p4 == "universe" then "Game" elseif p4 == "ad_link" then "AdLink" else nil
	end
end