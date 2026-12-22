local _ = script:FindFirstAncestor("PageRuntime").Parent

local function _(p1): string
	return if type(p1) == "number" then "n" elseif type(p1) == "boolean" then "b" else "s"
end

return function(p1, p2): string?
	local RequestFields = if p1 then p1.requestFields else nil
	
	if RequestFields == nil then
		return nil
	end
	local List = {}
	
	for _, requestField in RequestFields do
		if requestField.routeParameter ~= nil then
			table.insert(List, requestField.routeParameter)
		end
	end
	if #List == 0 then
		return nil
	end
	table.sort(List)
	local Text = ""
	local v1 = nil
	
	for _, value in List do
		if value ~= v1 then
			local v2 = if p2 then p2[value] else nil
			Text ..= if v2 == nil then `#{value}=-` else `#{value}={if type(v2) == "number" then "n" elseif type(v2) == "boolean" then "b" else "s"}{#tostring(v2)}:{tostring(v2)}`
			v1 = value
		end
	end
	return Text
end