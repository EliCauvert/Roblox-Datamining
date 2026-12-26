-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Parent = script.Parent
local _ = require(Parent.Chrome)
local _ = require(Parent.Signals)
local CreateLazyComponentFunction = require(Parent.RoactUtils).Components.createLazyComponent
local ConstantsModule = require(script.Common.Constants)
local FlagsModule = require(script.Flags)
local IsFIntSideSheetLoadBehaviorMatch = FlagsModule.FIntSideSheetLoadBehavior == ConstantsModule.SideSheetLoadBehavior.Startup

return {
	Enums = require(script.Common.Enums),
	Constants = ConstantsModule,
	Analytics = require(script.Analytics.AnalyticsConstants),
	Flags = FlagsModule,
	SideSheet = if IsFIntSideSheetLoadBehaviorMatch then require(script.SideSheet) else nil,
	SideSheetTraversalButton = if FlagsModule.FFlagMoveTraversalButtonToSideSheet then require(script.Components.SideSheetTraversalButton) else nil,
	AccountUpsell = if IsFIntSideSheetLoadBehaviorMatch then require(script.Components.AccountUpsell) else CreateLazyComponentFunction(function()
		return require(script.Components.AccountUpsell)
	end),
	RobuxWidget = CreateLazyComponentFunction(function()
		return require(script.RobuxWidget)
	end),
	createSideSheet = function(p1, p2, p3)
		return require(script.SideSheet).createSideSheet(p1, p2, p3)
	end,
	scheduleSideSheetCreation = require(script.Utils.scheduleSideSheetCreation),
	toggleSideSheet = require(script.Utils.toggleSideSheet),
	getDidSideSheetOpenWithPeoplePage = function(p1)
		return require(script.Utils.getDidSideSheetOpenWithPeoplePage)(p1)
	end,
	setDidSideSheetOpenWithPeoplePage = function(p1)
		require(script.Stores.GetSideSheetConfigStore)(false).setDidSideSheetOpenWithPeoplePage(p1)
	end,
	getHasRoomForPeoplePage = function(p1, p2)
		-- upvalues: FlagsModule (copy)
		if FlagsModule.FFlagKeepSideSheetOpenBesideMenu then
			return require(script.Utils.getHasRoomForPeoplePage)(p1, p2)
		else
			return require(script.Utils.getHasRoomForPeoplePage)()
		end
	end,
	getIsPeoplePageOpen = function(p1)
		return require(script.Utils.getIsPeoplePageOpen)(p1)
	end,
	getSideSheetAnimationDuration = function()
		return require(script.Utils.getSideSheetAnimationDuration)()
	end,
	useDeferUntilSideSheetSettled = function(p1, p2)
		return require(script.Hooks.useDeferUntilSideSheetSettled)(p1, p2)
	end,
	getSideSheetDrawerWidth = function(p1)
		return require(script.Utils.getSideSheetDrawerWidth)(p1)
	end,
	getSideSheetMenuPageHeight = function(p1, p2)
		return require(script.Utils.getSideSheetMenuPageHeight)(p1, p2)
	end,
	getSideSheetMenuPageWidth = function(p1, p2, p3)
		return require(script.Utils.getSideSheetMenuPageWidth)(p1, p2, p3)
	end,
	getSideSheetVisibility = require(script.Utils.getSideSheetVisibility),
	registerInGameMenuPeoplePageActions = require(script.Utils.registerInGameMenuPeoplePageActions),
	registerSideSheetIntegrations = require(script.Utils.registerSideSheetIntegrations),
	setupInGameMenuPeoplePageActions = function(p1)
		require(script.Utils.setupInGameMenuPeoplePageActions)(p1)
	end,
	setupPeoplePageOpenTracking = function(p1)
		require(script.Utils.setupPeoplePageOpenTracking)(p1)
	end,
	closePeoplePageWhenNoRoomBesideSideSheet = function(p1)
		return require(script.Utils.closePeoplePageWhenNoRoomBesideSideSheet)(p1)
	end,
	doesMenuPageCloseSideSheet = function(p1)
		return require(script.Utils.doesMenuPageCloseSideSheet)(p1)
	end,
	doesMenuStayOpenAloneOnSideSheetRelease = function(p1, p2, p3)
		return require(script.Utils.sideSheetBesideMenuPolicy).doesMenuStayOpenAloneOnSideSheetRelease(p1, p2, p3)
	end,
	getAreaBesideSideSheet = function(p1, p2, p3)
		-- upvalues: FlagsModule (copy)
		if FlagsModule.FFlagKeepSideSheetOpenBesideMenu then
			return require(script.Utils.sideSheetBesideMenuPolicy).getAreaBesideSideSheet(p1, p2, p3)
		else
			return require(script.Utils.sideSheetBesideMenuPolicy).getAreaBesideSideSheet(p1, p2)
		end
	end,
	getBesideSideSheetWindowArea = function(p1)
		-- upvalues: FlagsModule (copy)
		if FlagsModule.FFlagKeepSideSheetOpenBesideMenu then
			return require(script.Utils.sideSheetBesideMenuPolicy).getBesideSideSheetWindowArea(p1)
		else
			return require(script.Utils.sideSheetBesideMenuPolicy).getBesideSideSheetWindowArea()
		end
	end,
	getClaimedWindowAreaBesideSideSheet = function(p1, p2)
		-- upvalues: Parent (copy)
		return require(Parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)(p1, p2)
	end,
	getWindowPositionBesideSideSheet = function(p1, p2, p3, p4)
		return require(script.Utils.sideSheetBesideMenuPolicy).getWindowPositionBesideSideSheet(p1, p2, p3, p4)
	end,
	getWindowShownBesideSideSheet = function(p1)
		-- upvalues: Parent (copy)
		return require(Parent.InExperienceSideSheetStore.windowShownBesideSideSheet).getWindowShownBesideSideSheet(p1)
	end,
	isWindowBesideSideSheet = function(p1)
		return require(script.Utils.sideSheetBesideMenuPolicy).isWindowBesideSideSheet(p1)
	end,
	getIsMenuShownBesideSideSheet = function(p1)
		return require(script.Stores.GetSideSheetConfigStore)(p1).getIsMenuShownBesideSideSheet(p1)
	end,
	setIsMenuShownBesideSideSheet = function(p1)
		require(script.Stores.GetSideSheetConfigStore)(false).setIsMenuShownBesideSideSheet(p1)
	end,
	setWindowShownBesideSideSheet = function(p1)
		-- upvalues: Parent (copy)
		require(Parent.InExperienceSideSheetStore.windowShownBesideSideSheet).setWindowShownBesideSideSheet(p1)
	end,
	setupMenuBesideSideSheet = function(p1)
		require(script.Utils.setupMenuBesideSideSheet)(p1)
	end,
	setIsRespawnEnabled = require(script.Utils.setIsRespawnEnabled),
	logSidesheetClosed = function(p1)
		require(script.Analytics.SidesheetAnalytics).logSidesheetClosed(p1)
	end,
	shouldDismissPairedSideSheetAfterInvite = function(p1, p2, p3)
		return require(script.Utils.shouldDismissPairedSideSheetAfterInvite)(p1, p2, p3)
	end,
	["jest.config"] = script["jest.config"]
}