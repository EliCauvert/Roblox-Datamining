-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(List)
	local Largest = 0
	local Magnitudes = {}
	
	for _, Value in List do
		local Magnitude = math.abs(Value)
		table.insert(Magnitudes, Magnitude)
		Largest = math.max(Largest, Magnitude)
	end
	if Largest == 0 then
		return Magnitudes
	end
	local List1 = {}
	
	for _, Magnitude in Magnitudes do
		table.insert(List1, Magnitude / Largest)
	end
	return List1
end