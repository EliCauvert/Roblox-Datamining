-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ActionBindableEventModule = require(script.Parent.ActionBindableEvent)

return function(Callback, _)
	-- upvalues: ActionBindableEventModule (copy)
	return function(p1)
		-- upvalues: ActionBindableEventModule (upval), Callback (copy)
		ActionBindableEventModule:Fire(p1)
		Callback(p1)
	end
end