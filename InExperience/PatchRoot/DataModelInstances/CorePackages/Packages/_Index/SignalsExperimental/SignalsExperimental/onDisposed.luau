-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Signals)

return function(Callback: (any) -> (), Callback1)
	Callback(function(_, p1): number
		-- upvalues: Callback1 (copy)
		if p1 then
			Callback1()
		end
		return 0
	end)
end