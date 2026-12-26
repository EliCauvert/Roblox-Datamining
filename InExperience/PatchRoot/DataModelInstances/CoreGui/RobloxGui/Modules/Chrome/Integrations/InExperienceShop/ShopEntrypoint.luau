-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.6ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReactModule = require(CorePackages.Packages.React)
local SignalsModule = require(CorePackages.Packages.Signals)
local ServiceModule = require(Chrome.Service)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local WindowSizeSignalModule = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local InitializeShopMenuControllerModule: (any, any) -> () = require(Chrome.Integrations.InExperienceShop.initializeShopMenuController)
local ShopChromeWrapperModule = require(Chrome.Integrations.InExperienceShop.ShopChromeWrapper)
local ShopWindowLayoutModule = require(Chrome.Integrations.InExperienceShop.ShopWindowLayout)
local FFlagLogFreeTrialDotAndMenuItemClickModule = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local MappedSignal = ChromeUtilsModule.MappedSignal
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local InExperienceShopModule = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableFreeTrialBlueDot = InExperienceShopModule.FFlagEnableFreeTrialBlueDot
local FFlagEnableShopPrefetch = InExperienceShopModule.FFlagEnableShopPrefetch
local FFlagHideShopMenuOnFailure = InExperienceShopModule.FFlagHideShopMenuOnFailure
local FFlagCenterInExperienceShopWindow = InExperienceShopModule.FFlagCenterInExperienceShopWindow
local FFlagFixInExperienceShopCursorLock = InExperienceShopModule.FFlagFixInExperienceShopCursorLock
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableMenuTrailingBadge = SharedFlagsModule.FFlagEnableMenuTrailingBadge
local FFlagKeepSideSheetOpenBesideMenu = SharedFlagsModule.FFlagKeepSideSheetOpenBesideMenu
local FFlagShowOfferBadge = SharedFlagsModule.FFlagShowOfferBadge
local FFlagExperienceShopNewIconography = InExperienceShopModule.FFlagExperienceShopNewIconography
local FFlagEnableAnyFreeTrialToolTipModule = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagEnableAnyFreeTrialToolTip)
local FFlagEnableFreeTrialShopMenuBadge = InExperienceShopModule.FFlagEnableFreeTrialShopMenuBadge
local FFlagMenuBadgePreferFreeTrialOverOffer = InExperienceShopModule.FFlagMenuBadgePreferFreeTrialOverOffer
local ShopCoreGuiToggleSupportedEngineFeature = game:GetEngineFeature("ShopCoreGuiToggleSupported")
local EnableOpenShopSignalEngineFeature = game:GetEngineFeature("EnableOpenShopSignal")
local NewMappedSignal = MappedSignal.new(ServiceModule:onIntegrationStatusChanged(), function()
	-- upvalues: ServiceModule (copy), ConstantsModule (copy)
	return ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
end)
local MaxWindowWidth = ShopWindowLayoutModule.MAX_WINDOW_WIDTH
local MaxWindowHeight = ShopWindowLayoutModule.MAX_WINDOW_HEIGHT
local NewWindowSizeSignal = WindowSizeSignalModule.new(MaxWindowWidth, MaxWindowHeight, false, true)
local InExperienceShopNewBadgeStorageKey = game:DefineFastString("InExperienceShopNewBadgeStorageKey", "InExperienceShopNewBadgeStorageKey")
local NewBadgeDismissalMaxCountInExperienceShop = game:DefineFastInt("NewBadgeDismissalMaxCountInExperienceShop", 5)
local FFlagEnableMenuTrailingBadge1 = game:DefineFastFlag("EnableNewBadgeInExperienceShop", false) and FFlagEnableMenuTrailingBadge
local CustomText = nil
local OfferBadgeTextSignal = nil
local DismissFunction = nil
local v1 = nil
local v2 = nil
local ReportActivated = nil

if FFlagShowOfferBadge then
	local InExperienceOffersModule = require(CorePackages.Workspace.Packages.InExperienceOffers)
	OfferBadgeTextSignal = InExperienceOffersModule.Utils.createOfferBadgeTextSignal(InExperienceOffersModule.FeatureKeys.RobloxShop)
	CustomText = OfferBadgeTextSignal
end
if FFlagEnableFreeTrialShopMenuBadge then
	local SubmitFreeTrialMenuBadgeModule = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialMenuBadge)
	local Callback = SubmitFreeTrialMenuBadgeModule()
	local Callback1 = OfferBadgeTextSignal
	v1 = Callback
	v2 = Callback1
	ReportActivated = SubmitFreeTrialMenuBadgeModule.reportActivated
	CustomText = if FFlagMenuBadgePreferFreeTrialOverOffer and Callback1 ~= nil then function(p1)
		-- upvalues: Callback (copy), Callback1 (copy)
		local CallbackResult = Callback(p1)
		
		if CallbackResult == nil then
			return Callback1(p1)
		else
			return CallbackResult
		end
	end elseif Callback1 == nil then Callback else function(p1)
		-- upvalues: Callback1 (copy), Callback (copy)
		local CallbackResult = Callback1(p1)
		
		if CallbackResult == nil then
			return Callback(p1)
		else
			return CallbackResult
		end
	end
	DismissFunction = SubmitFreeTrialMenuBadgeModule.dismiss
	local Flag = false
	
	local function reportTrialBadgeSeen()
		-- upvalues: Flag (ref), Callback (copy), FFlagMenuBadgePreferFreeTrialOverOffer (copy), Callback1 (copy), ServiceModule (copy), ConstantsModule (copy), SubmitFreeTrialMenuBadgeModule (copy)
		if Flag or Callback(false) == nil then return end
		if not FFlagMenuBadgePreferFreeTrialOverOffer and Callback1 ~= nil and Callback1(false) ~= nil then return end
		if ServiceModule:withinCurrentSubmenu(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
			Flag = true
			SubmitFreeTrialMenuBadgeModule.reportMounted()
			SubmitFreeTrialMenuBadgeModule.reportViewed()
		end
	end
	
	ServiceModule:currentSubMenu():connect(function()
		-- upvalues: ServiceModule (copy), ConstantsModule (copy), Flag (ref), reportTrialBadgeSeen (copy)
		if ServiceModule:withinCurrentSubmenu(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
			reportTrialBadgeSeen()
		else
			Flag = false
		end
	end)
	local _ = SignalsModule.createEffect(function(p1)
		-- upvalues: Callback (copy), FFlagMenuBadgePreferFreeTrialOverOffer (copy), Callback1 (copy), reportTrialBadgeSeen (copy)
		Callback(p1)
		
		if not FFlagMenuBadgePreferFreeTrialOverOffer and Callback1 ~= nil then
			Callback1(p1)
		end
		reportTrialBadgeSeen()
	end)
end
local Data = if FFlagEnableMenuTrailingBadge1 or CustomText ~= nil then {
	localStorageKey = InExperienceShopNewBadgeStorageKey,
	maxViewCount = if FFlagEnableMenuTrailingBadge1 then NewBadgeDismissalMaxCountInExperienceShop else 0,
	customText = CustomText
} else nil
local CoreGuiEnabled = if ShopCoreGuiToggleSupportedEngineFeature then StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All) or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.ExperienceShop) else false
local Flag1 = true

local function getInitialAvailability() --[[ Line: 172 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CoreGuiEnabled (ref), FFlagHideShopMenuOnFailure (copy), Flag1 (ref), ServiceModule (copy)
	if CoreGuiEnabled and not FFlagHideShopMenuOnFailure then
		return ServiceModule.AvailabilitySignal.Available
	else
		Flag1 = false
		
		return ServiceModule.AvailabilitySignal.Unavailable
	end
end

local function toggleShopWindow()
	-- upvalues: FFlagCenterInExperienceShopWindow (copy), ShopWindowLayoutModule (copy), ServiceModule (copy), ConstantsModule (copy)
	if FFlagCenterInExperienceShopWindow then
		ShopWindowLayoutModule.toggleInExperienceShopWindow()
	else
		ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
	end
end

local function isTrialMenuBadgeVisible(): boolean
	-- upvalues: v1 (ref), FFlagMenuBadgePreferFreeTrialOverOffer (copy), v2 (ref)
	local Callback = v1
	
	if Callback == nil or Callback(false) == nil then
		return false
	end
	if not FFlagMenuBadgePreferFreeTrialOverOffer then
		local Callback1 = v2
		
		if Callback1 ~= nil and Callback1(false) ~= nil then
			return false
		end
	end
	return true
end

local function reportShopOpenedFromMenuRow()
	-- upvalues: v1 (ref), FFlagMenuBadgePreferFreeTrialOverOffer (copy), v2 (ref), ReportActivated (ref), FFlagEnableFreeTrialBlueDot (copy), CorePackages (copy)
	local Callback = v1
	local Flag = nil
	
	if Callback == nil or Callback(false) == nil then
		Flag = false
	else
		local Flag1 = false
		
		if FFlagMenuBadgePreferFreeTrialOverOffer then
			Flag1 = true
		else
			local Callback2 = v2
			
			if Callback2 == nil or Callback2(false) == nil then
				Flag1 = true
			else
				Flag = false
			end
		end
		if Flag1 then
			Flag = true
		end
	end
	if Flag then
		local Callback1: () -> () = ReportActivated
		
		if Callback1 ~= nil then
			Callback1()
		end
		return
	elseif not FFlagEnableFreeTrialBlueDot then
		return
	end
	local SubmitFreeTrialBlueDotModule = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)
	
	if SubmitFreeTrialBlueDotModule.isHamburgerBlueDotShowing(false) then
		SubmitFreeTrialBlueDotModule.reportActivated()
	end
end

local function dismissTrialBadgeIfShopIsClosed() --[[ Line: 224 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: DismissFunction (ref), ServiceModule (copy), ConstantsModule (copy)
	if DismissFunction ~= nil and not ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
		DismissFunction()
	end
end

local Config = {
	label = "Feature.Avatar.Action.Shop",
	cachePosition = true,
	draggable = true
}
local InitialAvailability = getInitialAvailability()
Config.initialAvailability = InitialAvailability
Config.id = ConstantsModule.IN_EXPERIENCE_SHOP_ID
Config.sideSheetPlacement = SideSheetPlacement.AboveFold
Config.sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.WindowBesideSheet else nil
Config.windowSize = NewWindowSizeSignal
Config.startingWindowPosition = ShopWindowLayoutModule.getStartingWindowPosition()

function Config:activated()
	-- upvalues: FFlagLogFreeTrialDotAndMenuItemClickModule (copy), Chrome (copy), ServiceModule (copy), ConstantsModule (copy), reportShopOpenedFromMenuRow (copy), DismissFunction (ref), FFlagCenterInExperienceShopWindow (copy), ShopWindowLayoutModule (copy), dismissTrialBadgeIfShopIsClosed (copy)
	if FFlagLogFreeTrialDotAndMenuItemClickModule then
		local TrialIndicatorShopOpenModule = require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen)
		
		if not ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) and not TrialIndicatorShopOpenModule.isOutsideTrialIndicator() and ServiceModule:withinCurrentSubmenu(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
			reportShopOpenedFromMenuRow()
		end
	end
	dismissTrialBadgeIfShopIsClosed()
	if FFlagCenterInExperienceShopWindow then
		ShopWindowLayoutModule.toggleInExperienceShopWindow()
	else
		ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
	end
end

Config.menuTrailingBadgeConfig = Data
Config.isActivated = NewMappedSignal
Config.components = {
	Icon = function()
		-- upvalues: CommonIconModule (copy), FFlagExperienceShopNewIconography (copy), NewMappedSignal (copy)
		return CommonIconModule(if FFlagExperienceShopNewIconography then "ShoppingBasket" else "BuildingStore", nil, NewMappedSignal)
	end,
	Window = function()
		-- upvalues: ReactModule (copy), ShopChromeWrapperModule (copy), NewWindowSizeSignal (copy), MaxWindowWidth (copy), MaxWindowHeight (copy)
		return ReactModule.createElement(ShopChromeWrapperModule, {
			windowSize = NewWindowSizeSignal,
			maxWindowWidth = MaxWindowWidth,
			maxWindowHeight = MaxWindowHeight
		})
	end
}
local RegisterResult = ServiceModule:register(Config)

if FFlagFixInExperienceShopCursorLock then
	InitializeShopMenuControllerModule(GuiService, NewMappedSignal)
end
if FFlagEnableShopPrefetch then
	local PrefetchShopDataOnGameJoinModule = require(CorePackages.Workspace.Packages.InExperienceShop.prefetchShopDataOnGameJoin)
	
	if FFlagHideShopMenuOnFailure then
		task.spawn(PrefetchShopDataOnGameJoinModule, function(p1)
			-- upvalues: Flag1 (ref), CoreGuiEnabled (ref), RegisterResult (copy)
			if not p1 then return end
			Flag1 = true
			
			if CoreGuiEnabled then
				RegisterResult.availability:available()
			end
		end)
	else
		task.spawn(PrefetchShopDataOnGameJoinModule)
	end
end
if FFlagEnableAnyFreeTrialToolTipModule then
	require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialTooltips)()
end
if FFlagEnableFreeTrialBlueDot then
	require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)()
end
if EnableOpenShopSignalEngineFeature then
	MarketplaceService.OpenShopRequested:Connect(function(Player)
		-- upvalues: Players (copy), FFlagHideShopMenuOnFailure (copy), Flag1 (ref), ServiceModule (copy), ConstantsModule (copy), DismissFunction (ref), FFlagCenterInExperienceShopWindow (copy), ShopWindowLayoutModule (copy), dismissTrialBadgeIfShopIsClosed (copy)
		if Player == Players.LocalPlayer then
			if FFlagHideShopMenuOnFailure and not Flag1 then return end
			if not ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
				dismissTrialBadgeIfShopIsClosed()
				if FFlagCenterInExperienceShopWindow then
					ShopWindowLayoutModule.toggleInExperienceShopWindow()
					
					return
				end
				ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
			end
		end
	end)
end
if ShopCoreGuiToggleSupportedEngineFeature then
	local function updateShopAvailability()
		-- upvalues: CoreGuiEnabled (ref), FFlagHideShopMenuOnFailure (copy), Flag1 (ref), RegisterResult (copy), ServiceModule (copy), ConstantsModule (copy)
		if CoreGuiEnabled and (not FFlagHideShopMenuOnFailure or Flag1) then
			RegisterResult.availability:available()
			
			return
		end
		if ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
			ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
		end
		RegisterResult.availability:unavailable()
	end
	
	ChromeUtilsModule.setCoreGuiAvailability(RegisterResult, Enum.CoreGuiType.ExperienceShop, function(p1)
		-- upvalues: CoreGuiEnabled (ref), FFlagHideShopMenuOnFailure (copy), Flag1 (ref), RegisterResult (copy), ServiceModule (copy), ConstantsModule (copy)
		CoreGuiEnabled = p1
		
		if CoreGuiEnabled and (not FFlagHideShopMenuOnFailure or Flag1) then
			RegisterResult.availability:available()
			
			return
		end
		if ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) then
			ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
		end
		RegisterResult.availability:unavailable()
	end)
end
return RegisterResult