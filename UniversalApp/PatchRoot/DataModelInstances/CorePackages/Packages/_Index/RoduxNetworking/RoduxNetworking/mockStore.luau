-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

return {
	config = function(p1)
		local p2 = p1 or {}
		local State = p2.state or {}
		
		return {
			dispatch = p2.dispatch or function(p3, Callback: (any) -> ())
				if type(Callback) == "function" then
					Callback(p3)
				end
			end,
			getState = function()
				-- upvalues: State (ref)
				return State
			end,
			setState = function(_, Value)
				-- upvalues: State (ref)
				State = Value
			end
		}
	end
}