-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Callback = warn

return (setmetatable({
	mock = function(p1)
		-- upvalues: Callback (ref)
		Callback = p1
	end,
	unmock = function()
		-- upvalues: Callback (ref)
		Callback = warn
	end
}, {
	__call = function(_, ...)
		-- upvalues: Callback (ref)
		Callback(...)
	end
}))