-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {
	["jest.config"] = script["jest.config"],
	game = game,
	waitProxy = function(p1)
		wait(p1)
	end,
	settingsProxy = function()
		return settings()
	end
}
setmetatable(Module, {
	__index = function(_, ServiceName)
		return game:GetService(ServiceName)
	end
})

return Module