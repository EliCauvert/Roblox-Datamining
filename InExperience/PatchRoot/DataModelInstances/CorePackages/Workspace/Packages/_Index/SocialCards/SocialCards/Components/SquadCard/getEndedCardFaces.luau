return function(p1, p2, p3)
	local List = {}
	local t = {}
	
	local function _(p4)
		-- upvalues: t (copy), p3 (copy), List (copy)
		local Number: number? = tonumber(p4)
		
		if Number == nil or t[Number] then return end
		t[Number] = true
		
		if p3 == nil or p3[tostring(Number)] ~= true then
			table.insert(List, Number)
			
			return
		end
	end
	
	if p2 ~= nil then
		local Number: number? = tonumber(p2)
		
		if Number ~= nil and not t[Number] then
			t[Number] = true
			
			if p3 == nil or p3[tostring(Number)] ~= true then
				table.insert(List, Number)
			end
		end
	end
	local P0 = p1 or {}
	for _, value in P0 do
		if #List >= 4 then break end
		local Number: number? = tonumber(value)
		
		if Number ~= nil and not t[Number] then
			t[Number] = true
			
			if p3 == nil or p3[tostring(Number)] ~= true then
				table.insert(List, Number)
			end
		end
	end
	return List
end