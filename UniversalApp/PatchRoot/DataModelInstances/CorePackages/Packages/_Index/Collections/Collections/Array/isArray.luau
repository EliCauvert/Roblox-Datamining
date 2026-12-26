-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function(List): boolean
	if typeof(List) ~= "table" then
		return false
	end
	if next(List) == nil then
		return true
	end
	if #List == 0 then
		return false
	end
	local Count = 0
	local Total = 0
	
	for i in pairs(List) do
		if typeof(i) ~= "number" then
			return false
		end
		if i % 1 ~= 0 or i < 1 then
			return false
		end
		Count += 1
		Total += i
	end
	return Total == Count * (Count + 1) / 2
end