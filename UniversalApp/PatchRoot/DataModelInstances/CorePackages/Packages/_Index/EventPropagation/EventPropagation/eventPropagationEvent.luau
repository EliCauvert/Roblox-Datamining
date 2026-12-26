-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
Module.__index = Module

function Module.new(TargetInstance, CurrentInstance, EventName, Phase, p1, Tbl)
	-- upvalues: Module (copy)
	local Data = {
		cancelled = false,
		phase = Phase,
		currentInstance = CurrentInstance,
		targetInstance = TargetInstance,
		eventName = EventName,
		synthetic = p1 or false,
		eventData = if type(Tbl) == "table" and not table.isfrozen(Tbl) then table.freeze(Tbl) else Tbl
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:cancel()
	self.cancelled = true
end

return Module