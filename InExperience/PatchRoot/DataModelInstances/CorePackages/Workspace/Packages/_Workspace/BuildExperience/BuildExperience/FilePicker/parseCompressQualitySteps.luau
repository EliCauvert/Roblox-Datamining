return function(Text: string)
	local List = {}
	
	for _, value in string.split(Text, ",") do
		local Match: string? = string.match(value, "^%s*(%d+)%s*$")
		local Number = if Match == nil then nil else tonumber(Match)
		
		if Number == nil or Number < 1 or Number > 100 or #List > 0 and List[#List] <= Number then
			return nil
		end
		table.insert(List, Number)
	end
	return if #List <= 6 then List else nil
end