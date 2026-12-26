-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1): number
	local Number: number? = nil
	local v1 = p1[tostring(Enum.AssetType.Gear.Value)]
	
	if v1 then
		local Key, _ = next(v1)
		
		if Key then
			Number = tonumber(Key)
		end
	end
	return Number
end