-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local Packages = CorePackages.Packages
local ReactModule = require(Packages.React)
local FoundationModule = require(Packages.Foundation)
local ReactFocusNavigationModule = require(Packages.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local InputHandlersModule = require(Packages.InputHandlers)
local _ = require(script.Parent.LuauHeapHelpView)
local NavigateBack = FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack
local Map = {
	[Enum.KeyCode.Escape] = NavigateBack,
	[Enum.KeyCode.ButtonB] = NavigateBack
}

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), FocusNavigationUtilsModule (copy), ReactFocusNavigationModule (copy), NavigateBack (copy), InputHandlersModule (copy), Map (copy), ContextActionService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseLastInputModeResult = FocusNavigationUtilsModule.useLastInputMode()
	local UseFocusGuiObjectResult = ReactFocusNavigationModule.useFocusGuiObject()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseStateResult (copy), UseLastInputModeResult (copy), UseRefResult (copy), UseFocusGuiObjectResult (copy)
		if UseRefResult1.current and not UseStateResult and UseLastInputModeResult == "Focus" and UseRefResult.current then
			UseFocusGuiObjectResult(UseRefResult.current)
		end
		UseRefResult1.current = UseStateResult
	end, {
		UseStateResult,
		UseLastInputModeResult,
		UseFocusGuiObjectResult
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2): boolean
			return not p2
		end)
	end, {})
	local UseFocusRootResult = FocusNavigationUtilsModule.useFocusRoot({
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp,
		isFocusable = UseStateResult,
		eventMap = Map,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: NavigateBack (upval), InputHandlersModule (upval), UseResult (copy)
			return {
				[NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p2)
						-- upvalues: UseResult (upval)
						UseResult()
						p2:cancel()
					end)
				}
			}
		end, { UseResult })
	})
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = ReactFocusNavigationModule.useDefaultFocusBehavior(UseFocusRootResult)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: UseDefaultFocusBehaviorResult (copy), UseStateResult2_1 (copy)
		if type(UseDefaultFocusBehaviorResult) == "function" then
			UseDefaultFocusBehaviorResult(p2)
		end
		UseStateResult2_1(p2)
	end, { UseDefaultFocusBehaviorResult })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseLastInputModeResult (copy), UseStateResult1 (copy), UseFocusGuiObjectResult (copy)
		if UseStateResult and UseLastInputModeResult == "Focus" and UseStateResult1 then
			UseFocusGuiObjectResult(UseStateResult1)
		end
	end, {
		UseStateResult,
		UseLastInputModeResult,
		UseStateResult1,
		UseFocusGuiObjectResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), ContextActionService (upval), UseResult (copy)
		if not UseStateResult then return end
		ContextActionService:BindCoreActionAtPriority("LuauHeapHelpBack", function(_, UserInputState)
			-- upvalues: UseResult (upval)
			if UserInputState == Enum.UserInputState.End then
				UseResult()
			end
			return Enum.ContextActionResult.Sink
		end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
		
		return function()
			-- upvalues: ContextActionService (upval)
			ContextActionService:UnbindCoreAction("LuauHeapHelpBack")
		end
	end, { UseStateResult, UseResult })
	local Smallest = math.min(UseTokensResult.Size.Size_2400 * 4, p1.viewportSize.X)
	local Largest = math.max(1, Smallest - UseTokensResult.Padding.Medium * 2)
	local BodySmall = UseTokensResult.Typography.BodySmall
	local UseTextSizeResult = FoundationModule.Hooks.useTextSize(p1.text, BodySmall, Vector2.new(Largest, math.huge))
	local CeiledY = if UseTextSizeResult then math.ceil(UseTextSizeResult.Y * BodySmall.LineHeight) else BodySmall.FontSize
	local LabelSmall = UseTokensResult.Typography.LabelSmall
	local UseTextSizeResult1 = FoundationModule.Hooks.useTextSize(p1.title, LabelSmall, Vector2.new(math.max(1, Largest - UseTokensResult.Size.Size_600 - UseTokensResult.Gap.Small), math.huge))
	
	return {
		title = p1.title,
		text = p1.text,
		isOpen = UseStateResult,
		onToggle = UseResult1,
		onClose = UseResult,
		anchorRef = UseRefResult,
		focusRef = UseDefaultFocusBehaviorResult2,
		scrollRef = UseResult2,
		showClose = UseLastInputModeResult ~= "Focus",
		width = Smallest,
		contentHeight = CeiledY,
		textHeight = math.min(CeiledY, (math.max(0, p1.viewportSize.Y - UseTokensResult.Padding.Medium * 2 - math.max(UseTokensResult.Size.Size_600, if UseTextSizeResult1 then math.ceil(UseTextSizeResult1.Y * LabelSmall.LineHeight) else LabelSmall.FontSize) - UseTokensResult.Gap.Small)))
	}
end