-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	new = function(p1)
		local T = {}
		setmetatable(T, {
			__tostring = function(): string
				return "Service(PublicBindables)"
			end
		})
		
		function T.getWindowStateChangedBindable()
			-- upvalues: p1 (copy)
			return p1.windowStateChangedBindable
		end
		
		return T
	end
}