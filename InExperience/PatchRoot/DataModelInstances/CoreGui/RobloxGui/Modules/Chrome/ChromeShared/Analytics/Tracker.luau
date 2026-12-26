-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ trackers = {} }, Module))
end

function Module:toggle(Key)
	self[Key] = not self[Key]
	
	return self[Key]
end

function Module:set(p1, p2)
	self.trackers[p1] = p2
end

function Module:get(p1)
	return self.trackers[p1]
end

function Module:reset(p1)
	self.trackers[p1] = nil
end

function Module:startTime(p1)
	self.trackers[p1] = DateTime.now().UnixTimestampMillis
end

function Module:finishTime(p1)
	if self.trackers[p1] then
		local UnixTimestampMillisDelta = DateTime.now().UnixTimestampMillis - self.trackers[p1]
		self.trackers[p1] = 0
		
		return UnixTimestampMillisDelta
	else
		return 0
	end
end

return Module