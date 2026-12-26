-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("GameTile").Parent.React)

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy)
	return (ReactModule.useMemo(function(): boolean
		-- upvalues: p1 (copy), p2 (copy), p3 (copy)
		if not p1 or not p2 or not p3 then
			return false
		end
		for _, Value in pairs(p3) do
			if Value ~= p1 then
				local v1 = p2[Value]
				
				if v1 and v1.isFriend then
					return true
				end
			end
		end
		return false
	end, { p1, p2, p3 }))
end