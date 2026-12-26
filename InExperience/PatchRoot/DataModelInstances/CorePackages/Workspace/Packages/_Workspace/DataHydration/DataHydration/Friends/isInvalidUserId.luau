-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1): boolean
	if p1 == nil or tostring(p1) == "" then
		return true
	else
		local Number: number? = tonumber(p1)
		
		return Number ~= nil and Number <= 0
	end
end