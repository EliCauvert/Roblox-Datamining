local CreateFakeEngineInterfaceModule = require(script:FindFirstAncestor("EngineSignalsDev").Parent.Parent.Dev.AppFocusDev.createFakeEngineInterface)

return function(p1)
	-- upvalues: CreateFakeEngineInterfaceModule (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local BindableEvent2 = Instance.new("BindableEvent")
	local BindableEvent3 = Instance.new("BindableEvent")
	local FakeEngineInterfaceModule = if p1 == nil or p1.coreGui == nil then CreateFakeEngineInterfaceModule() else p1.coreGui
	local FakeEngineInterfaceModule1 = if p1 == nil or p1.playerGui == nil then CreateFakeEngineInterfaceModule() else p1.playerGui
	local EngineFeatures = {}
	local BoundActions = {}
	local v1 = nil
	v1 = {
		notConsumed = 0,
		module = {
			heartbeat = function()
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event
			end,
			preRender = function()
				return game:GetService("RunService").PreRender
			end,
			touchStarted = function()
				-- upvalues: BindableEvent1 (copy)
				return BindableEvent1.Event
			end,
			touchEnded = function()
				-- upvalues: BindableEvent2 (copy)
				return BindableEvent2.Event
			end,
			showLeaveConfirmation = function()
				-- upvalues: BindableEvent3 (copy)
				return BindableEvent3.Event
			end,
			broadcastBackNotConsumed = function()
				-- upvalues: v1 (ref)
				local v2 = v1
				v2.notConsumed += 1
			end,
			isEngineFeatureEnabled = function(p2): boolean
				-- upvalues: EngineFeatures (copy)
				return EngineFeatures[p2] == true
			end,
			bindCoreAction = function(Key, Handler, KeyCodes)
				-- upvalues: BoundActions (copy)
				BoundActions[Key] = { handler = Handler, keyCodes = KeyCodes }
			end,
			unbindCoreAction = function(Key)
				-- upvalues: BoundActions (copy)
				BoundActions[Key] = nil
			end,
			coreGui = function()
				-- upvalues: FakeEngineInterfaceModule (copy)
				return FakeEngineInterfaceModule
			end,
			playerGui = function()
				-- upvalues: FakeEngineInterfaceModule1 (copy)
				return FakeEngineInterfaceModule1
			end
		},
		heartbeat = BindableEvent,
		touchStarted = BindableEvent1,
		touchEnded = BindableEvent2,
		showLeaveConfirmation = BindableEvent3,
		engineFeatures = EngineFeatures,
		boundActions = BoundActions,
		pressKey = function(Value)
			-- upvalues: BoundActions (copy)
			for i, boundAction in BoundActions do
				if table.find(boundAction.keyCodes, Value) then
					return boundAction.handler(i, Enum.UserInputState.Begin, { KeyCode = Value })
				end
			end
			return nil
		end,
		coreGui = FakeEngineInterfaceModule,
		playerGui = FakeEngineInterfaceModule1
	}
	
	return v1
end