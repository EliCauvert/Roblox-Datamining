-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text: string)
	local T = {}
	
	for _, Value in string.split(Text, ",") do
		if tonumber(Value) then
			T[Value] = true
		end
	end
	return T
end