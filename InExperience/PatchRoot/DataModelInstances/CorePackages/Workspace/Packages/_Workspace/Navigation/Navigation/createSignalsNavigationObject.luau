-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script.Parent.Parent
local RoactNavigationModule = require(Parent.RoactNavigation)
local GetNavigationFunction = RoactNavigationModule.getNavigation
local Actions = RoactNavigationModule.Actions
local Events = RoactNavigationModule.Events
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local Dev = _G.__DEV__ or _G.__TESTEZ_RUNNING_TEST__
local _ = require(script.Parent.types)

local function makeEvent(Action, State, LastState)
	-- upvalues: Events (copy)
	return table.freeze({
		type = Events.Action,
		action = Action,
		state = State,
		lastState = LastState
	})
end

return function(p1)
	-- upvalues: CreateSignalFunction (copy), FFlagSignalsNavP2NavigationPrimitives (copy), Actions (copy), Events (copy), Dev (copy), SignalsExperimentalModule (copy), CreateComputedFunction (copy), GetNavigationFunction (copy)
	local Callbacks = {}
	local Frozens = {}
	local Signal, Signal2 = CreateSignalFunction(false)
	
	local function notifySubscribers(Frozen) --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Callbacks (copy)
		for Callback in Callbacks do
			task.spawn(Callback, Frozen)
		end
	end
	
	local function notifyEvents()
		-- upvalues: FFlagSignalsNavP2NavigationPrimitives (upval), Signal2 (copy), Frozens (ref), Callbacks (copy)
		if FFlagSignalsNavP2NavigationPrimitives then
			Signal2(false)
		end
		local Frozens1 = Frozens
		Frozens = {}
		
		for _, Value in Frozens1 do
			for Callback in Callbacks do
				task.spawn(Callback, Value)
			end
		end
	end
	
	local Signal1, Signal2_1 = CreateSignalFunction(function()
		-- upvalues: Actions (upval), p1 (copy), Events (upval), Frozens (ref)
		local InitResult = Actions.init()
		local StateForAction = p1.getStateForAction(InitResult)
		table.insert(Frozens, (table.freeze({
			lastState = nil,
			type = Events.Action,
			action = InitResult,
			state = StateForAction
		})))
		
		return StateForAction
	end)
	
	local function dispatch(Action): boolean
		-- upvalues: Dev (upval), FFlagSignalsNavP2NavigationPrimitives (upval), Signal2 (copy), Signal2_1 (copy), p1 (copy), Actions (upval), Signal1 (copy), Events (upval), Callbacks (copy), Frozens (ref), SignalsExperimentalModule (upval), notifySubscribers (copy)
		if Dev and Action.type == "RESET_NAVIGATION_FOR_TESTING_ONLY__DO_NOT_USE_IN_PRODUCTION" then
			if FFlagSignalsNavP2NavigationPrimitives then
				Signal2(false)
			end
			Signal2_1((p1.getStateForAction(Actions.init())))
			
			return true
		else
			local SignalResult = Signal1(false)
			local StateForAction = p1.getStateForAction(Action, SignalResult)
			local StateForAction1 = StateForAction or SignalResult
			local Frozen = table.freeze({
				type = Events.Action,
				action = Action,
				state = StateForAction1,
				lastState = SignalResult
			})
			
			if StateForAction == nil or StateForAction1 == SignalResult then
				notifySubscribers(Frozen)
				return StateForAction == nil
			else
				table.insert(Frozens, Frozen)
				
				if FFlagSignalsNavP2NavigationPrimitives then
					SignalsExperimentalModule.batch(function()
						-- upvalues: Signal2 (upval), Signal2_1 (upval), StateForAction1 (copy)
						Signal2(true)
						Signal2_1(StateForAction1)
					end)
				else
					Signal2_1(StateForAction1)
				end
				return true
			end
		end
	end
	
	local function v19()
		return nil
	end
	
	local Computed = CreateComputedFunction(function(p2)
		-- upvalues: Signal1 (copy), GetNavigationFunction (upval), p1 (copy), dispatch (copy), Callbacks (copy), v19 (ref)
		return GetNavigationFunction(p1, Signal1(p2), dispatch, Callbacks, function(_, p3)
			return p3
		end, function()
			-- upvalues: v19 (upval)
			return v19()
		end)
	end)
	v19 = Computed
	
	return {
		dispatch = dispatch,
		notifyEvents = notifyEvents,
		getState = Signal1,
		getNavigation = Computed,
		getIsNavigating = Signal
	}
end