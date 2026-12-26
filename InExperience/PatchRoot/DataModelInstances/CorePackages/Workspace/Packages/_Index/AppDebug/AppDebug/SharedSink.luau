-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
Module.__index = Module

function Module.new(Log)
	-- upvalues: Module (copy)
	local Data = { lastContext = nil, log = Log }
	setmetatable(Data, Module)
	
	return Data
end

function Module.newSink(p1, MaxLevel)
	return {
		maxLevel = MaxLevel,
		log = function(p2, p3, LastContext)
			-- upvalues: p1 (copy)
			if LastContext ~= p1.lastContext then
				p1.lastContext = LastContext
				p1.log(p2, p3, LastContext)
			end
		end
	}
end

return Module