-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigationTelemetryModule = require(UiShellEvents.Analytics.focusNavigationTelemetry)
local LogFocusNavExitTriggerKey = game:DefineFastFlag("LogFocusNavExitTriggerKey", false)

local function isHoldAction(Text: string): boolean
	return string.find(Text, "^HoldTo") ~= nil
end

local function getFocusNavEntryExitInputType(UseLastInputResult) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then "Gamepad" elseif UseLastInputResult == "None" then nil else UseLastInputResult
end

local function isFocusNavActive(p1, HasSelectedCoreObject, UseGamepadCursorEnabledResult): boolean --[[ Line: 35 | Recovered 1 call inlined by the compiler ]]
	return p1 == "Focus" or HasSelectedCoreObject and not UseGamepadCursorEnabledResult
end

return function(Page)
	-- upvalues: FocusNavigationUtilsModule (copy), ReactModule (copy), FocusNavigationTelemetryModule (copy), GuiService (copy), UserInputService (copy), LogFocusNavExitTriggerKey (copy), ReactFocusNavigationModule (copy), isFocusNavActive (copy), getFocusNavEntryExitInputType (copy)
	local UseLastInputModeResult, UseLastInputModeResult2 = FocusNavigationUtilsModule.useLastInputMode()
	local UseLastInputResult = FocusNavigationUtilsModule.useLastInputMethod()
	local UseGamepadCursorEnabledResult = FocusNavigationUtilsModule.useGamepadCursorEnabled()
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseLastInputModeResult (copy), UseLastInputResult (copy), FocusNavigationTelemetryModule (upval)
		if not UseRefResult.current and UseLastInputModeResult == "Focus" and UseLastInputResult == "Keyboard" then
			UseRefResult.current = true
			FocusNavigationTelemetryModule.logKeyboardFocusModeEntered()
		end
	end, { UseLastInputModeResult, UseLastInputResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), GuiService (upval), UseLastInputModeResult (copy), UseGamepadCursorEnabledResult (copy), UseLastInputResult (copy), UserInputService (upval), LogFocusNavExitTriggerKey (upval), UseLastInputModeResult2 (copy), FocusNavigationTelemetryModule (upval), Page (copy), isFocusNavActive (upval), getFocusNavEntryExitInputType (upval)
		local function logFocusNavEntryExit()
			-- upvalues: UseRefResult1 (upval), GuiService (upval), UseLastInputModeResult (upval), UseGamepadCursorEnabledResult (upval), UseLastInputResult (upval), UserInputService (upval), LogFocusNavExitTriggerKey (upval), UseLastInputModeResult2 (upval), FocusNavigationTelemetryModule (upval), Page (upval), isFocusNavActive (upval), getFocusNavEntryExitInputType (upval)
			local Current = UseRefResult1.current
			local HasSelectedCoreObject = GuiService.SelectedCoreObject ~= nil
			local IsFocusNavActive: boolean = isFocusNavActive(UseLastInputModeResult, HasSelectedCoreObject, UseGamepadCursorEnabledResult)
			local FocusNavEntryExitInputType = getFocusNavEntryExitInputType(UseLastInputResult)
			
			if IsFocusNavActive and Current == nil then
				if LogFocusNavExitTriggerKey then
					local UseLastInputModeResult1 = if FocusNavEntryExitInputType == "Keyboard" then UseLastInputModeResult2 else nil
					UseRefResult1.current = {
						inputType = FocusNavEntryExitInputType,
						startTime = os.clock(),
						triggerKey = UseLastInputModeResult1
					}
					FocusNavigationTelemetryModule.logFocusNavToggled({
						entry = "enter",
						input_type = FocusNavEntryExitInputType,
						page = Page,
						keyboard_navigation_trigger = if UseLastInputModeResult1 then UseLastInputModeResult1.Name else nil
					})
				else
					UseRefResult1.current = {
						inputType = FocusNavEntryExitInputType,
						startTime = os.clock()
					}
					FocusNavigationTelemetryModule.logFocusNavToggled({
						entry = "enter",
						input_type = FocusNavEntryExitInputType,
						page = Page,
						keyboard_navigation_trigger = if FocusNavEntryExitInputType == "Keyboard" and UseLastInputModeResult2 then UseLastInputModeResult2.Name else nil
					})
				end
			elseif not IsFocusNavActive and Current ~= nil then
				UseRefResult1.current = nil
				FocusNavigationTelemetryModule.logFocusNavToggled({
					entry = "exit",
					input_type = FocusNavEntryExitInputType,
					page = Page,
					keyboard_navigation_trigger = if LogFocusNavExitTriggerKey and Current.triggerKey then Current.triggerKey.Name else nil,
					keyboard_navigation_duration = if Current.inputType == "Keyboard" then math.floor((os.clock() - Current.startTime) * 1000) else nil
				})
			end
		end
		
		logFocusNavEntryExit()
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(logFocusNavEntryExit)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {
		UseLastInputModeResult,
		UseLastInputResult,
		UseLastInputModeResult2,
		UseGamepadCursorEnabledResult,
		Page
	})
	local UseResult = ReactModule.useCallback(function(Action, p1, p2)
		-- upvalues: UseLastInputModeResult (copy), UseGamepadCursorEnabledResult (copy), FocusNavigationTelemetryModule (upval), Page (copy), FocusNavigationUtilsModule (upval)
		if UseLastInputModeResult == "Focus" or not UseGamepadCursorEnabledResult then
			FocusNavigationTelemetryModule.logFocusNavShortcutToggle({
				btn = if p1 then p1.Name else "Unknown",
				action = Action,
				page = Page,
				input_type = if p2 then FocusNavigationUtilsModule.getInputMethod(p2) else nil
			})
		end
	end, {
		UseLastInputModeResult,
		UseGamepadCursorEnabledResult,
		Page
	})
	ReactModule.useEffect(function()
		-- upvalues: FocusNavigationUtilsModule (upval), UseResult (copy)
		local ButtonHoldCompletedSignalConnection = FocusNavigationUtilsModule.ButtonHoldCompletedSignal:connect(UseResult)
		
		return function()
			-- upvalues: ButtonHoldCompletedSignalConnection (copy)
			ButtonHoldCompletedSignalConnection:disconnect()
		end
	end, { UseResult })
	ReactFocusNavigationModule.useEventDispatched((ReactModule.useCallback(function(p1)
		-- upvalues: UseResult (copy)
		local EventData = p1.eventData
		
		if not p1.synthetic and EventData and EventData.UserInputState == Enum.UserInputState.Begin and string.find(p1.eventName, "^HoldTo") == nil then
			UseResult(p1.eventName, EventData.KeyCode, EventData.UserInputType)
		end
	end, { UseResult })))
end