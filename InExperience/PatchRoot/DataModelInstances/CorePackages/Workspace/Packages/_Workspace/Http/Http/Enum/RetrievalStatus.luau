-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Module = {}
local Config = {
	NotStarted = "NotStarted",
	Fetching = "Fetching",
	Done = "Done",
	Failed = "Failed"
}
setmetatable(Module, {
	__newindex = function(_, _, _) end,
	__index = function(_, p1)
		-- upvalues: Config (copy)
		assert(Config[p1] ~= nil, "RetrievalStatus Enum has no value: " .. tostring(p1))
		
		return Config[p1]
	end
})

return Module