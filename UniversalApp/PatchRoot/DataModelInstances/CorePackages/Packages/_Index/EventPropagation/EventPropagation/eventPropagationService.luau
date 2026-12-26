-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local FocusNavigationUtilsModule = require(script.Parent.Parent.FocusNavigationUtils)
local GetAncestorsFunction = FocusNavigationUtilsModule.getAncestors
local MockableWarnFunction = FocusNavigationUtilsModule.mockableWarn
local EventPropagationEventModule = require(script.Parent.eventPropagationEvent)
local DebugEventPropagation = _G.__DEBUG_EVENT_PROPAGATION__

local function describeFunction(EventHandlerEntry): string
	return table.concat(table.pack(debug.info(EventHandlerEntry, "sln")), " ")
end

local function getEventsFromRegistry(p1, p2)
	return p1[p2]
end

local function getEventPhasesFromRegistry(EventHandlerRegistry, p1, p2) --[[ Line: 121 | Recovered 3 calls inlined by the compiler ]]
	local EventHandler = EventHandlerRegistry[p1]
	
	return if EventHandler then EventHandler[p2] else nil
end

local function getEventHandler(p1, p2, p3, p4)
	-- upvalues: getEventPhasesFromRegistry (copy)
	local EventPhasesFromRegistry = getEventPhasesFromRegistry(p1, p2, p3)
	
	return if EventPhasesFromRegistry == nil then nil else EventPhasesFromRegistry[p4]
end

local Module = {}
Module.__index = Module

function Module:registerEventHandler(p1, p2, Handler, Phase)
	-- upvalues: DebugEventPropagation (copy), MockableWarnFunction (copy), describeFunction (copy)
	if DebugEventPropagation then
		print("+++ register handler", p2, tostring(p1), Phase or "Bubble")
	end
	local Phase1 = Phase or "Bubble"
	self.eventHandlerRegistry[p1] = self.eventHandlerRegistry[p1] or {}
	self.eventHandlerRegistry[p1][p2] = self.eventHandlerRegistry[p1][p2] or {}
	
	if _G.__DEV__ then
		local EventHandlerEntry = self.eventHandlerRegistry[p1][p2][Phase1]
		
		if EventHandlerEntry then
			MockableWarnFunction(string.format("New handler bound to the %s phase of '%s' will override an existing handler:\n\tprevious handler: %s\n\t     new handler: %s", Phase1, p2, table.concat(table.pack(debug.info(Handler, "sln")), " "), describeFunction(EventHandlerEntry)))
		end
	end
	self.eventHandlerRegistry[p1][p2][Phase1] = Handler
end

function Module:registerEventHandlers(p1, List)
	if not self.eventHandlerRegistry[p1] then
		self.eventHandlerRegistry[p1] = {}
	end
	for i, Value in List do
		self:registerEventHandler(p1, i, Value.handler, Value.phase)
	end
end

function Module:deregisterEventHandlers(p2, List)
	if not self.eventHandlerRegistry[p2] then return end
	for i, Value in List do
		self:deregisterEventHandler(p2, i, Value.handler, Value.phase)
	end
end

function Module:deregisterEventHandler(p3, p4, Callback, Phase)
	-- upvalues: DebugEventPropagation (copy), MockableWarnFunction (copy), getEventPhasesFromRegistry (copy)
	if DebugEventPropagation then
		print("--- deregister handler", p4, tostring(p3), Phase or "Bubble")
	end
	local Phase1 = Phase or "Bubble"
	local EventPhasesFromRegistry = getEventPhasesFromRegistry(self.eventHandlerRegistry, p3, p4)
	
	if EventPhasesFromRegistry and EventPhasesFromRegistry[Phase1] then
		if _G.__DEV__ then
			local Callback1 = EventPhasesFromRegistry[Phase1]
			
			if Callback1 ~= Callback then
				MockableWarnFunction(string.format("Deregistering non-matching event handler bound to the %s phase of '%s':\n\tprevious handler: %s\n\t     new handler: %s", Phase1, p4, if type(Callback) == "function" then table.concat(table.pack(debug.info(Callback, "sln")), " ") else tostring(Callback), if type(Callback1) == "function" then table.concat(table.pack(debug.info(Callback1, "sln")), " ") else tostring(Callback1)))
			end
		end
		EventPhasesFromRegistry[Phase1] = nil
	elseif _G.__DEV__ then
		MockableWarnFunction(string.format("Cannot deregister unregistered event handler bound to the %s phase of '%s'", Phase1, p4))
	end
end

function Module:getRegisteredEventHandlers(p3)
	local EventHandler = self.eventHandlerRegistry[p3]
	
	if not EventHandler then
		return nil
	end
	local T = {}
	
	for i, Value in EventHandler do
		T[i] = next(Value) ~= nil
	end
	return T
end

function Module.propagateEvent(p4, p5, p6, p7, p8)
	-- upvalues: EventPropagationEventModule (copy), GetAncestorsFunction (copy), DebugEventPropagation (copy), getEventPhasesFromRegistry (copy)
	local p9 = p8 or {}
	local Synthetic = p9.synthetic or false
	local Silent = p9.silent or false
	
	local function runEventHandler(p10, p11) --[[ Line: 257 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: p4 (copy), p6 (copy), EventPropagationEventModule (upval), p5 (copy), Synthetic (copy), p7 (copy), getEventPhasesFromRegistry (upval)
		local EventPhasesFromRegistry = getEventPhasesFromRegistry(p4.eventHandlerRegistry, p10, p6)
		local Callback: (any) -> () = if EventPhasesFromRegistry == nil then nil else EventPhasesFromRegistry[p11]
		
		if Callback then
			local NewEventPropagationEvent = EventPropagationEventModule.new(p5, p10, p6, p11, Synthetic, p7)
			Callback(NewEventPropagationEvent)
			
			return NewEventPropagationEvent.cancelled
		else
			return false
		end
	end
	
	local List = if Silent then { p5 } else GetAncestorsFunction(p5)
	
	if DebugEventPropagation then
		print(">>> capture event", p6, "for", (tostring(p5)))
	end
	for i = #List, 1, -1 do
		local Item = List[i]
		local Capture = runEventHandler(Item, "Capture")
		if Capture then return end
	end
	local Target = runEventHandler(p5, "Target")
	if Target then return end
	if DebugEventPropagation then
		print("<<< bubble event", p6, "from", (tostring(p5)))
	end
	for i = 1, #List do
		local Item = List[i]
		local Bubble = runEventHandler(Item, "Bubble")
		if Bubble then break end
	end
end

function Module.new()
	-- upvalues: Module (copy)
	local Data = {
		eventHandlerRegistry = setmetatable({}, { __mode = "k" })
	}
	setmetatable(Data, Module)
	
	return Data
end

return Module