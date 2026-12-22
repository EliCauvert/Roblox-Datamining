local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent

return table.freeze({
	objectOf = function(p1)
		return if typeof(p1) == "table" then p1 else nil
	end,
	field = function(p1, p2)
		local v1 = if typeof(p1) == "table" then p1 else nil
		
		return if v1 == nil then nil else v1[p2]
	end,
	textField = function(p1, p2)
		local v1 = if typeof(p1) == "table" then p1 else nil
		local v2 = if v1 == nil then nil else v1[p2]
		
		return if typeof(v2) == "string" then v2 else nil
	end,
	valuesOf = function(List)
		local List1 = {}
		
		if typeof(List) == "table" then
			for _, value in List do
				table.insert(List1, value)
			end
		end
		return List1
	end
})