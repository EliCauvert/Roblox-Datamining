-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local ServiceModule = require(Chrome.Service)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local VideoCaptureService = game:GetService("VideoCaptureService")
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local SocialService = game:GetService("SocialService")
local StarterGui = game:GetService("StarterGui")
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtilsModule.MappedSignal
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ConstantsModule = require(RobloxGui.Modules.TopBar.Constants)
local ApplyDisplayScaleResult = ConstantsModule.ApplyDisplayScale(ConstantsModule.TopBarHeight)
local SelfieView = Chrome.Parent.SelfieView
local GetFFlagChromeSelfViewIgnoreCoreGuiModule = require(Chrome.Flags.GetFFlagChromeSelfViewIgnoreCoreGui)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlagsModule.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlagsModule.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlayModule = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlagsModule.FFlagKeepSideSheetOpenBesideMenu
local Module = require(SelfieView)
local FaceChatUtilsModule = require(SelfieView.Utils.FaceChatUtils)
local SizingUtilsModule = require(SelfieView.Utils.SizingUtils)
local SelfieViewPolicyModule = require(SelfieView.Utils.SelfieViewPolicy)
local AvailabilitySignalState = require(Chrome.ChromeShared.Service.ChromeUtils).AvailabilitySignalState
local WindowSizeSignalModule = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local ViewportUtilModule = require(Chrome.ChromeShared.Service.ViewportUtil)
local Size = SizingUtilsModule.getSize(ViewportUtilModule.screenSize:get(), false)
local NewWindowSizeSignal = WindowSizeSignalModule.new(Size.X, Size.Y)
local ConstantsModule1 = require(Chrome.ChromeShared.Unibar.Constants)
local FFlagSelfieViewUseExtractedModulesModule = require(RobloxGui.Modules.Flags.FFlagSelfieViewUseExtractedModules)
local GetSelfieViewAvailabilityModule = require(SelfieView.Utils.getSelfieViewAvailability)
local GetSelfViewCornerPositionModule = require(SelfieView.Utils.getSelfViewCornerPosition)
local NewResult = require(RobloxGui.Modules.SelfView.Analytics).new()
local SelfieViewId = ConstantsModule1.SELFIE_VIEW_ID
local CloudClientService = if FFlagUseUIOverlayForCloudPlay and FFlagAllowGrayUnsupportedFeatures then InExperienceCloudPlayModule.getCloudClientService() else nil
local IsCloudClient = CloudClientService ~= nil and CloudClientService.IsCloudClient

local function showUnsupportedSnackbar()
	-- upvalues: InExperienceCloudPlayModule (copy)
	InExperienceCloudPlayModule.showUnsupportedFeatureSnackbar("SelfView")
end

local NewMappedSignal = MappedSignal.new(ServiceModule:onIntegrationStatusChanged(), function()
	-- upvalues: ServiceModule (copy), SelfieViewId (copy)
	return ServiceModule:isWindowOpen(SelfieViewId)
end)
local Connection = nil
local Connection1 = nil
local RegisterResult = ServiceModule:register({
	label = "CoreScripts.TopBar.SelfViewLabel",
	windowDefaultOpen = false,
	draggable = true,
	cachePosition = true,
	id = SelfieViewId,
	sideSheetPlacement = SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	windowSize = NewWindowSizeSignal,
	initialAvailability = AvailabilitySignalState.Unavailable,
	persistWindowState = not IsCloudClient,
	activated = function()
		-- upvalues: ServiceModule (copy), SelfieViewId (copy)
		ServiceModule:toggleWindow(SelfieViewId)
	end,
	disabledActivated = if IsCloudClient then showUnsupportedSnackbar else nil,
	isActivated = NewMappedSignal,
	isDisabled = if IsCloudClient then true else nil,
	components = {
		Icon = function(_)
			-- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule1 (copy), ReactModule (copy), CommonIconModule (copy), NewMappedSignal (copy), Module (copy), ServiceModule (copy), SelfieViewId (copy)
			local IconSize = if FFlagTokenizeUnibarConstantsWithStyleProvider then UnibarStyle.use().ICON_SIZE else ConstantsModule1.ICON_SIZE
			
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, IconSize, 0, IconSize)
			}, {
				CommonIconModule("icons/controls/selfieOff", "icons/controls/selfie", NewMappedSignal),
				CameraStatusDot = if Module.useCameraOn() and not ServiceModule:isWindowOpen(SelfieViewId) then ReactModule.createElement(Module.CameraStatusDot, { ZIndex = 2, Position = UDim2.fromScale(0.8, 0.7) }) else nil
			}, {})
		end,
		Window = function(_)
			-- upvalues: ServiceModule (copy), SelfieViewId (copy), ReactModule (copy), Module (copy), NewWindowSizeSignal (copy)
			local DragConnectionResult = ServiceModule:dragConnection(SelfieViewId)
			
			return ReactModule.createElement(Module.Window, {
				id = SelfieViewId,
				windowSize = NewWindowSizeSignal,
				isDraggedOut = DragConnectionResult ~= nil and DragConnectionResult.connection ~= nil
			}, {})
		end
	}
})
ViewportUtilModule.screenSize:connect(function(p1)
	-- upvalues: ServiceModule (copy), SelfieViewId (copy), SizingUtilsModule (copy), NewWindowSizeSignal (copy)
	if not ServiceModule:isWindowOpen(SelfieViewId) then
		local Size = SizingUtilsModule.getSize(p1, NewWindowSizeSignal:getIsLarge())
		NewWindowSizeSignal:requestSize(Size.X, Size.Y)
	end
end, true)

local function Callback()
	-- upvalues: StarterGui (copy), FFlagSelfieViewUseExtractedModulesModule (copy), GetFFlagChromeSelfViewIgnoreCoreGuiModule (copy), FaceChatUtilsModule (copy), GetSelfieViewAvailabilityModule (copy), IsCloudClient (copy), RegisterResult (copy)
	local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView)
	
	if FFlagSelfieViewUseExtractedModulesModule then
		local FFlagChromeSelfViewIgnoreCoreGuiModule = GetFFlagChromeSelfViewIgnoreCoreGuiModule()
		
		if not FFlagChromeSelfViewIgnoreCoreGuiModule and not CoreGuiEnabled and FaceChatUtilsModule.isCameraOn() then
			FaceChatUtilsModule.toggleVideoAnimation()
		end
		if GetSelfieViewAvailabilityModule({
			coreGuiEnabled = CoreGuiEnabled,
			ignoreCoreGui = FFlagChromeSelfViewIgnoreCoreGuiModule,
			isUnsupportedInCloudPlay = IsCloudClient,
			permissions = if FFlagChromeSelfViewIgnoreCoreGuiModule or CoreGuiEnabled then if IsCloudClient then nil else FaceChatUtilsModule.getPermissions() else nil
		}) == "available" then
			RegisterResult.availability:available()
		else
			RegisterResult.availability:unavailable()
		end
	elseif not GetFFlagChromeSelfViewIgnoreCoreGuiModule() and not CoreGuiEnabled then
		if FaceChatUtilsModule.isCameraOn() then
			FaceChatUtilsModule.toggleVideoAnimation()
		end
		RegisterResult.availability:unavailable()
	elseif IsCloudClient then
		RegisterResult.availability:available()
	else
		local Permissions = FaceChatUtilsModule.getPermissions()
		local UserCamEligible = Permissions.userCamEligible or Permissions.userMicEligible
		
		if (Permissions.placeCamEnabled or Permissions.placeMicEnabled) and UserCamEligible then
			RegisterResult.availability:available()
		else
			RegisterResult.availability:unavailable()
		end
	end
end

local function v50() --[[ Line: 196 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FaceChatUtilsModule (copy), NewResult (copy)
	local Permissions = FaceChatUtilsModule.getPermissions()
	NewResult:reportExperienceSettings(true, Permissions.placeCamEnabled, Permissions.placeMicEnabled)
	NewResult:reportUserAccountSettings(Permissions.userCamEnabled, Permissions.userMicEnabled)
end

if FFlagEnableConsoleExpControls and not IsCloudClient then
	local ReadResult = SelfieViewPolicyModule.PolicyImplementation.read()
	
	if not (if ReadResult then SelfieViewPolicyModule.Mapper(ReadResult).eligibleForSelfieViewFeature() else false) then
		RegisterResult.availability:forceUnavailable()
	end
end
if game:GetEngineFeature("VideoCaptureService") then
	Callback()
	VideoCaptureService.Started:Connect(Callback)
	VideoCaptureService.Stopped:Connect(Callback)
	VideoCaptureService.DevicesChanged:Connect(Callback)
	FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(Callback)
	FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(Callback)
	v50()
end
StarterGui.CoreGuiChangedSignal:Connect(Callback)

if game:GetEngineFeature("EnableSelfViewToggleApi") then
	if Connection then
		Connection:Disconnect()
	end
	if Connection1 then
		Connection1:Disconnect()
	end
	local _ = SocialService.SelfViewVisible:Connect(function(SelfViewPosition)
		-- upvalues: IsCloudClient (copy), ConstantsModule (copy), ServiceModule (copy), SelfieViewId (copy), NewWindowSizeSignal (copy), ViewportUtilModule (copy), FFlagSelfieViewUseExtractedModulesModule (copy), GetSelfViewCornerPositionModule (copy), ApplyDisplayScaleResult (copy), ConstantsModule1 (copy)
		if IsCloudClient then return end
		local ApplyDisplayScaleResult1 = ConstantsModule.ApplyDisplayScale(ConstantsModule.ScreenSideOffset)
		
		if not ServiceModule:isWindowOpen(SelfieViewId) then
			local GetResult = NewWindowSizeSignal:get()
			local GetResult1 = ViewportUtilModule.screenSize:get()
			local SelfViewCornerPositionModule = if FFlagSelfieViewUseExtractedModulesModule then GetSelfViewCornerPositionModule(SelfViewPosition, {
				screenSize = GetResult1,
				windowSize = GetResult,
				topBarHeight = ApplyDisplayScaleResult,
				screenSideOffset = ApplyDisplayScaleResult1,
				windowPadding = ConstantsModule1.WINDOW_DEFAULT_PADDING
			}) elseif SelfViewPosition == Enum.SelfViewPosition.TopLeft then UDim2.fromOffset(ApplyDisplayScaleResult1, ConstantsModule1.WINDOW_DEFAULT_PADDING) elseif SelfViewPosition == Enum.SelfViewPosition.TopRight then UDim2.fromOffset(GetResult1.X - (GetResult.X.Offset + ApplyDisplayScaleResult1), ConstantsModule1.WINDOW_DEFAULT_PADDING) elseif SelfViewPosition == Enum.SelfViewPosition.BottomLeft then UDim2.fromOffset(ApplyDisplayScaleResult1, GetResult1.Y - (ApplyDisplayScaleResult + GetResult.Y.Offset + ConstantsModule1.WINDOW_DEFAULT_PADDING)) elseif SelfViewPosition == Enum.SelfViewPosition.BottomRight then UDim2.fromOffset(GetResult1.X - (GetResult.X.Offset + ApplyDisplayScaleResult1), GetResult1.Y - (ApplyDisplayScaleResult + GetResult.Y.Offset + ConstantsModule1.WINDOW_DEFAULT_PADDING)) else nil
			ServiceModule:toggleWindow(SelfieViewId)
			
			if SelfViewCornerPositionModule then
				ServiceModule:updateWindowPosition(SelfieViewId, SelfViewCornerPositionModule)
			end
		end
	end)
	local _ = SocialService.SelfViewHidden:Connect(function()
		-- upvalues: ServiceModule (copy), SelfieViewId (copy)
		if ServiceModule:isWindowOpen(SelfieViewId) then
			ServiceModule:toggleWindow(SelfieViewId)
		end
	end)
end
return RegisterResult