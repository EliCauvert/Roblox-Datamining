-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local ConstantsModule = require(StreamNotifications.constants)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UIBloxModule = require(Parent.UIBlox)
local FoundationModule = require(Parent.Foundation)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseTokensFunction = FoundationModule.Hooks.useTokens
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local IconButton = UIBloxModule.App.Button.IconButton
local IconSize = UIBloxModule.App.ImageSet.Enum.IconSize
local UserInputService = game:GetService("UserInputService")
local EventStream = require(StreamNotifications.analytics.analyticsService).EventStream
local NotificationHelper = require(Parent.NotificationsCommon).NotificationHelper
local AnalyticsConstantsModule = require(StreamNotifications.analytics.analyticsConstants)
local StreamNotificationDropdownExperimentationModule = require(StreamNotifications.StreamNotificationDropdownExperimentation)
local StreamNotificationSettingsExperimentationModule = require(StreamNotifications.StreamNotificationSettingsExperimentation)
local StreamNotificationSettingsActivationModule = require(StreamNotifications.StreamNotificationSettingsActivation)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagStreamNotificationUXSettingsHeader = SharedFlagsModule.FFlagStreamNotificationUXSettingsHeader
local FFlagLuaAppAddTestIdsForArrow = SharedFlagsModule.FFlagLuaAppAddTestIdsForArrow

local function getSettingsButtonSize(HeaderHeight, Padding: number): number --[[ Line: 36 | Recovered 5 calls inlined by the compiler ]]
	return HeaderHeight - Padding * 2
end

return function(p1)
	-- upvalues: UseStyleFunction (copy), UseTokensFunction (copy), NormalizeFontFaceFunction (copy), UserInputService (copy), UseLocalizationFunction (copy), ConstantsModule (copy), StreamNotificationDropdownExperimentationModule (copy), FFlagStreamNotificationUXSettingsHeader (copy), UseDispatchFunction (copy), StreamNotificationSettingsExperimentationModule (copy), StreamNotificationSettingsActivationModule (copy), ReactModule (copy), FFlagLuaAppAddTestIdsForArrow (copy), IconButton (copy), IconSize (copy), NotificationHelper (copy), EventStream (copy), AnalyticsConstantsModule (copy), getSettingsButtonSize (copy)
	local UseStyleResult = UseStyleFunction()
	local UseTokensResult = UseTokensFunction()
	local NormalizeFontFaceResult = NormalizeFontFaceFunction(UseTokensResult.Typography.HeadingSmall.Font)
	local FontSize = UseTokensResult.Typography.HeadingSmall.FontSize
	local Y = if UserInputService.StatusBarSize and p1.isSmallScreen then UserInputService.StatusBarSize.Y else 0
	local UseLocalizationResult = UseLocalizationFunction({ headerText = ConstantsModule.Text.HeaderKey })
	local DropdownEnabled = StreamNotificationDropdownExperimentationModule.getDropdownEnabled()
	local SettingsGearEnabled = false
	
	local function OnActivated() end
	
	if FFlagStreamNotificationUXSettingsHeader then
		local UseDispatchResult = UseDispatchFunction()
		SettingsGearEnabled = StreamNotificationSettingsExperimentationModule.getSettingsGearEnabled()
		OnActivated = StreamNotificationSettingsActivationModule.createOnSettingsActivated(SettingsGearEnabled, DropdownEnabled, p1.displayStream, UseDispatchResult)
	end
	if DropdownEnabled then
		local HeaderMinHeight = ConstantsModule.Dropdown.HeaderMinHeight
		local SettingsButtonSize = getSettingsButtonSize(HeaderMinHeight, ConstantsModule.DefaultPadding)
		
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, HeaderMinHeight)
		}, {
			HeaderText = ReactModule.createElement("TextLabel", {
				Text = UseLocalizationResult and UseLocalizationResult.headerText,
				FontFace = NormalizeFontFaceResult,
				TextSize = FontSize,
				TextColor3 = UseStyleResult.Theme.TextEmphasis.Color,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				Size = UDim2.new(1, -(if SettingsGearEnabled then SettingsButtonSize else 0), 1, 0),
				BackgroundTransparency = 1,
				[ReactModule.Tag] = if FFlagLuaAppAddTestIdsForArrow then "data-testid=--stream-notifications-header-title" else nil
			}),
			SettingsButton = if FFlagStreamNotificationUXSettingsHeader and SettingsGearEnabled then ReactModule.createElement(IconButton, {
				anchorPoint = Vector2.new(1, 0.5),
				iconSize = IconSize.Medium,
				icon = ConstantsModule.Modal.SettingsIcon,
				position = UDim2.new(1, 0, 0.5, 0),
				size = UDim2.fromOffset(SettingsButtonSize, SettingsButtonSize),
				onActivated = OnActivated
			}) else nil
		})
	else
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, ConstantsModule.Modal.HeaderHeight + Y)
		}, {
			HeaderFrame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, ConstantsModule.Modal.HeaderHeight),
				Position = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1)
			}, {
				CloseModal = ReactModule.createElement(IconButton, {
					layoutOrder = 1,
					anchorPoint = Vector2.new(0, 0),
					iconSize = IconSize.Medium,
					icon = if p1.isSmallScreen then ConstantsModule.Modal.BackIcon else ConstantsModule.Modal.CloseIcon,
					size = UDim2.new(0, getSettingsButtonSize(ConstantsModule.Modal.HeaderHeight, ConstantsModule.Modal.Padding), 0, getSettingsButtonSize(ConstantsModule.Modal.HeaderHeight, ConstantsModule.Modal.Padding)),
					position = UDim2.fromOffset(ConstantsModule.Modal.Padding, ConstantsModule.Modal.Padding),
					onActivated = function()
						-- upvalues: p1 (copy), NotificationHelper (upval), EventStream (upval), AnalyticsConstantsModule (upval)
						p1.displayStream(false)
						NotificationHelper.fireEvent(EventStream, AnalyticsConstantsModule.Context.click, AnalyticsConstantsModule.EventNames.closeContent, {
							closeMethod = AnalyticsConstantsModule.CloseMethod.closeIcon
						})
					end
				}),
				HeaderText = ReactModule.createElement("TextLabel", {
					Text = UseLocalizationResult and UseLocalizationResult.headerText,
					FontFace = NormalizeFontFaceResult,
					TextSize = FontSize,
					TextColor3 = UseStyleResult.Theme.TextEmphasis.Color,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(1, 0, 0, ConstantsModule.Modal.HeaderHeight),
					BackgroundTransparency = 1,
					[ReactModule.Tag] = if FFlagLuaAppAddTestIdsForArrow then "data-testid=--stream-notifications-header-title" else nil
				}),
				SettingsButton = if FFlagStreamNotificationUXSettingsHeader and SettingsGearEnabled then ReactModule.createElement(IconButton, {
					anchorPoint = Vector2.new(1, 0),
					iconSize = IconSize.Medium,
					icon = ConstantsModule.Modal.SettingsIcon,
					position = UDim2.new(1, -ConstantsModule.Modal.Padding, 0, ConstantsModule.Modal.Padding),
					size = UDim2.fromOffset(getSettingsButtonSize(ConstantsModule.Modal.HeaderHeight, ConstantsModule.Modal.Padding), getSettingsButtonSize(ConstantsModule.Modal.HeaderHeight, ConstantsModule.Modal.Padding)),
					onActivated = OnActivated
				}) else nil
			})
		})
	end
end