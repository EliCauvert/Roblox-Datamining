-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.5ms ]]

local Parent = script.Parent.Parent
local EventPropagationModule = require(Parent.EventPropagation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigationRefocusSuppression = require(Parent.SafeFlags).createGetFFlag("FocusNavigationRefocusSuppression")
local CreateSignalFunction = FocusNavigationUtilsModule.createSignal
local ShallowEqualFunction = FocusNavigationUtilsModule.shallowEqual
local GetAncestorsFunction = FocusNavigationUtilsModule.getAncestors
local MockableWarnFunction = FocusNavigationUtilsModule.mockableWarn
local IsValidFocusTargetModule = require(script.Parent.isValidFocusTarget)
local _ = require(script.Parent.types)
local Module = {}
Module.__index = Module

function Module.new(_engineInterface, p1)
	-- upvalues: CreateSignalFunction (copy), EventPropagationModule (copy), Module (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction(_engineInterface.getSelection())
	local Signal3, Signal2_2 = CreateSignalFunction(nil)
	local Meta = setmetatable({
		_silentFocusTarget = nil,
		_silentBlurTarget = nil,
		_eventPropagationService = EventPropagationModule.new(),
		_engineInterface = _engineInterface,
		_eventMapByInstance = setmetatable({}, { __mode = "k" }),
		_focusBehaviorByInstance = setmetatable({}, { __mode = "k" }),
		_engineEventConnections = {},
		_shouldSuppressContainerRefocus = if p1 then p1.shouldSuppressContainerRefocus else nil,
		_fireActiveEventMapSignal = Signal2,
		_fireFocusedGuiObjectSignal = Signal2_1,
		_fireEventDispatchedSignal = Signal2_2,
		activeEventMap = Signal,
		focusedGuiObject = Signal1,
		eventDispatched = Signal3
	}, Module)
	Meta:_connectToInputEvents()
	
	return Meta
end

function Module:_fireInputEvent(Target, Input, WasProcessed)
	local Entry = self.activeEventMap:getValue()[Input.KeyCode]
	
	if Entry then
		local EventData = {
			Delta = Input.Delta,
			KeyCode = Input.KeyCode,
			Position = Input.Position,
			UserInputState = Input.UserInputState,
			UserInputType = Input.UserInputType,
			wasProcessed = WasProcessed
		}
		self._eventPropagationService:propagateEvent(Target, Entry, EventData, { synthetic = false, silent = false })
		self._fireEventDispatchedSignal({
			synthetic = false,
			eventName = Entry,
			target = Target,
			eventData = EventData
		})
	end
end

function Module:_connectToInputEvents()
	local function forwardInputEvent(Input, GameProcessed)
		-- upvalues: self (copy)
		local Selection = self._engineInterface.getSelection()
		
		if Selection then
			self:_fireInputEvent(Selection, Input, GameProcessed)
		end
	end
	
	table.insert(self._engineEventConnections, self._engineInterface.InputBegan:Connect(forwardInputEvent))
	table.insert(self._engineEventConnections, self._engineInterface.InputChanged:Connect(forwardInputEvent))
	table.insert(self._engineEventConnections, self._engineInterface.InputEnded:Connect(forwardInputEvent))
	table.insert(self._engineEventConnections, self._engineInterface.SelectionChanged:Connect(function()
		-- upvalues: self (copy)
		local Value = self.focusedGuiObject:getValue()
		local Selection = self._engineInterface.getSelection()
		
		if Value then
			self._eventPropagationService:propagateEvent(Value, "blur", nil, {
				synthetic = false,
				silent = self._silentBlurTarget == Value
			})
			self._silentBlurTarget = nil
		end
		self._fireFocusedGuiObjectSignal(Selection)
		
		if Selection then
			self._eventPropagationService:propagateEvent(Selection, "focus", nil, {
				synthetic = false,
				silent = Selection == self._silentFocusTarget
			})
			self._silentFocusTarget = nil
		end
		self:_updateActiveEventMap(Value)
	end))
end

function Module:_cancelHandler(p1, p2)
	if p2 ~= "blur" and p2 ~= "focus" then
		self._eventPropagationService:propagateEvent(p1, p2, {
			KeyCode = Enum.KeyCode.None,
			UserInputType = Enum.UserInputType.None,
			UserInputState = Enum.UserInputState.Cancel
		}, { synthetic = false, silent = false })
	end
end

function Module:_updateActiveEventMap(SilentBlurTarget)
	-- upvalues: GetAncestorsFunction (copy), ShallowEqualFunction (copy)
	local T = {}
	local Selection = self._engineInterface.getSelection()
	
	if Selection then
		local Ancestors = GetAncestorsFunction(Selection)
		local T1 = {}
		
		for i = #Ancestors, 1, -1 do
			local Ancestor = Ancestors[i]
			local EventMapByInstanceEntry = self._eventMapByInstance[Ancestor]
			
			if EventMapByInstanceEntry then
				for i1, Value1 in EventMapByInstanceEntry do
					T1[i1] = Value1
					T[i1] = nil
				end
			end
			local RegisteredEventHandlers = self._eventPropagationService:getRegisteredEventHandlers(Ancestor)
			
			if RegisteredEventHandlers then
				for i2, Value2 in T1 do
					if RegisteredEventHandlers[Value2] then
						T[i2] = Value2
					end
				end
			end
		end
	end
	local Value = self.activeEventMap:getValue()
	
	if not ShallowEqualFunction(Value, T) then
		if SilentBlurTarget then
			for i, Value3 in Value do
				if not T[i] then
					self:_cancelHandler(SilentBlurTarget, Value3)
				end
			end
		end
		self._fireActiveEventMapSignal(T)
	end
end

function Module:registerEventMap(p1, List)
	-- upvalues: MockableWarnFunction (copy)
	local EventMapByInstanceEntry = self._eventMapByInstance[p1] or {}
	
	for i, Value in List do
		if EventMapByInstanceEntry[i] and EventMapByInstanceEntry[i] ~= Value and _G.__DEV__ then
			MockableWarnFunction(string.format("New event will replace existing registered event mapped to %s:\n\t     new event: %s\n\texisting event: %s", tostring(i), Value, EventMapByInstanceEntry[i]))
		end
		EventMapByInstanceEntry[i] = Value
	end
	self._eventMapByInstance[p1] = EventMapByInstanceEntry
	self:_updateActiveEventMap()
end

function Module:deregisterEventMap(p2, List)
	-- upvalues: MockableWarnFunction (copy)
	local EventMapByInstanceEntry = self._eventMapByInstance[p2] or {}
	
	for i, Value in List do
		if EventMapByInstanceEntry[i] == Value then
			EventMapByInstanceEntry[i] = nil
		elseif _G.__DEV__ then
			MockableWarnFunction(string.format("Cannot deregister non-matching event input %s:\n\t  provided event: %s\n\tregistered event: %s", tostring(i), Value, EventMapByInstanceEntry[i]))
		end
	end
	self._eventMapByInstance[p2] = EventMapByInstanceEntry
	self:_updateActiveEventMap(self.focusedGuiObject:getValue())
end

function Module:registerEventHandler(p3, p4, p5, p6)
	self._eventPropagationService:registerEventHandler(p3, p4, p5, p6)
	self:_updateActiveEventMap()
end

function Module:deregisterEventHandler(p3, p4, p5, p6)
	self:_cancelHandler(p3, p4)
	self._eventPropagationService:deregisterEventHandler(p3, p4, p5, p6)
	self:_updateActiveEventMap(self.focusedGuiObject:getValue())
end

function Module:registerEventHandlers(p3, p4)
	self._eventPropagationService:registerEventHandlers(p3, p4)
	self:_updateActiveEventMap()
end

function Module:deregisterEventHandlers(p3, List)
	for i, _ in List do
		self:_cancelHandler(p3, i)
	end
	self._eventPropagationService:deregisterEventHandlers(p3, List)
	self:_updateActiveEventMap(self.focusedGuiObject:getValue())
end

function Module:registerFocusBehavior(Ancestor, Behavior)
	-- upvalues: MockableWarnFunction (copy), FocusNavigationRefocusSuppression (copy), IsValidFocusTargetModule (copy)
	if _G.__DEV__ then
		local FocusBehaviorByInstanceEntry = self._focusBehaviorByInstance[Ancestor]
		
		if FocusBehaviorByInstanceEntry ~= nil then
			MockableWarnFunction(string.format("New focus behavior will replace existing registered focus behavior:\n\t     new behavior: %s\n\texisting behavior: %s", tostring(Behavior), (tostring(FocusBehaviorByInstanceEntry.behavior))))
		end
	end
	self._focusBehaviorByInstance[Ancestor] = {
		behavior = Behavior,
		connection = Ancestor.SelectionChanged:Connect(function(p4, Object, Object1)
			-- upvalues: Ancestor (copy), FocusNavigationRefocusSuppression (upval), self (copy), Behavior (copy), IsValidFocusTargetModule (upval)
			if Object1 and (p4 or Object1:IsDescendantOf(Ancestor)) then
				if not Object or not Object:IsDescendantOf(Ancestor) then
					local Flag = false
					
					if not (if FocusNavigationRefocusSuppression() then self._shouldSuppressContainerRefocus and self._shouldSuppressContainerRefocus() else false) then
						for _, Value in Behavior.getTargets() do
							if IsValidFocusTargetModule(Value) then
								self:focusGuiObject(Value, false)
								Flag = true
								break
							end
						end
					end
					if not Flag and Behavior.onDescendantFocusChanged then
						Behavior.onDescendantFocusChanged(Object1)
					end
				elseif Behavior.onDescendantFocusChanged then
					Behavior.onDescendantFocusChanged(Object1)
				end
			end
		end)
	}
end

function Module:deregisterFocusBehavior(p4, Behavior)
	-- upvalues: MockableWarnFunction (copy)
	local FocusBehaviorByInstanceEntry = self._focusBehaviorByInstance[p4]
	
	if _G.__DEV__ then
		if not FocusBehaviorByInstanceEntry then
			MockableWarnFunction(string.format("Cannot deregister an unregistered focus behavior:\n\t  provided behavior: %s", (tostring(Behavior))))
		end
		if FocusBehaviorByInstanceEntry and FocusBehaviorByInstanceEntry.behavior ~= Behavior then
			MockableWarnFunction(string.format("Cannot deregister non-matching focus behavior:\n\t  provided behavior: %s\n\tregistered behavior: %s", tostring(Behavior), (tostring(FocusBehaviorByInstanceEntry.behavior))))
		end
	end
	if FocusBehaviorByInstanceEntry then
		FocusBehaviorByInstanceEntry.connection:Disconnect()
		self._focusBehaviorByInstance[p4] = nil
	end
end

function Module:focusGuiObject(_silentFocusTarget, p4)
	if p4 then
		self._silentBlurTarget = self._engineInterface.getSelection()
		self._silentFocusTarget = _silentFocusTarget
	else
		self._silentBlurTarget = nil
		self._silentFocusTarget = nil
	end
	self._engineInterface.setSelection(_silentFocusTarget)
end

function Module.teardown(p4)
	for _, EngineEventConnection in p4._engineEventConnections do
		EngineEventConnection:Disconnect()
	end
	for _, Value in p4._focusBehaviorByInstance do
		Value.connection:Disconnect()
	end
end

function Module:canDispatchEvent(EventName, Target): boolean
	-- upvalues: GetAncestorsFunction (copy)
	if not Target then
		return false
	end
	for _, Value in GetAncestorsFunction(Target) do
		local EventMapByInstanceEntry = self._eventMapByInstance[Value]
		
		if EventMapByInstanceEntry then
			for _, Value1 in EventMapByInstanceEntry do
				if Value1 == EventName then
					local RegisteredEventHandlers = self._eventPropagationService:getRegisteredEventHandlers(Value)
					
					if RegisteredEventHandlers and RegisteredEventHandlers[EventName] then
						return true
					end
				end
			end
		end
	end
	return false
end

function Module:dispatchSyntheticEvent(EventName, Target, EventData): boolean
	-- upvalues: MockableWarnFunction (copy)
	if Target then
		if self:canDispatchEvent(EventName, Target) then
			self._eventPropagationService:propagateEvent(Target, EventName, EventData, { synthetic = true, silent = false })
			self._fireEventDispatchedSignal({
				synthetic = true,
				eventName = EventName,
				target = Target,
				eventData = EventData
			})
			
			return true
		end
		if _G.__DEV__ then
			MockableWarnFunction("dispatchSyntheticEvent: Cannot dispatch event \"" .. EventName .. "\" on target")
		end
		return false
	else
		if _G.__DEV__ then
			MockableWarnFunction("dispatchSyntheticEvent: No target object")
		end
		return false
	end
end

return Module