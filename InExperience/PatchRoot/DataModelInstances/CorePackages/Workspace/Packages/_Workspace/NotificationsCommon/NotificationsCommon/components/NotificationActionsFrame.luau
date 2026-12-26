-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script.Parent.Parent
local Context = Parent.context
local DependenciesModule = require(Parent.dependencies)
local ReactModule = require(Parent.Parent.React)
local UIBlox = DependenciesModule.UIBlox
local FoundationModule = require(Parent.Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local TypeModule = require(Parent.type)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ConstantsModule = require(Parent.constants)
local FFlagStreamNotifCTARevampModule = require(Parent.Flags.FFlagStreamNotifCTARevamp)
local GetFFlagStreamNotifCTARevampExposureModule = require(Parent.Flags.GetFFlagStreamNotifCTARevampExposure)
local GetFStringStreamNotifCTARevampIxpLayerModule = require(Parent.Flags.GetFStringStreamNotifCTARevampIxpLayer)
local IXPServiceWrapper = require(Parent.Parent.IxpServiceWrapper).IXPServiceWrapper
local DefaultContentPadding = ConstantsModule.DefaultContentPadding
local DefaultButtonHeight = ConstantsModule.DefaultButtonHeight
local UseNotificationCardStateModule = require(Context.useNotificationCardState)
local UseNotificationCardDataModule = require(Context.useNotificationCardData)

local function v18(ButtonStyle) --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TypeModule (copy), ButtonType (copy)
	return if ButtonStyle == TypeModule.SENDERButtonStyleEnum.Growth then ButtonType.PrimaryContextual elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Primary then ButtonType.PrimarySystem elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Secondary then ButtonType.Secondary elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Alert then ButtonType.Alert else ButtonType.Secondary
end

local function v19(Button, Callback, NotificationPayload)
	-- upvalues: UseTokensFunction (copy), TypeModule (copy), ButtonType (copy), v18 (copy)
	local CaptionLarge = UseTokensFunction().Typography.CaptionLarge
	local List = {}
	
	if Button then
		for _, Value in ipairs(Button) do
			local ButtonStyle = Value.buttonStyle
			table.insert(List, {
				buttonType = v18(ButtonStyle),
				props = {
					text = Value.label.text,
					fontStyle = CaptionLarge,
					onActivated = function()
						-- upvalues: Callback (copy), NotificationPayload (copy), Value (copy)
						if Callback and NotificationPayload then
							Callback(Value, NotificationPayload)
						end
					end
				}
			})
		end
	end
	return List
end

local Flag = false

local function StreamCtaExposureLogger()
	-- upvalues: ReactModule (copy), GetFStringStreamNotifCTARevampIxpLayerModule (copy), Flag (ref), IXPServiceWrapper (copy)
	ReactModule.useEffect(function()
		-- upvalues: GetFStringStreamNotifCTARevampIxpLayerModule (upval), Flag (upval), IXPServiceWrapper (upval)
		local FStringStreamNotifCTARevampIxpLayerModule = GetFStringStreamNotifCTARevampIxpLayerModule()
		
		if not Flag and FStringStreamNotifCTARevampIxpLayerModule ~= "" then
			Flag = true
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringStreamNotifCTARevampIxpLayerModule)
		end
	end, {})
	
	return nil
end

local function getFoundationVariant(ButtonVariant) --[[ Line: 78 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FoundationModule (copy)
	return if ButtonVariant == "soft_emphasis" then FoundationModule.Enums.ButtonVariant.SoftEmphasis elseif ButtonVariant == "alert" then FoundationModule.Enums.ButtonVariant.Alert else FoundationModule.Enums.ButtonVariant.Standard
end

local function renderFoundationButtons(Button, Callback, NotificationPayload)
	-- upvalues: ReactModule (copy), DefaultContentPadding (copy), FoundationModule (copy), getFoundationVariant (copy)
	local Data = {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, DefaultContentPadding)
		})
	}
	
	for LayoutOrder, Value in ipairs(Button) do
		local ButtonVariant = Value.buttonVariant
		Data["Button" .. LayoutOrder] = ReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = LayoutOrder,
			text = Value.label.text,
			variant = getFoundationVariant(ButtonVariant),
			size = FoundationModule.Enums.InputSize.Small,
			fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
			onActivated = function()
				-- upvalues: Callback (copy), NotificationPayload (copy), Value (copy)
				if Callback and NotificationPayload then
					Callback(Value, NotificationPayload)
				end
			end
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, Data)
end

return function()
	-- upvalues: UseNotificationCardStateModule (copy), UseNotificationCardDataModule (copy), v19 (copy), ReactModule (copy), DefaultContentPadding (copy), FFlagStreamNotifCTARevampModule (copy), renderFoundationButtons (copy), ButtonStack (copy), DefaultButtonHeight (copy), GetFFlagStreamNotifCTARevampExposureModule (copy), StreamCtaExposureLogger (copy)
	local Button = UseNotificationCardStateModule("button")
	local UseNotificationCardDataModuleResult = UseNotificationCardDataModule()
	local HandleActions = UseNotificationCardDataModuleResult.handleActions
	local Buttons = v19(Button, HandleActions, UseNotificationCardDataModuleResult.notificationPayload)
	
	return if #Buttons > 0 then ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = 3,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, {
		UIPadding = ReactModule.createElement("UIPadding", { PaddingTop = UDim.new(0, DefaultContentPadding) }),
		ActionButtons = if FFlagStreamNotifCTARevampModule then renderFoundationButtons(Button, HandleActions, UseNotificationCardDataModuleResult.notificationPayload) else Buttons and ReactModule.createElement(ButtonStack, {
			buttonHeight = DefaultButtonHeight,
			buttons = Buttons,
			marginBetween = DefaultContentPadding
		}),
		ExposureLogger = if GetFFlagStreamNotifCTARevampExposureModule() then ReactModule.createElement(StreamCtaExposureLogger) else nil
	}) else nil
end