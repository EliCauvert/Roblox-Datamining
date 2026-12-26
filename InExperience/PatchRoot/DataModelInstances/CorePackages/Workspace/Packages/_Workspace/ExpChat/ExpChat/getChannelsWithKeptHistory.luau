-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List, A: number)
	local T = {}
	
	if A <= 0 then
		return T
	end
	for _, Value in List do
		local TextChannel = Value.TextChannel
		
		if TextChannel then
			T[TextChannel.Name] = Value
		end
	end
	return T
end