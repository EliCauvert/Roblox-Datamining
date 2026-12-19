return function(p1, Text: string, Callback)
	local List = {}
	local List1 = {}
	local List2 = {}
	
	if Text == nil then
		for _, subtab in p1.subtabs do
			if Callback(subtab.route) then
				table.insert(List, subtab)
			end
		end
		return List, List1, List2
	else
		if type(Text) ~= "string" then
			table.insert(List1, (tostring(Text)))
			
			return List, List1, List2
		end
		local t = {}
		local v1 = nil
		
		for _, value in string.split(Text, ",") do
			local Match: string = string.match(value, "^%s*(.-)%s*$") or ""
			
			if #Match ~= 0 then
				if t[Match] then
					table.insert(List2, Match)
					continue
				end
				t[Match] = true
				v1 = nil
				
				for _, subtab1 in p1.subtabs do
					if subtab1.route == Match then
						v1 = subtab1
						break
					end
				end
				if v1 == nil then
					table.insert(List1, Match)
				elseif Callback(v1.route) then
					table.insert(List, v1)
				end
			end
		end
		return List, List1, List2
	end
end