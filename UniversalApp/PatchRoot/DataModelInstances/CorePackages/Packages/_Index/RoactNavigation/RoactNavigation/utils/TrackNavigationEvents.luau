-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local Array = require(Parent1.LuauPolyfill).Array
local ReactModule = require(Parent1.React)
local ReactRobloxModule = require(Parent1.Dev.ReactRoblox)
local NavigationEventsModule = require(Parent.views.NavigationEvents)
local EventsModule = require(Parent.Events)
local InvariantModule = require(script.Parent.invariant)
local PageNavigationEventModule = require(script.Parent.PageNavigationEvent)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Config = { navigationEvents = {} }
	setmetatable(Config, Module)
	
	return Config
end

function Module:getNavigationEvents()
	return self.navigationEvents
end

function Module:printNavigationEvents()
	print("Total Events: ", #self.navigationEvents)
	
	for _, NavigationEvent in self.navigationEvents do
		print(NavigationEvent)
	end
end

function Module.waitForNumberEventsMaxWaitTime(p1, p2, p3)
	-- upvalues: ReactRobloxModule (copy)
	local NewElapsed = 0
	while #p1.navigationEvents < p2 and NewElapsed <= p3 do
		ReactRobloxModule.act(function()
			-- upvalues: NewElapsed (ref)
			NewElapsed += task.wait()
		end)
	end
end

function Module:resetNavigationEvents()
	self.navigationEvents = {}
end

local Data = {
	onWillFocus = EventsModule.WillFocus,
	onDidFocus = EventsModule.DidFocus,
	onWillBlur = EventsModule.WillBlur,
	onDidBlur = EventsModule.DidBlur
}

function Module.createNavigationAdapter(p4, p5)
	-- upvalues: Data (copy), PageNavigationEventModule (copy), ReactModule (copy), NavigationEventsModule (copy)
	local T = {}
	
	for i, Entry in Data do
		T[i] = function()
			-- upvalues: PageNavigationEventModule (upval), p5 (copy), Entry (copy), p4 (copy)
			PageNavigationEventModule.new(p5, Entry)
			table.insert(p4.navigationEvents, PageNavigationEventModule.new(p5, Entry))
		end
	end
	return ReactModule.createElement(NavigationEventsModule, T)
end

function Module:equalTo(p6)
	-- upvalues: InvariantModule (copy)
	InvariantModule(type(p6) == "table", "should be a list")
	local CountNavigationEvents = #self.navigationEvents
	
	if CountNavigationEvents ~= #p6 then
		return false, "different amount of events"
	end
	for i = 1, CountNavigationEvents do
		if not self.navigationEvents[i]:equalTo(p6[i]) then
			return false, ("events at position %d do not match"):format(i)
		end
	end
	return true
end

function Module:expect(p7)
	-- upvalues: Array (copy)
	local EqualToResult, EqualToResult2 = self:equalTo(p7)
	
	if not EqualToResult then
		local Str = "{}"
		local Str1 = "{}"
		
		if #self.navigationEvents > 0 then
			Str = ("{\n  %s,\n}"):format(table.concat(Array.map(self.navigationEvents, tostring), ",\n  "))
		end
		if #p7 > 0 then
			Str1 = ("{\n  %s,\n}"):format(table.concat(Array.map(p7, tostring), ",\n  "))
		end
		error(("%s\nGot events: %s\n\nExpected events: %s"):format(EqualToResult2, Str, Str1))
	end
end

return Module