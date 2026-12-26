-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Replaced, List)
	if type(Replaced) ~= "string" then
		return ""
	end
	if type(List) ~= "table" then
		return Replaced
	end
	local Text: string = Replaced
	
	for i, Value in pairs(List) do
		if type(i) == "string" and type(Value) == "string" then
			Text = string.gsub(Text, i, Value)
		end
	end
	return Text
end