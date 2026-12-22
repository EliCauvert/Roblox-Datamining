local _ = script:FindFirstAncestor("AppPolicy").Parent

return function(p1, p2)
	if p2.FStringDebugMomentsFeatureList ~= "" then
		return string.split(p2.FStringDebugMomentsFeatureList, ",")
	end
	local MomentsFeatureList = p1.policy("MomentsFeatureList", false)
	local List = {}
	
	if type(MomentsFeatureList) ~= "table" then
		return List
	end
	for i, value in MomentsFeatureList do
		if type(i) == "number" and type(value) == "string" then
			table.insert(List, value)
		end
	end
	return List
end