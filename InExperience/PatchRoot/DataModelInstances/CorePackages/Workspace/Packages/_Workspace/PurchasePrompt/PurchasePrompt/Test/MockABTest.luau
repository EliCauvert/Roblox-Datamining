-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return {
	new = function(p1)
		local p2 = p1 or {}
		
		return {
			getLayerData = function(p3)
				-- upvalues: p2 (copy)
				return p2[p3]
			end,
			logUserLayerExposure = function(p3)
				-- upvalues: p2 (copy)
				return p2[p3]
			end
		}
	end
}