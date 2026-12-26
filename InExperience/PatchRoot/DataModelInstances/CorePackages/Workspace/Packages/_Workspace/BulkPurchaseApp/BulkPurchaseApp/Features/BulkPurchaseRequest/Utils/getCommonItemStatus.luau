-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List)
	local v1 = nil
	
	for _, Value in List do
		if v1 ~= nil and Value ~= v1 then
			return nil
		elseif v1 == nil then
			v1 = Value
		end
	end
	return v1
end