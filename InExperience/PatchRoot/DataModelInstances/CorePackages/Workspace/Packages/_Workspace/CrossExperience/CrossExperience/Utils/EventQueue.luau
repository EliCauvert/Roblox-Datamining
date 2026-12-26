-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local _ = require(CrossExperience.Types)
local LoggerModule = require(CrossExperience.Logger)
local Module = {}
Module.__index = Module

local function getFirstKeyInTable(List)
	local v1 = nil
	
	if List then
		for i, _ in pairs(List) do
			v1 = i
			
			return v1
		end
	end
	return v1
end

function Module.new(RequiresEventsInOrder)
	-- upvalues: Module (copy)
	local Data = {
		queues = {},
		requiresEventsInOrder = RequiresEventsInOrder
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:processNextEvent(Origin, p1)
	-- upvalues: LoggerModule (copy)
	local Queue = self.queues[Origin]
	
	if not Queue then
		LoggerModule:error("EventQueue: queue not found for origin {} abort processing", Origin)
		
		return
	end
	if Queue.nextSequenceNumber == nil then
		local Events = Queue.events
		local NextSequenceNumber = nil
		
		if Events then
			for i, _ in pairs(Events) do
				NextSequenceNumber = i
				break
			end
		end
		if NextSequenceNumber ~= nil then
			LoggerModule:info("EventQueue: sequence for {} at {}", Origin, NextSequenceNumber)
			Queue.nextSequenceNumber = NextSequenceNumber
		end
	end
	local Event = Queue.events[Queue.nextSequenceNumber]
	
	if Event then
		LoggerModule:info("EventQueue: processing event {} seq {}", Event.event.NOTIFY, Event.params._seq)
		
		if not p1 then
			LoggerModule:info("EventQueue: event originally delayed {} seq {} ", Event.event.NOTIFY, Event.params._seq)
		end
		Event.callback(Event.params)
		Queue.events[Queue.nextSequenceNumber] = nil
		Queue.nextSequenceNumber += 1
		self:processNextEvent(Origin)
	elseif p1 then
		LoggerModule:info("EventQueue: delaying processing event {} seq {} expecting {}", p1.event.NOTIFY, p1.params._seq, Queue.nextSequenceNumber)
	end
end

function Module:reset()
	self.queues = {}
end

function Module:process(Event, Params, Callback: (any) -> ())
	-- upvalues: LoggerModule (copy)
	if not Params then
		LoggerModule:error("EventQueue: invalid event {} params missing", Event.NOTIFY)
		
		return
	end
	local Origin = Params._origin
	local Seq = Params._seq
	
	if Origin and Seq and self.requiresEventsInOrder then
		if not self.queues[Origin] then
			LoggerModule:info("EventQueue: initiating queue {}", Origin)
			self.queues[Origin] = { nextSequenceNumber = nil, events = {} }
		end
		LoggerModule:info("EventQueue: new event {} seq {} current seq {}", Event.NOTIFY, Seq, self.queues[Origin].nextSequenceNumber)
		local Data = { event = Event, params = Params, callback = Callback }
		self.queues[Origin].events[Seq] = Data
		self:processNextEvent(Origin, Data)
	else
		LoggerModule:info("EventQueue: event {} processing immediately", Event.NOTIFY)
		
		if Callback then
			Callback(Params)
		end
	end
end

return Module