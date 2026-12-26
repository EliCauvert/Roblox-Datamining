-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Object, ClassName): number
	local Count = 0
	
	for _, Child in pairs(Object:GetChildren()) do
		if not ClassName or Child:IsA(ClassName) then
			Count += 1
		end
	end
	return Count
end