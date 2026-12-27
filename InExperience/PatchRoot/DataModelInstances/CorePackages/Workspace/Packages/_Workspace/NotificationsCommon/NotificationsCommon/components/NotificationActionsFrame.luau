local Parent = script.Parent.Parent
local Context = Parent.context
local ReactModule = require(Parent.Parent.React)
local UIBlox = require(Parent.dependencies).UIBlox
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

local function _(Alert)
	-- upvalues: TypeModule (copy), ButtonType (copy)
	return if Alert == TypeModule.SENDERButtonStyleEnum.Growth then ButtonType.PrimaryContextual elseif Alert == TypeModule.SENDERButtonStyleEnum.Primary then ButtonType.PrimarySystem elseif Alert == TypeModule.SENDERButtonStyleEnum.Secondary then ButtonType.Secondary elseif Alert == TypeModule.SENDERButtonStyleEnum.Alert then ButtonType.Alert else ButtonType.Secondary
end

local function v18(Button, Callback, NotificationPayload)
	-- upvalues: UseTokensFunction (copy), TypeModule (copy), ButtonType (copy)
	local CaptionLarge = UseTokensFunction().Typography.CaptionLarge
	local List = {}
	
	if Button then
		for _, value in ipairs(Button) do
			local ButtonStyle = value.buttonStyle
			table.insert(List, {
				buttonType = if ButtonStyle == TypeModule.SENDERButtonStyleEnum.Growth then ButtonType.PrimaryContextual elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Primary then ButtonType.PrimarySystem elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Secondary then ButtonType.Secondary elseif ButtonStyle == TypeModule.SENDERButtonStyleEnum.Alert then ButtonType.Alert else ButtonType.Secondary,
				props = {
					text = value.label.text,
					fontStyle = CaptionLarge,
					onActivated = function()
						-- upvalues: Callback (copy), NotificationPayload (copy), value (copy)
						if Callback and NotificationPayload then
							Callback(value, NotificationPayload)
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
			
			return
		end
	end, {})
	
	return nil
end

local _ = function(p1)
	-- upvalues: FoundationModule (copy)
	return if p1 == "soft_emphasis" then FoundationModule.Enums.ButtonVariant.SoftEmphasis elseif p1 == "alert" then FoundationModule.Enums.ButtonVariant.Alert else FoundationModule.Enums.ButtonVariant.Standard
end

local function renderFoundationButtons(Button, Callback, NotificationPayload)
	-- upvalues: ReactModule (copy), DefaultContentPadding (copy), FoundationModule (copy)
	local config = {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, DefaultContentPadding)
		})
	}
	
	for LayoutOrder, value in ipairs(Button) do
		local ButtonVariant = value.buttonVariant
		config["Button" .. LayoutOrder] = ReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = LayoutOrder,
			text = value.label.text,
			variant = if ButtonVariant == "soft_emphasis" then FoundationModule.Enums.ButtonVariant.SoftEmphasis elseif ButtonVariant == "alert" then FoundationModule.Enums.ButtonVariant.Alert else FoundationModule.Enums.ButtonVariant.Standard,
			size = FoundationModule.Enums.InputSize.Small,
			fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
			onActivated = function()
				-- upvalues: Callback (copy), NotificationPayload (copy), value (copy)
				if Callback and NotificationPayload then
					Callback(value, NotificationPayload)
				end
			end
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, config)
end

return function()
	-- upvalues: UseNotificationCardStateModule (copy), UseNotificationCardDataModule (copy), v18 (copy), ReactModule (copy), DefaultContentPadding (copy), FFlagStreamNotifCTARevampModule (copy), renderFoundationButtons (copy), ButtonStack (copy), DefaultButtonHeight (copy), GetFFlagStreamNotifCTARevampExposureModule (copy), StreamCtaExposureLogger (copy)
	local Button = UseNotificationCardStateModule("button")
	local UseNotificationCardDataModuleResult = UseNotificationCardDataModule()
	local HandleActions = UseNotificationCardDataModuleResult.handleActions
	local Buttons = v18(Button, HandleActions, UseNotificationCardDataModuleResult.notificationPayload)
	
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