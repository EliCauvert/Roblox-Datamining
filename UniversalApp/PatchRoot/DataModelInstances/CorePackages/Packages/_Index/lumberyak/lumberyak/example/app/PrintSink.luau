-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LoggerModule = require(script.Parent.Parent.Parent.Logger)
local Module = {}

function Module.new(MaxLevel)
	-- upvalues: Module (copy)
	local Data = { maxLevel = MaxLevel }
	setmetatable(Data, Module)
	
	return Data
end

function Module:log(p1, p2)
	-- upvalues: LoggerModule (copy)
	if p2.level == LoggerModule.Levels.Error then
		error(p1, 5)
		
		return
	end
	if p2.level == LoggerModule.Levels.Warning then
		warn(p1)
	else
		print(p1)
	end
end

return Module