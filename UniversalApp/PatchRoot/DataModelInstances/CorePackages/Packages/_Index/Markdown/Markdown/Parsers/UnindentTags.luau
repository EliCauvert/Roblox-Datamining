-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

return function(Text: string, p1): string
	local p2 = p1 or 2
	
	if not string.find(Text, "<.->") then
		return Text
	end
	local Parts = string.split(string.gsub(Text, "\r\n", "\n"), "\n")
	local Buffer = table.create(#Parts)
	local List = {}
	
	for _, Part in Parts do
		local _, EndIndex = string.find(Part, "^[ \t]*")
		local EndIndex1 = EndIndex or 0
		local Segment = string.sub(Part, EndIndex1 + 1)
		
		if not string.find(Segment, "^<") then
			table.insert(Buffer, string.rep(" ", (math.max(0, EndIndex1 - (if #List > 0 then List[#List] + p2 else 0)))) .. Segment)
			continue
		end
		if string.find(Segment, "^</") then
			table.remove(List)
			table.insert(Buffer, Segment)
		elseif string.find(Segment, "/>$") then
			table.insert(Buffer, Segment)
		else
			table.insert(List, EndIndex1)
			table.insert(Buffer, Segment)
		end
	end
	return table.concat(Buffer, "\n")
end