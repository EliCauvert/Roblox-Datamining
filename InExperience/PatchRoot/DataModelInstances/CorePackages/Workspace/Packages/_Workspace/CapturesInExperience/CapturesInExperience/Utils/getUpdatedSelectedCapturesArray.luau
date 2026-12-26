-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

function getUpdatedSelectedCapturesArray(List, p1)
	local List1 = {}
	local Flag = false
	
	for _, Value in ipairs(List) do
		if Value == p1 then
			Flag = true
		else
			table.insert(List1, Value)
		end
	end
	if not Flag then
		table.insert(List1, p1)
	end
	return List1
end

return getUpdatedSelectedCapturesArray