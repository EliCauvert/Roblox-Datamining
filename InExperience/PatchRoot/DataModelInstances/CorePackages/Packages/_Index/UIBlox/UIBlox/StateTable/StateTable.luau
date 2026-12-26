-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local CryoModule = require(script.Parent.Parent.Parent.Cryo)
local Module = {}
Module.__index = Module

local function validateStateTableItem(CurrentState, Str) --[[ Line: 9 | Recovered 5 calls inlined by the compiler ]]
	local ValueType = typeof(CurrentState)
	assert(ValueType == "string" or ValueType == "userdata", string.format("%s '%s' must be a string or userdata but is a %s", Str, tostring(CurrentState), ValueType))
end

function Module.new(Name, CurrentState, p1, List)
	-- upvalues: Module (copy), validateStateTableItem (copy)
	assert(typeof(Name) == "string", "name must be a string")
	assert(#Name > 0, "name must not be an empty string")
	validateStateTableItem(CurrentState, "initialState")
	assert(p1 == nil or typeof(p1) == "table", "initialContext must be a table or nil")
	assert(typeof(List) == "table", "transitionTable must be a table")
	assert(typeof(List[CurrentState]) == "table", "initialState must be present in transitionTable")
	local T = {}
	setmetatable(T, Module)
	T.name = Name
	T.currentState = CurrentState
	T.currentContext = p1 or {}
	T.transitionTable = {}
	T.events = {}
	
	for i1, Value1 in pairs(List) do
		validateStateTableItem(i1, "state")
		assert(typeof(Value1) == "table", string.format("state '%s' must map to a table", (tostring(i1))))
		local T1 = {}
		
		for i, Value in pairs(Value1) do
			validateStateTableItem(i, "event")
			assert(typeof(Value) == "table", string.format("event '%s' must map to a table", (tostring(i))))
			local NextState = Value.nextState
			local Action = Value.action
			
			if NextState ~= nil then
				validateStateTableItem(NextState, "nextState")
				assert(List[NextState] ~= nil, string.format("nextState '%s' does not exist in transitionTable", (tostring(NextState))))
			end
			assert(Action == nil or typeof(Action) == "function", "action must be a function")
			T1[i] = Value
			
			if T.events[i] == nil then
				T.events[i] = function(p2)
					-- upvalues: T (copy), i (copy)
					return T:handleEvent(i, p2)
				end
			end
		end
		T.transitionTable[i1] = T1
	end
	setmetatable(T.events, {
		__index = function(_, p2)
			-- upvalues: T (copy)
			error(string.format("'%s' is not a valid event in StateTable '%s'", tostring(p2), T.name), 2)
		end
	})
	
	return T
end

function Module:handleEvent(p2, p3)
	-- upvalues: CryoModule (copy), validateStateTableItem (copy)
	validateStateTableItem(p2, "event")
	assert(p3 == nil or typeof(p3) == "table", "args must be nil or valid table")
	local CurrentState = self.currentState
	local Transition = self.transitionTable[CurrentState]
	assert(Transition ~= nil, "no transition events for current state")
	
	if Transition[p2] ~= nil then
		local TransitionEntry = Transition[p2]
		local NextState = TransitionEntry.nextState or CurrentState
		local ActionFunction = TransitionEntry.action
		local CurrentContext = self.currentContext
		
		if ActionFunction ~= nil then
			local ActionResult = ActionFunction(CurrentState, NextState, p3, self.currentContext) or {}
			CurrentContext = CryoModule.Dictionary.join(self.currentContext, ActionResult)
			self.currentContext = CurrentContext
		end
		self.currentState = NextState
		
		if self.stateChangeHandler ~= nil then
			self.stateChangeHandler(CurrentState, NextState, CurrentContext)
		end
	end
end

function Module:onStateChange(StateChangeHandler)
	assert(StateChangeHandler == nil or typeof(StateChangeHandler) == "function", "stateChangeHandler must be nil or a function")
	self.stateChangeHandler = StateChangeHandler
end

return Module