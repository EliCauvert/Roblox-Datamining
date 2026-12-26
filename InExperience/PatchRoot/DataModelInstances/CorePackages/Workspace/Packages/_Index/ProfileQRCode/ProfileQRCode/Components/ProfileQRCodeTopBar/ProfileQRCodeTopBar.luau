-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local IXPService = game:GetService("IXPService")
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local SocialCommonModule = require(Parent.SocialCommon)
local UIBloxModule = require(Parent.UIBlox)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local HeaderBar = UIBloxModule.App.Bar.HeaderBar
local IconButton = UIBloxModule.App.Button.IconButton
local IconSize = UIBloxModule.App.ImageSet.Enum.IconSize
local Images = UIBloxModule.App.ImageSet.Images
local TooltipOrientation = UIBloxModule.App.Dialog.Enum.TooltipOrientation
local WithTooltipFunction = UIBloxModule.App.Dialog.TooltipV2.withTooltip
local MakeBackButtonFunction = require(Parent.AppHeaderBar).makeBackButton
local ExternalEventConnection = RoactUtilsModule.ExternalEventConnection
local InputUtilities = SocialCommonModule.Utils.InputUtilities
local EventNamesModule = require(ProfileQRCode.Analytics.EventNames)
local TextKeysModule = require(ProfileQRCode.Common.TextKeys)
local UseAnalyticsModule = require(ProfileQRCode.Analytics.useAnalytics)
local UseAppPolicyFunction = UniversalAppPolicyModule.useAppPolicy
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseLastInputModeFunction = FocusNavigationUtilsModule.useLastInputMode
local FFlagProfileQRCodeFixFocusNavigationModule = require(ProfileQRCode.Flags.FFlagProfileQRCodeFixFocusNavigation)
local FFlagProfileQRCodeGamepadBackFixModule = require(ProfileQRCode.Flags.FFlagProfileQRCodeGamepadBackFix)

local function getTooltipWasShown(p1): boolean
	-- upvalues: AppStorageService (copy)
	local p2 = p1 or AppStorageService
	assert(p2 ~= nil, "AppStorageService is not nil")
	local Success, Result = pcall(function()
		-- upvalues: p2 (ref)
		return p2:GetItem("QrCodeScannerTooltipSeen")
	end)
	
	return if Success and Result ~= nil then Result == "true" else false
end

local function setTooltipWasShown(p1, p2)
	-- upvalues: AppStorageService (copy)
	local p3 = p1 or AppStorageService
	assert(p3 ~= nil, "AppStorageService is not nil")
	pcall(function()
		-- upvalues: p3 (ref), p2 (copy)
		p3:SetItem("QrCodeScannerTooltipSeen", (tostring(p2)))
		p3:Flush()
	end)
end

return function(p1)
	-- upvalues: FFlagProfileQRCodeFixFocusNavigationModule (copy), UseLastInputModeFunction (copy), UseAnalyticsModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), UseAppPolicyFunction (copy), ReactModule (copy), AppStorageService (copy), EventNamesModule (copy), InputUtilities (copy), IXPService (copy), AppUserLayers (copy), CoreGui (copy), TooltipOrientation (copy), WithTooltipFunction (copy), IconButton (copy), Images (copy), IconSize (copy), ExternalEventConnection (copy), UserInputService (copy), MakeBackButtonFunction (copy), HeaderBar (copy), FFlagProfileQRCodeGamepadBackFixModule (copy)
	local IsFocus = if FFlagProfileQRCodeFixFocusNavigationModule then UseLastInputModeFunction() == "Focus" else nil
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseLocalizationResult = UseLocalizationFunction({
		title = TextKeysModule.Title,
		tooltipBodyText = TextKeysModule.TooltipText,
		tooltipHeaderText = TextKeysModule.TooltipTitle
	})
	local UseAppPolicyResult = UseAppPolicyFunction(function(p2)
		return p2.getFriendCodeQrCodeScannerEnabled()
	end)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), AppStorageService (upval), UseStateResult2 (copy), UseAnalyticsModuleResult (copy), EventNamesModule (upval)
		local AppStorageService1 = p1.appStorageService or AppStorageService
		assert(AppStorageService1 ~= nil, "AppStorageService is not nil")
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService1 (ref)
			return AppStorageService1:GetItem("QrCodeScannerTooltipSeen")
		end)
		local IsTrue: boolean = if Success and Result ~= nil then Result == "true" else false
		UseStateResult2(not IsTrue)
		
		if not IsTrue then
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.QRCodeScannerTooltipShown)
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: InputUtilities (upval), UseStateResult (copy), UseStateResult2 (copy), p1 (copy), AppStorageService (upval)
		if InputUtilities.isActivationInput(p2) and UseStateResult then
			UseStateResult2(false)
			local AppStorageService1 = p1.appStorageService or AppStorageService
			assert(AppStorageService1 ~= nil, "AppStorageService is not nil")
			local Enabled = true
			pcall(function()
				-- upvalues: AppStorageService1 (ref), Enabled (copy)
				AppStorageService1:SetItem("QrCodeScannerTooltipSeen", (tostring(Enabled)))
				AppStorageService1:Flush()
			end)
		end
	end, { UseStateResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: IXPService (upval), AppUserLayers (upval), UseAnalyticsModuleResult (copy), EventNamesModule (upval), p1 (copy)
		IXPService:LogUserLayerExposure(AppUserLayers.ProfileQRCodeScannerLayer)
		UseAnalyticsModuleResult.fireEvent(EventNamesModule.QRCodeScannerOpened)
		p1.openQrCodeScanner()
	end, { p1.openQrCodeScanner })
	local TooltipBodyText = UseLocalizationResult.tooltipBodyText
	local TooltipHeaderText = UseLocalizationResult.tooltipHeaderText
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: TooltipBodyText (copy), TooltipHeaderText (copy), UseStateResult (copy), CoreGui (upval), TooltipOrientation (upval), WithTooltipFunction (upval), ReactModule (upval), IconButton (upval), Images (upval), IconSize (upval), UseResult1 (copy), ExternalEventConnection (upval), UserInputService (upval), UseResult (copy)
		return WithTooltipFunction({
			bodyText = TooltipBodyText,
			headerText = TooltipHeaderText
		}, {
			DisplayOrder = 10,
			active = UseStateResult,
			guiTarget = CoreGui,
			preferredOrientation = TooltipOrientation.Bottom
		}, function(OnAbsolutePositionChanged)
			-- upvalues: ReactModule (upval), IconButton (upval), Images (upval), IconSize (upval), UseResult1 (upval), ExternalEventConnection (upval), UserInputService (upval), UseResult (upval)
			return ReactModule.createElement(IconButton, {
				icon = Images["icons/actions/scan"],
				iconSize = IconSize.Medium,
				onActivated = UseResult1,
				size = UDim2.fromOffset(0, 0),
				onAbsolutePositionChanged = OnAbsolutePositionChanged,
				[ReactModule.Change.AbsoluteSize] = OnAbsolutePositionChanged
			}, {
				InputBeganConnection = ReactModule.createElement(ExternalEventConnection, {
					event = UserInputService.InputBegan,
					callback = UseResult
				})
			})
		end)
	end, {
		UseResult1,
		UseAppPolicyResult,
		UseStateResult,
		TooltipBodyText,
		TooltipHeaderText
	})
	local BackButton = MakeBackButtonFunction(p1.onClose)
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		ZIndex = 2,
		Size = UDim2.new(1, 0, 0, 56),
		LayoutOrder = p1.layoutOrder
	}, {
		headerBar = ReactModule.createElement(HeaderBar, {
			isSecondary = true,
			backgroundTransparency = 1,
			barHeight = 56,
			title = UseLocalizationResult.title,
			renderLeft = if FFlagProfileQRCodeGamepadBackFixModule or FFlagProfileQRCodeFixFocusNavigationModule and not IsFocus then BackButton elseif FFlagProfileQRCodeFixFocusNavigationModule then nil else BackButton,
			renderRight = if UseAppPolicyResult then UseResult2 else nil
		})
	})
end