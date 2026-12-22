local Parent = script:FindFirstAncestor("AppFocus").Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local HostScopedModule = require(Parent.Host.hostScoped)
local BindCoreAction = require(Parent.EngineSignals.engineMembers).bindCoreAction
local CoreGuiFunction = require(Parent.EngineSignals.engineMembers).coreGui
local PlayerGuiFunction = require(Parent.EngineSignals.engineMembers).playerGui
local UnbindCoreAction = require(Parent.EngineSignals.engineMembers).unbindCoreAction
local FocusNavigationModule = require(Parent.FocusNavigation)
local SignalsModule = require(Parent.Signals)
local RulesModule = require(Parent.AppFocus.Rules)
local BackModule = require(Parent.AppFocus.Rules.back)
local CreateShortcutRegistryModule = require(script.Parent.createShortcutRegistry)
local CreateControlEngagementModule = require(script.Parent.createControlEngagement)
local CreateTypingGateModule = require(script.Parent.createTypingGate)
local CreateFocusWriterModule = require(script.Parent.createFocusWriter)
local CreateScopeStackModule = require(Parent.AppFocus.Scopes.createScopeStack)
local CreateSelectionTrackerModule = require(Parent.AppFocus.Selection.createSelectionTracker)
local FocusRequestModule = require(Parent.AppFocus.Rules.focusRequest)
local PlayerGuiHandOffModule = require(Parent.AppFocus.Rules.playerGuiHandOff)
local PrecedenceModule = require(Parent.AppFocus.Rules.precedence)
local ReturnToOriginModule = require(Parent.AppFocus.Rules.returnToOrigin)

local function _()
	return require(script.Parent.startKeyHold)
end

local _ = function()
	return require(script.Parent.holdOnTarget)
end

local _ = function(p1, Key)
	p1[Key] = true
	
	return function()
		-- upvalues: p1 (copy), Key (copy)
		p1[Key] = nil
	end
end

local function createFocusManager(p1)
	-- upvalues: FocusNavigationModule (copy), CreateSelectionTrackerModule (copy), SignalsModule (copy), CreateScopeStackModule (copy), CreateTypingGateModule (copy), CreateControlEngagementModule (copy), FocusRequestModule (copy), CreateShortcutRegistryModule (copy), BindCoreAction (copy), UnbindCoreAction (copy), CreateFocusWriterModule (copy), PlayerGuiHandOffModule (copy), RulesModule (copy), BackModule (copy), ReturnToOriginModule (copy), PrecedenceModule (copy)
	local InputStore = p1.inputStore
	local NewResult = FocusNavigationModule.FocusNavigationService.new(p1.coreGui, {
		shouldSuppressContainerRefocus = function()
			-- upvalues: InputStore (copy)
			return InputStore.getGamepadCursorEnabled(false)
		end
	})
	local SelectionTrackerModule = CreateSelectionTrackerModule(p1.coreGui, NewResult)
	local Signal, Signal2 = SignalsModule.createSignal(NewResult.activeEventMap:getValue())
	local SubscribeResult = NewResult.activeEventMap:subscribe(Signal2)
	local ScopeStackModule = CreateScopeStackModule(NewResult)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local v1 = nil
	local TypingGateModule = CreateTypingGateModule(InputStore)
	local ControlEngagementModule = CreateControlEngagementModule(InputStore, function(p2)
		-- upvalues: FocusRequestModule (upval), v1 (ref)
		return FocusRequestModule.request(v1, p2, nil)
	end)
	local ShortcutRegistryModule = CreateShortcutRegistryModule({ bind = BindCoreAction, unbind = UnbindCoreAction }, TypingGateModule.getTextBoxFocused)
	local FocusWriterModule = CreateFocusWriterModule(NewResult, SelectionTrackerModule, function()
		-- upvalues: PlayerGuiHandOffModule (upval), v1 (ref)
		PlayerGuiHandOffModule.take(v1)
	end)
	local FocusIntoFunction = FocusWriterModule.focusInto
	
	local function markAutoFocused()
		-- upvalues: SelectionTrackerModule (copy)
		SelectionTrackerModule.autoFocused = SelectionTrackerModule.live()
	end
	
	v1 = {
		coreGuiInterface = p1.coreGui,
		playerGuiInterface = p1.playerGui,
		inputStore = InputStore,
		typingGate = TypingGateModule,
		engagement = ControlEngagementModule,
		isBackBlocked = function(p2)
			-- upvalues: TypingGateModule (copy), ControlEngagementModule (copy)
			local BlocksBack = ControlEngagementModule.getBlocksBack()
			
			return TypingGateModule.getTextBoxBlocksBack(p2) or BlocksBack
		end,
		clock = p1.clock,
		onExperienceLeave = p1.onExperienceLeave,
		service = NewResult,
		selection = SelectionTrackerModule,
		scopes = ScopeStackModule,
		focusInto = FocusIntoFunction,
		autoFocusInto = function(p2)
			-- upvalues: FocusIntoFunction (copy), markAutoFocused (copy)
			FocusIntoFunction(p2, markAutoFocused)
		end,
		cancelFocusInto = FocusWriterModule.cancel,
		clearSelection = function()
			-- upvalues: FocusWriterModule (copy), NewResult (copy), SelectionTrackerModule (copy)
			FocusWriterModule.supersede(nil)
			NewResult:focusGuiObject(nil, false)
			SelectionTrackerModule.commit()
		end,
		lastOwner = nil,
		lastTargets = {},
		lastSelection = nil,
		isLastShouldAutoFocus = false,
		cancelAttempt = function() end,
		hasLostFocus = false,
		getRequest = Signal1,
		setRequest = Signal2_1,
		landedTarget = nil,
		isRemovedPending = false,
		rootWatch = { target = nil, connection = nil },
		rootMoves = {},
		firstWatch = { target = nil, connection = nil },
		isHandedOff = false,
		savedSelectedObject = nil,
		failureListeners = {},
		recoveryListeners = {},
		holdCompletedListeners = {},
		pointerDismissedListeners = {}
	}
	local List = {}
	
	for _, value in RulesModule do
		if value.start then
			table.insert(List, value.start(v1))
		end
	end
	local Effect = SignalsModule.createEffect(function(Scope)
		-- upvalues: ScopeStackModule (copy), Signal1 (copy), SelectionTrackerModule (copy), InputStore (copy), RulesModule (upval), v1 (ref)
		ScopeStackModule.getVersion(Scope)
		local config = {
			isHeld = false,
			owner = nil,
			didTargetsChange = false,
			shouldRefocus = false,
			shouldFocusAtOnce = false,
			didMove = false,
			shouldAutoFocus = false,
			scope = Scope,
			request = Signal1(Scope),
			selection = SelectionTrackerModule.get(Scope),
			lastInputMode = InputStore.getLastInputMode(Scope),
			isDirectional = InputStore.getPreferredInput(Scope) == "Directional",
			isCursorEnabled = InputStore.getGamepadCursorEnabled(Scope),
			targets = {},
			ownedRoots = {}
		}
		
		for _, value in RulesModule do
			if value.apply then
				value.apply(v1, config)
			end
		end
		for _, value1 in RulesModule do
			if value1.settle then
				value1.settle(v1, config)
			end
		end
		v1.lastOwner = config.owner
		v1.lastTargets = config.targets
		v1.lastSelection = config.selection
		v1.isLastShouldAutoFocus = config.shouldAutoFocus
	end)
	
	return {
		openScope = function(p2)
			-- upvalues: ScopeStackModule (copy), BackModule (upval), v1 (ref), ReturnToOriginModule (upval), SelectionTrackerModule (copy), FocusIntoFunction (copy), PrecedenceModule (upval), PlayerGuiHandOffModule (upval)
			local OpenResult = ScopeStackModule.open(p2, function(p3)
				-- upvalues: BackModule (upval), v1 (upval)
				BackModule.bindScope(v1, p3)
			end)
			
			return {
				focus = function(p3)
					-- upvalues: OpenResult (copy), ReturnToOriginModule (upval), SelectionTrackerModule (upval), FocusIntoFunction (upval), ScopeStackModule (upval)
					if OpenResult.isClosed then return end
					if p3 == nil then
						OpenResult.isRefocusPending = true
						ScopeStackModule.bump()
						
						return
					else
						ReturnToOriginModule.record(OpenResult, SelectionTrackerModule.live())
						FocusIntoFunction(p3)
					end
				end,
				raise = function()
					-- upvalues: OpenResult (copy), ScopeStackModule (upval)
					if not OpenResult.isClosed then
						ScopeStackModule.raise(OpenResult)
						
						return
					end
				end,
				close = function()
					-- upvalues: OpenResult (copy), PrecedenceModule (upval), SelectionTrackerModule (upval), ScopeStackModule (upval), ReturnToOriginModule (upval), v1 (upval), PlayerGuiHandOffModule (upval)
					if not OpenResult.isClosed then
						local HoldsResult = PrecedenceModule.holds(OpenResult, SelectionTrackerModule.live())
						ScopeStackModule.remove(OpenResult)
						ReturnToOriginModule.onClose(v1, OpenResult, HoldsResult)
						PlayerGuiHandOffModule.onClose(v1)
						ScopeStackModule.bump()
						
						return
					end
				end
			}
		end,
		requestFocus = function(p2, p3)
			-- upvalues: FocusRequestModule (upval), v1 (ref)
			return FocusRequestModule.request(v1, p2, p3)
		end,
		cancelFocusRequest = function()
			-- upvalues: FocusRequestModule (upval), v1 (ref)
			FocusRequestModule.cancel(v1)
		end,
		service = NewResult,
		back = function()
			-- upvalues: BackModule (upval), v1 (ref)
			return BackModule.run(v1)
		end,
		getSelection = SelectionTrackerModule.get,
		getActiveEventMap = Signal,
		select = function(p2)
			-- upvalues: FocusIntoFunction (copy)
			FocusIntoFunction(p2)
		end,
		clearSelection = function()
			-- upvalues: v1 (ref)
			v1.clearSelection()
		end,
		holdKey = function(p2)
			-- upvalues: p1 (copy), TypingGateModule (copy)
			return require(script.Parent.startKeyHold)(p1.coreGui, p1.clock, TypingGateModule, p2)
		end,
		holdOnTarget = function(p2)
			-- upvalues: NewResult (copy), p1 (copy), v1 (ref)
			return require(script.Parent.holdOnTarget)(NewResult, p1.clock, p2, function(p3)
				-- upvalues: v1 (upval)
				for i in table.clone(v1.holdCompletedListeners) do
					i(p3)
				end
			end)
		end,
		onAutoFocusFailure = function(Key)
			-- upvalues: v1 (ref)
			local FailureListeners = v1.failureListeners
			FailureListeners[Key] = true
			
			return function()
				-- upvalues: FailureListeners (copy), Key (copy)
				FailureListeners[Key] = nil
			end
		end,
		onAutoFocusRecovery = function(Key)
			-- upvalues: v1 (ref)
			local RecoveryListeners = v1.recoveryListeners
			RecoveryListeners[Key] = true
			
			return function()
				-- upvalues: RecoveryListeners (copy), Key (copy)
				RecoveryListeners[Key] = nil
			end
		end,
		onHoldCompleted = function(Key)
			-- upvalues: v1 (ref)
			local HoldCompletedListeners = v1.holdCompletedListeners
			HoldCompletedListeners[Key] = true
			
			return function()
				-- upvalues: HoldCompletedListeners (copy), Key (copy)
				HoldCompletedListeners[Key] = nil
			end
		end,
		onPointerDismissed = function(Key)
			-- upvalues: v1 (ref)
			local PointerDismissedListeners = v1.pointerDismissedListeners
			PointerDismissedListeners[Key] = true
			
			return function()
				-- upvalues: PointerDismissedListeners (copy), Key (copy)
				PointerDismissedListeners[Key] = nil
			end
		end,
		shortcuts = ShortcutRegistryModule,
		typingGate = TypingGateModule,
		engageControl = ControlEngagementModule.engage,
		destroy = function()
			-- upvalues: ShortcutRegistryModule (copy), TypingGateModule (copy), ControlEngagementModule (copy), FocusRequestModule (upval), v1 (ref), Effect (copy), List (copy), FocusWriterModule (copy), SelectionTrackerModule (copy), ScopeStackModule (copy), SubscribeResult (copy), NewResult (copy)
			ShortcutRegistryModule.destroy()
			TypingGateModule.destroy()
			ControlEngagementModule.destroy()
			FocusRequestModule.cancel(v1)
			Effect()
			
			for _, value in List do
				value()
			end
			FocusWriterModule.destroy()
			SelectionTrackerModule.destroy()
			ScopeStackModule.destroy()
			SubscribeResult:unsubscribe()
			NewResult:teardown()
		end
	}
end

local AppFocusFocusManager = HostScopedModule("AppFocus.focusManager", function(p3)
	-- upvalues: createFocusManager (copy), CoreGuiFunction (copy), PlayerGuiFunction (copy), GetInputStoreModule (copy)
	local FocusManager = createFocusManager({
		coreGui = CoreGuiFunction(),
		playerGui = PlayerGuiFunction(),
		inputStore = GetInputStoreModule(),
		clock = p3.clock,
		onExperienceLeave = p3.lifecycle.onExperienceLeave
	})
	
	return { manager = FocusManager, dispose = FocusManager.destroy }
end)

return {
	createFocusManager = createFocusManager,
	getFocusManager = function()
		-- upvalues: AppFocusFocusManager (copy)
		return AppFocusFocusManager.get().manager
	end
}