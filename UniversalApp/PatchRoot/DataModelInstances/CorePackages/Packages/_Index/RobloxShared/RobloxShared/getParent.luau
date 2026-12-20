return function(Text: string, p1): string
	local P0 = p1 or 0
	local IsSegmentMatch = string.sub(Text, 1, 1) == "/"
	local List = {}
	
	for i in string.gmatch(Text, "[^\\/][^\\/]*") do
		table.insert(List, i)
	end
	if P0 > 0 then
		List = { table.unpack(List, 1, #List - P0) }
	end
	return if IsSegmentMatch then "/" .. table.concat(List, "/") else table.concat(List, "\\")
end