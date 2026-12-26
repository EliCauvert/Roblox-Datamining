-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.useCallback(function(p2): boolean
		-- upvalues: p1 (copy)
		for _, Value in p1 do
			if not Value(p2) then
				return false
			end
		end
		return true
	end, p1)
end