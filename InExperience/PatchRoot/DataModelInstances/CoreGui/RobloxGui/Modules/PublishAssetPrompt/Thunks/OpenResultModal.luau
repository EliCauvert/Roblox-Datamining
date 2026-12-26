-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local OpenResultModalModule = require(script.Parent.Parent.Actions.OpenResultModal)

return function(p1)
	-- upvalues: OpenResultModalModule (copy)
	return function(p2)
		-- upvalues: OpenResultModalModule (upval), p1 (copy)
		p2:dispatch(OpenResultModalModule(p1))
	end
end