-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local PlatformEnumModule = require(Parent.Enums.PlatformEnum)
local VRFTUXEventHandlerModule = require(Parent.Events.VR.VRFTUXEventHandler)
local EventsModule = require(Parent.Events.Events)
local Map = { [PlatformEnumModule.QuestVR] = VRFTUXEventHandlerModule }

return {
	StartEvents = function(p1, p2, p3)
		-- upvalues: Map (copy), EventsModule (copy)
		local Entry = Map[p1]
		local EventsModuleEntry = EventsModule[p1][p2]
		
		if EventsModuleEntry then
			for _, Value in pairs(EventsModuleEntry) do
				Entry.StartEvent(Value, p3)
			end
		end
	end,
	StopEvents = function(p4, p5)
		-- upvalues: Map (copy), EventsModule (copy)
		local Entry = Map[p4]
		local EventsModuleEntry = EventsModule[p4][p5]
		
		if EventsModuleEntry then
			for _, Value in pairs(EventsModuleEntry) do
				Entry.StopEvent(Value)
			end
		end
	end
}