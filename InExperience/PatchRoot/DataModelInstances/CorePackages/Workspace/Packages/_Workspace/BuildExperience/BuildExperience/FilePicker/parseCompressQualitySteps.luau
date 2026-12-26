-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Text: string)
	local Numbers = {}
	
	for _, Value in string.split(Text, ",") do
		local Match: string? = string.match(Value, "^%s*(%d+)%s*$")
		local Number = if Match == nil then nil else tonumber(Match)
		
		if Number == nil or Number < 1 or Number > 100 or #Numbers > 0 and Numbers[#Numbers] <= Number then
			return nil
		end
		table.insert(Numbers, Number)
	end
	return if #Numbers <= 6 then Numbers else nil
end