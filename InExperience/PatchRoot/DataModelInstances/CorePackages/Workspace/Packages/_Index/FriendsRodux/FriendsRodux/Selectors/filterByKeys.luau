-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List, p1)
	local T = {}
	
	for _, Value in pairs(List) do
		local Text = tostring(Value)
		local v1 = p1[Text]
		
		if v1 then
			T[Text] = v1
		end
	end
	return T
end