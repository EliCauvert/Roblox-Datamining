-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local DependenciesModule = require(FriendsLanding.dependencies)
local EnumScreensModule = require(FriendsLanding.EnumScreens)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Llama = DependenciesModule.llama
local Tutils = DependenciesModule.tutils
local ButtonClickEventsModule = require(script.Parent.ButtonClickEvents)
local ImpressionEventsModule = require(script.Parent.ImpressionEvents)
local NavigatedFromPagesEnumModule = require(script.Parent.NavigatedFromPagesEnum)
local ShowMoreSectionTypeEnumModule = require(FriendsLanding.Enums.ShowMoreSectionTypeEnum)
local LoggerModule = require(script.Parent.Logger)
local Module = {}
Module.__index = Module
Module.DiagCounters = {
	UserLoadedPage = game:DefineFastString("FriendsLandingUserLoadedPageCounter", "FriendsLandingUserLoadedPage"),
	ShowMoreButtonPressedFriends = game:DefineFastString("ShowMoreButtonPressedFriends", "ShowMoreButtonPressedFriends"),
	ShowMoreButtonPressedFriendRequests = game:DefineFastString("ShowMoreButtonPressedFriendRequests", "ShowMoreButtonPressedFriendRequests")
}
Module.Navigation = {
	[EnumScreensModule.AddFriends] = game:DefineFastString("FriendsLandingNavigationAddFriendsCounter", "FriendsLandingNavigationAddFriends"),
	[EnumScreensModule.ViewUserProfile] = game:DefineFastString("FriendsLandingNavigationViewUserProfileCounter", "FriendsLandingNavigationViewUserProfile"),
	[EnumScreensModule.GameDetailsPeekView] = game:DefineFastString("FriendsLandingNavigationGameDetailsPeekViewCounter", "FriendsLandingNavigationGameDetailsPeekView"),
	[EnumScreensModule.SearchFriends] = game:DefineFastString("FriendsLandingSearchFriendsCounter", "FriendsLandingSearchFriends")
}
Module.Navigation[AppPage.Home] = game:DefineFastString("AddFriendsHomeEntryCounter", "AddFriendsHomeEntry")
Module.Navigation.ViewUserProfileAddFriends = game:DefineFastString("FriendsLandingViewUserProfileAddFriendsCounter", "FriendsLandingViewUserProfileAddFriends")
Module.Navigation.ConnectWithFriends = game:DefineFastString("AddFriendsConnectWithFriendsCounter", "AddFriendsConnectWithFriends")
Module.DiagStats = {
	LoadingPageTime = game:DefineFastString("FriendsLandingLoadingPageTimeStats", "FriendsLandingLoadingPageTime"),
	MountingPageTime = game:DefineFastString("FriendsLandingMountingPageTimeStats", "FriendsLandingMountingPageTime")
}
Module.BASE_CONTEXT = "friendsLanding"

function Module.new(p1, LocalUserId, _getLoadingTimeInfo)
	-- upvalues: Module (copy)
	assert(LocalUserId, "FriendsLanding must be passed the ID of the local user")
	local Data = {
		_diagImpl = p1.Diag,
		_eventStreamImpl = p1.EventStream,
		localUserId = LocalUserId,
		_getLoadingTimeInfo = _getLoadingTimeInfo,
		_reportedPagePerformanceOnce = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:navigate(p1)
	-- upvalues: LoggerModule (copy), Module (copy)
	LoggerModule:info("navigate to {}", p1)
	local NavigationEntry = Module.Navigation[p1]
	
	if NavigationEntry then
		self._diagImpl:reportCounter(NavigationEntry, 1)
	else
		LoggerModule:error("Error from navigate: Invalid destination '{}'", p1)
	end
end

function Module:buttonClick(LoadMoreUsers, p1)
	-- upvalues: ButtonClickEventsModule (copy), LoggerModule (copy), Llama (copy), ShowMoreSectionTypeEnumModule (copy), Module (copy)
	assert(ButtonClickEventsModule.isEnumValue(LoadMoreUsers), "invalid button name used")
	LoggerModule:info("eventName: buttonClick btn: {}{}", LoadMoreUsers, self:_toStringAdditionalArgs(p1))
	local ContextOverride = if p1 and p1.contextOverride then p1.contextOverride else self.BASE_CONTEXT
	local JoinResult = Llama.Dictionary.join(p1 or {}, {
		btn = LoadMoreUsers:rawValue(),
		uid = self.localUserId,
		contextOverride = Llama.None
	})
	self._eventStreamImpl:setRBXEventStream(ContextOverride, "buttonClick", JoinResult)
	local ShowMoreButtonPressedFriendRequests = nil
	
	if LoadMoreUsers == ButtonClickEventsModule.LoadMoreUsers then
		if JoinResult.sectionType == ShowMoreSectionTypeEnumModule.FriendRequests then
			ShowMoreButtonPressedFriendRequests = Module.DiagCounters.ShowMoreButtonPressedFriendRequests
		elseif JoinResult.sectionType == ShowMoreSectionTypeEnumModule.Friends then
			ShowMoreButtonPressedFriendRequests = Module.DiagCounters.ShowMoreButtonPressedFriends
		end
	end
	if ShowMoreButtonPressedFriendRequests then
		self._diagImpl:reportCounter(ShowMoreButtonPressedFriendRequests, 1)
	end
end

function Module:_toStringAdditionalArgs(p1)
	-- upvalues: Tutils (copy)
	if p1 then
		local Replaced, _ = string.gsub(" args: " .. Tutils.toString(p1), "%s+", " ")
		
		return Replaced
	else
		return ""
	end
end

function Module:pageLoaded()
	-- upvalues: LoggerModule (copy), Module (copy)
	LoggerModule:info("pageLoaded")
	self._diagImpl:reportCounter(Module.DiagCounters.UserLoadedPage, 1)
end

function Module:pageLoadedWithArgs(p1, p2)
	self._eventStreamImpl:setRBXEventStream(p1 or self.BASE_CONTEXT, "luaPageLoad", p2)
end

function Module:_pagePerformanceReport(LoadingPageTime, p1, p2)
	-- upvalues: NavigatedFromPagesEnumModule (copy), LoggerModule (copy)
	local p3 = p2 or os.clock()
	local LoadingTimeInfo = self._getLoadingTimeInfo and self._getLoadingTimeInfo() or {}
	local StartPage = LoadingTimeInfo.startPage
	local StartTime = LoadingTimeInfo.startTime
	
	if NavigatedFromPagesEnumModule.fromRawValue(StartPage) and type(StartTime) == "number" then
		local ScaledP = (p3 - StartTime) * 1000
		local RawValueResult = NavigatedFromPagesEnumModule[StartPage].rawValue()
		local Text = LoadingPageTime .. "_" .. RawValueResult
		local Data = {
			startPage = RawValueResult,
			loadingTime = ScaledP,
			uid = self.localUserId
		}
		LoggerModule:info("pageLoaded in " .. ScaledP .. "ms")
		self._diagImpl:reportStats(Text, ScaledP)
		self._eventStreamImpl:setRBXEventStream(self.BASE_CONTEXT, p1, Data)
	else
		LoggerModule:warning("Cannot report loading time: incorrect startPage or startTime")
	end
end

function Module:_reportPagePerformanceOnceCheck(p1): boolean
	if self._reportedPagePerformanceOnce[p1] then
		return true
	else
		self._reportedPagePerformanceOnce[p1] = true
		
		return false
	end
end

function Module:pageMountingTimeReport(p1)
	-- upvalues: Module (copy)
	if not self:_reportPagePerformanceOnceCheck("pageMountingTime") then
		self:_pagePerformanceReport(Module.DiagStats.MountingPageTime, "pageMountingTime", p1)
	end
end

function Module:pageLoadingTimeReport(p1)
	-- upvalues: Module (copy)
	if not self:_reportPagePerformanceOnceCheck("pageLoadingTime") then
		self:_pagePerformanceReport(Module.DiagStats.LoadingPageTime, "pageLoadingTime", p1)
	end
end

function Module:reportAddFriendsEntrypoint(Home, p1)
	-- upvalues: Module (copy), AppPage (copy)
	assert(Module.Navigation[Home] ~= nil, "invalid screen")
	
	if Home == AppPage.Home then
		self._eventStreamImpl:setRBXEventStream("addUniversalFriends", "buttonClick", {
			btn = "LegacyAddFriendsButton",
			absolutePosition = 1,
			showContactImporterModal = if p1 then p1.showContactImporterModal else nil
		})
	end
	self._diagImpl:reportCounter(Module.Navigation[Home], 1)
end

function Module:impressionEvent(p1, p2)
	-- upvalues: ImpressionEventsModule (copy)
	assert(ImpressionEventsModule.isEnumValue(p1), "invalid impression name used")
	self._eventStreamImpl:setRBXEventStream("addUniversalFriends", p1:rawValue(), p2)
	self._diagImpl:reportCounter(p1:rawValue(), 1)
end

return Module