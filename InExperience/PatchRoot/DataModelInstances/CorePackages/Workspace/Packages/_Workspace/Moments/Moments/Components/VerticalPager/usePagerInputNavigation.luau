local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local UserInputService = game:GetService("UserInputService")
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseDescendantHasFocusFunction = FocusNavigationUtilsModule.useDescendantHasFocus
local UseAutoFocusFunction = FocusNavigationUtilsModule.useAutoFocus
local UseLastInputModeFunction = FocusNavigationUtilsModule.useLastInputMode
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.Types)
local PagerNavigationModule = require(script.Parent.pagerNavigation)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local PREVIOUSEVENT = PagerNavigationModule.PREVIOUS_EVENT
local NEXTEVENT = PagerNavigationModule.NEXT_EVENT
local KEYBOARDKEYEVENTS = PagerNavigationModule.KEYBOARD_KEY_EVENTS

local function _(Ancestor, Ancestor1): boolean
	return Ancestor ~= nil and (Ancestor1 == nil or Ancestor ~= Ancestor1 and not Ancestor1:IsDescendantOf(Ancestor))
end

local function useHasBlockingOverlaySurface(Ancestor): boolean
	-- upvalues: FocusNavigationUtilsModule (copy), FocusNavigableSurfaceIdentifierEnum (copy)
	local UseRegistryEntryFunction = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.useRegistryEntry
	local UseRegistryEntryResult = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay)
	local UseRegistryEntryResult1 = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnum.CentralOverlay)
	local UseRegistryEntryResult2 = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
	local UseRegistryEntryResult3 = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnum.PopUp)
	local UseRegistryEntryResult4 = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnum.PeekView)
	local NoAncestor: boolean = UseRegistryEntryResult ~= nil and (Ancestor == nil or UseRegistryEntryResult ~= Ancestor and not Ancestor:IsDescendantOf(UseRegistryEntryResult))
	
	if not NoAncestor then
		NoAncestor = UseRegistryEntryResult1 ~= nil and (Ancestor == nil or UseRegistryEntryResult1 ~= Ancestor and not Ancestor:IsDescendantOf(UseRegistryEntryResult1))
		
		if not NoAncestor then
			NoAncestor = UseRegistryEntryResult2 ~= nil and (Ancestor == nil or UseRegistryEntryResult2 ~= Ancestor and not Ancestor:IsDescendantOf(UseRegistryEntryResult2))
			
			if not NoAncestor then
				NoAncestor = UseRegistryEntryResult3 ~= nil and (Ancestor == nil or UseRegistryEntryResult3 ~= Ancestor and not Ancestor:IsDescendantOf(UseRegistryEntryResult3))
				
				if not NoAncestor then
					if UseRegistryEntryResult4 == nil then
						return false
					end
					if Ancestor == nil then
						return true
					end
					NoAncestor = UseRegistryEntryResult4 ~= Ancestor and not Ancestor:IsDescendantOf(UseRegistryEntryResult4)
				end
			end
		end
	end
	return NoAncestor
end

return function(p1)
	-- upvalues: ReactModule (copy), UseDescendantHasFocusFunction (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), useHasBlockingOverlaySurface (copy), UseAutoFocusFunction (copy), UseLastInputModeFunction (copy), PagerNavigationModule (copy), PREVIOUSEVENT (copy), InputHandlersModule (copy), NEXTEVENT (copy), ReactFocusNavigationModule (copy), UserInputService (copy), ConstantsModule (copy), KEYBOARDKEYEVENTS (copy)
	local Active = p1.active
	local KeyboardNavigation = p1.keyboardNavigation
	local UseRefResult = ReactModule.useRef(p1.goNext)
	UseRefResult.current = p1.goNext
	local UseRefResult1 = ReactModule.useRef(p1.goPrevious)
	UseRefResult1.current = p1.goPrevious
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseDescendantHasFocusResult = UseDescendantHasFocusFunction(UseStateResult)
	local UseHasBlockingOverlaySurfaceResult = if FFlagMomentsContextualMenuFocusNavigationModule then useHasBlockingOverlaySurface(UseStateResult) else false
	local UseAutoFocusResult = UseAutoFocusFunction({ UseStateResult }, 0.1)
	local IsFocus = UseLastInputModeFunction() == "Focus"
	local Inverted: boolean = Active and (UseStateResult ~= nil and (not UseDescendantHasFocusResult and (IsFocus and not (FFlagMomentsContextualMenuFocusNavigationModule and UseHasBlockingOverlaySurfaceResult))))
	ReactModule.useEffect(function()
		-- upvalues: Inverted (copy), UseAutoFocusResult (copy)
		local UseAutoFocusResultResult = if Inverted then UseAutoFocusResult() else nil
		
		return function()
			-- upvalues: UseAutoFocusResultResult (ref)
			if UseAutoFocusResultResult then
				UseAutoFocusResultResult.cancel()
			end
		end
	end, { Inverted, UseAutoFocusResult })
	local UseEventHandlerMapResult = ReactFocusNavigationModule.useEventHandlerMap(ReactModule.useMemo(function()
		-- upvalues: PREVIOUSEVENT (upval), InputHandlersModule (upval), UseRefResult1 (copy), NEXTEVENT (upval), UseRefResult (copy)
		return {
			[PREVIOUSEVENT] = {
				handler = InputHandlersModule.onRelease(function()
					-- upvalues: UseRefResult1 (upval)
					UseRefResult1.current()
				end)
			},
			[NEXTEVENT] = {
				handler = InputHandlersModule.onRelease(function()
					-- upvalues: UseRefResult (upval)
					UseRefResult.current()
				end)
			}
		}
	end, {}), (ReactFocusNavigationModule.useEventMap((ReactModule.useMemo(function()
		-- upvalues: PagerNavigationModule (upval), Active (copy), KeyboardNavigation (copy)
		return PagerNavigationModule.buildEventMap(Active, KeyboardNavigation)
	end, { Active, KeyboardNavigation })))))
	ReactModule.useEffect(function()
		-- upvalues: Active (copy), UseDescendantHasFocusResult (copy), UserInputService (upval), PagerNavigationModule (upval), ConstantsModule (upval), UseRefResult1 (copy), UseRefResult (copy)
		if not Active or not UseDescendantHasFocusResult then return end
		local v1 = 0
		local InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
			-- upvalues: PagerNavigationModule (upval), ConstantsModule (upval), v1 (ref), UseRefResult1 (upval), UseRefResult (upval)
			if Input.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end
			local ThumbstickDirectionResult = PagerNavigationModule.thumbstickDirection(Input.Position.Y, ConstantsModule.THUMBSTICK_THRESHOLD)
			
			if ThumbstickDirectionResult == nil then return end
			local ClockTime = os.clock()
			
			if ClockTime - v1 < ConstantsModule.THUMBSTICK_COOLDOWN_SECONDS then return end
			v1 = ClockTime
			
			if ThumbstickDirectionResult == "previous" then
				UseRefResult1.current()
				
				return
			else
				UseRefResult.current()
			end
		end)
		
		return function()
			-- upvalues: InputChangedConnection (copy)
			InputChangedConnection:Disconnect()
		end
	end, { Active, UseDescendantHasFocusResult })
	ReactModule.useEffect(function()
		-- upvalues: Active (copy), KeyboardNavigation (copy), FFlagMomentsContextualMenuFocusNavigationModule (upval), UseHasBlockingOverlaySurfaceResult (ref), UserInputService (upval), KEYBOARDKEYEVENTS (upval), PREVIOUSEVENT (upval), UseRefResult1 (copy), NEXTEVENT (upval), UseRefResult (copy)
		if not Active or KeyboardNavigation ~= "global" or FFlagMomentsContextualMenuFocusNavigationModule and UseHasBlockingOverlaySurfaceResult then return end
		local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input, GameProcessed)
			-- upvalues: KEYBOARDKEYEVENTS (upval), PREVIOUSEVENT (upval), UseRefResult1 (upval), NEXTEVENT (upval), UseRefResult (upval)
			if GameProcessed then return end
			local KEYBOARDKEYEVENT = KEYBOARDKEYEVENTS[Input.KeyCode]
			
			if KEYBOARDKEYEVENT == PREVIOUSEVENT then
				UseRefResult1.current()
				
				return
			end
			if KEYBOARDKEYEVENT == NEXTEVENT then
				UseRefResult.current()
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, {
		Active,
		KeyboardNavigation,
		UseHasBlockingOverlaySurfaceResult
	})
	
	return ReactModule.useCallback(function(p2)
		-- upvalues: UseEventHandlerMapResult (copy), UseStateResult2 (copy)
		UseEventHandlerMapResult(p2)
		UseStateResult2(p2)
	end, { UseEventHandlerMapResult })
end