-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local InvariantModule = require(script.Parent.invariant)
local Module = {}
Module.__index = Module

function Module.new(PageName, Event)
	-- upvalues: InvariantModule (copy), Module (copy)
	InvariantModule(type(PageName) == "string", "pageName should be string")
	InvariantModule(typeof(Event) == "userdata", "event should be RoactNavigation.Event")
	local Data = { event = Event, pageName = PageName }
	setmetatable(Data, Module)
	
	return Data
end

function Module.isPageNavigationEvent(p1): boolean
	-- upvalues: Module (copy)
	return getmetatable(p1).__index == Module
end

function Module:__tostring(): string
	return string.format("%-15s - %s", tostring(self.event), self.pageName)
end

function Module:equalTo(p1): boolean
	-- upvalues: InvariantModule (copy), Module (copy)
	InvariantModule(Module.isPageNavigationEvent(p1), "should be PageNavigationEvent")
	
	return self.pageName == p1.pageName and self.event == p1.event
end

return Module