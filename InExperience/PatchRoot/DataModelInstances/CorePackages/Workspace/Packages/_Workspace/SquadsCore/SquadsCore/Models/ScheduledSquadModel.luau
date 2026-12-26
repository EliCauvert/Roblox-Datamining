-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local TModule = require(script:FindFirstAncestor("SquadsCore").Parent.t)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		createdAtTime = p2.createdAtTime or "2025-07-02T18:00:00Z",
		initiatorId = p2.initiatorId or 54321,
		parentChannelId = p2.parentChannelId or "23456",
		scheduledGroupUpId = p2.scheduledGroupUpId or 12345,
		startTime = p2.startTime or "2500-07-02T18:00:00Z",
		subscribers = p2.subscribers or { { userId = 12345 } },
		title = p2.title or "Cool Test Scheduled Party",
		updatedAtTime = p2.updatedAtTime or "2025-07-02T18:00:00Z"
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		createdAtTime = p1.scheduledGroupUp.createdAtTime,
		initiatorId = p1.scheduledGroupUp.initiatorId,
		parentChannelId = p1.scheduledGroupUp.parentChannelId,
		scheduledGroupUpId = p1.scheduledGroupUp.scheduledGroupUpId,
		startTime = p1.scheduledGroupUp.startTime,
		subscribers = p1.scheduledGroupUp.subscribers,
		title = p1.scheduledGroupUp.title,
		updatedAtTime = p1.scheduledGroupUp.updatedAtTime
	}))
end

Module.isValid = TModule.strictInterface({
	createdAtTime = TModule.string,
	initiatorId = TModule.number,
	parentChannelId = TModule.string,
	scheduledGroupUpId = TModule.number,
	startTime = TModule.string,
	subscribers = TModule.array(TModule.strictInterface({ userId = TModule.number })),
	title = TModule.string,
	updatedAtTime = TModule.string
})

return Module