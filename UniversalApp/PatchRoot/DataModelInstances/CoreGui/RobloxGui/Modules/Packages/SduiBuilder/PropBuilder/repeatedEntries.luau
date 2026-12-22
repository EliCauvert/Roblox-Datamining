local _ = script:FindFirstAncestor("SduiBuilder").Parent

local function sameEntries(List, List1): boolean
	if List == List1 then
		return true
	end
	if type(List) ~= "table" or type(List1) ~= "table" then
		return false
	end
	if #List ~= #List1 then
		return false
	end
	for i, value in List do
		local Entry = List1[i]
		
		if value ~= Entry then
			if type(value) ~= "table" or type(Entry) ~= "table" then
				return false
			end
			for i1, value1 in value do
				if Entry[i1] ~= value1 then
					return false
				end
			end
			for i2 in Entry do
				if value[i2] == nil then
					return false
				end
			end
		end
	end
	for i3 in List1 do
		if List[i3] == nil then
			return false
		end
	end
	return true
end

return table.freeze({
	parseKept = function(p1, p2, p3, Callback)
		-- upvalues: sameEntries (copy)
		if p1 == nil or not sameEntries(p1, p3) then
			return Callback(p3), p3
		else
			return p2, p1
		end
	end,
	signalFor = function(p1, Data, Status)
		return if p1 == nil or p1.data ~= Data or p1.status ~= Status then { data = Data, status = Status } else p1
	end,
	sameEntries = sameEntries
})