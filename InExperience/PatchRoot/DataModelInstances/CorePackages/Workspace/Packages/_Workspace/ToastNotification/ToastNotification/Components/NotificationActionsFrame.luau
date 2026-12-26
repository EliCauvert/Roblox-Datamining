-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script.Parent.Parent
local Context = Parent.context
local Hooks = Parent.Hooks
local Utils = Parent.utils
local DependenciesModule = require(Parent.dependencies)
local UIBlox = DependenciesModule.UIBlox
local UseTokensFunction = require(Parent.Parent.Foundation).Hooks.useTokens
local UseLocalizationFunction = DependenciesModule.Localization.Hooks.useLocalization
local TypeModule = require(Parent.type)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ConstantsModule = require(Parent.constants)
local DefaultContentPadding = ConstantsModule.DefaultContentPadding
local DefaultButtonHeight = ConstantsModule.DefaultButtonHeight
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local UseFocusGuiObjectFunction = require(Parent1.ReactFocusNavigation).useFocusGuiObject
local FocusNavigationUtilsModule = require(Parent1.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local GetTimerFromCardDataFunction = require(Utils.toastNotificationHelper).getTimerFromCardData
local UseNotificationCardStateModule = require(Context.useNotificationCardState)
local UseNotificationCardDataModule = require(Context.useNotificationCardData)
local UseTimeRemainingMapModule = require(Hooks.useTimeRemainingMap)

local function v20(ButtonStyle) --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TypeModule (copy), ButtonType (copy)
	return if ButtonStyle == TypeModule.SENDERButtonStyleEnum.Growth then ButtonType.PrimaryContextual elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Primary then ButtonType.PrimarySystem elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Secondary then ButtonType.Secondary elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Alert then ButtonType.Alert else ButtonType.Secondary
end

local function v21(List, p1, Callback, UseRefResult)
	-- upvalues: UseTokensFunction (copy), UseNotificationCardDataModule (copy), GetTimerFromCardDataFunction (copy), UseTimeRemainingMapModule (copy), TypeModule (copy), ButtonType (copy), v20 (copy)
	local UseTokensResult = UseTokensFunction()
	local UseNotificationCardDataModuleResult = UseNotificationCardDataModule()
	local T = {}
	
	for _, Value in ipairs(List) do
		if Value.timer and Value.timer.showTimeOnElement then
			T[Value.timer.showTimeOnElement] = GetTimerFromCardDataFunction(UseNotificationCardDataModuleResult, Value.timer.showTimeOnElement)
		end
	end
	local UseTimeRemainingMapModuleResult = UseTimeRemainingMapModule(T, UseNotificationCardDataModuleResult)
	local List1 = {}
	
	if List then
		for _, Value in ipairs(List) do
			local ButtonStyle = Value.buttonStyle
			local ButtonType1 = v20(ButtonStyle)
			table.insert(List1, {
				buttonType = ButtonType1,
				props = {
					text = if Value and Value.timer and Value.timer.showTimeOnElement then `{Value.label.text} ({UseTimeRemainingMapModuleResult[Value.timer.showTimeOnElement]}{p1.secondsAbbreviated})` else Value and Value.label and Value.label.text or "",
					fontStyle = UseTokensResult.Typography.TitleLarge,
					onActivated = function()
						-- upvalues: Callback (copy), Value (copy)
						if Callback then
							Callback(Value)
						end
					end,
					buttonRef = if ButtonType1 == ButtonType.PrimaryContextual then UseRefResult else nil
				}
			})
		end
	end
	return List1
end

return function(p2)
	-- upvalues: UseNotificationCardStateModule (copy), UseNotificationCardDataModule (copy), UseLocalizationFunction (copy), ReactModule (copy), UseFocusGuiObjectFunction (copy), v21 (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), ButtonStack (copy), DefaultButtonHeight (copy), DefaultContentPadding (copy)
	local Button = UseNotificationCardStateModule("button")
	local HandleActions = UseNotificationCardDataModule().handleActions
	local UseLocalizationResult = UseLocalizationFunction({
		secondsAbbreviated = "Feature.Notifications.Label.SecondsAbbreviated"
	})
	local ShouldAutoFocus = p2.shouldAutoFocus
	local UseRefResult = ReactModule.useRef(nil)
	local UseFocusGuiObjectResult = UseFocusGuiObjectFunction()
	ReactModule.useEffect(function()
		-- upvalues: ShouldAutoFocus (copy), UseRefResult (copy), UseFocusGuiObjectResult (copy)
		if not ShouldAutoFocus then return end
		local Current = UseRefResult.current
		
		if not Current then return end
		UseFocusGuiObjectResult(Current)
		
		return function()
			-- upvalues: UseFocusGuiObjectResult (upval)
			UseFocusGuiObjectResult(nil)
		end
	end, { ShouldAutoFocus, UseFocusGuiObjectResult })
	local Buttons = v21(Button, UseLocalizationResult, HandleActions, UseRefResult)
	
	return if #Buttons > 0 then ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = 2,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0)
	}, {
		FocusRoot = ReactModule.createElement(FocusRoot, {
			isIsolated = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			isFocusable = ShouldAutoFocus,
			isAutoFocusRoot = ShouldAutoFocus
		}, {
			ActionButtons = Buttons and ReactModule.createElement(ButtonStack, {
				buttonHeight = DefaultButtonHeight,
				buttons = Buttons,
				marginBetween = DefaultContentPadding
			})
		})
	}) else nil
end