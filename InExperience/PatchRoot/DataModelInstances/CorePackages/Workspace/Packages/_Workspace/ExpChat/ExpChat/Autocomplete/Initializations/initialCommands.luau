-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AllCommands = {}

local function setAllCommands(Value)
	-- upvalues: AllCommands (ref)
	AllCommands = Value
end

return function(p1)
	-- upvalues: AllCommands (ref)
	if p1 then
		AllCommands = p1
	end
	return AllCommands
end