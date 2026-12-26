-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("StyleRule", {
		Priority = p1.Priority or 1,
		Selector = p1.Selector,
		ref = ReactModule.useCallback(function(StyleRule)
			-- upvalues: p1 (copy)
			if StyleRule ~= nil then
				StyleRule:SetProperties(p1.properties)
			end
		end, { p1.properties })
	})
end)