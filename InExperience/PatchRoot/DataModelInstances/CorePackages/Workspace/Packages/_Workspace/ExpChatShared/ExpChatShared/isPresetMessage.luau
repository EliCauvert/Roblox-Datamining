-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): boolean
	if p1 == nil then
		return false
	else
		local PresetId = p1.presetId
		
		return PresetId ~= nil and PresetId ~= ""
	end
end