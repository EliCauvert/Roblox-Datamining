-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FireEventStreamModule = require(script.Parent.Parent.FireEvent.fireEventStream)
local FireDiagCounterModule = require(script.Parent.Parent.FireEvent.fireDiagCounter)
local DiagEventListModule = require(script.Parent.DiagEventList)
local EventStreamEventListModule = require(script.Parent.EventStreamEventList)
local _ = require(script.Parent.Parent.FireEvent.Types)

return function(p1)
	-- upvalues: FireEventStreamModule (copy), EventStreamEventListModule (copy), FireDiagCounterModule (copy), DiagEventListModule (copy)
	local FireEventStreamModuleResult = FireEventStreamModule({
		eventStreamImpl = p1.analytics.EventStream,
		eventList = EventStreamEventListModule,
		loggerImpl = p1.loggerImpl,
		infoForAllEvents = p1.infoForAllEvents
	})
	local FireDiagCounterModuleResult = FireDiagCounterModule({
		diagImpl = p1.analytics.Diag,
		eventList = DiagEventListModule,
		loggerImpl = p1.loggerImpl
	})
	
	return function(p2, p3)
		-- upvalues: EventStreamEventListModule (upval), FireEventStreamModuleResult (copy), DiagEventListModule (upval), FireDiagCounterModuleResult (copy)
		if EventStreamEventListModule[p2] then
			FireEventStreamModuleResult(p2, p3)
		end
		if DiagEventListModule[p2] then
			FireDiagCounterModuleResult(p2)
		end
		return DateTime.now()
	end
end