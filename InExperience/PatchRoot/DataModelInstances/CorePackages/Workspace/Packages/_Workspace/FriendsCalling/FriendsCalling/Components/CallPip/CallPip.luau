local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local _ = require(Parent.FloatingWindow)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagFriendsCallingBugBashReportModule = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReport)
local FFlagFriendsCallingBugBashReportInChatModule = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat)
local FriendsChatOverlayDisplayOrder = if FFlagFriendsCallingBugBashReportInChatModule then require(Parent.InExperienceSideSheetStore.Constants).FriendsChatOverlayDisplayOrder else nil
local FFlagFriendsCallingCallEndedSnackbarModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingCallPipExclusiveThemesModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallPipExclusiveThemes)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local FFlagFriendsCallingPipRequiresCallIdModule = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local BugBashReportContainerModule = if FFlagFriendsCallingBugBashReportModule then require(FriendsCalling.Components.BugBashReport.BugBashReportContainer) else nil
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local CallEndedSnackbarContainerModule = require(FriendsCalling.Components.CallEndedSnackbar.CallEndedSnackbarContainer)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local CallPipContainerModule = require(script.Parent.CallPipContainer)
local ColorMode = FoundationModule.Enums.ColorMode
local FoundationProvider = FoundationModule.FoundationProvider
local UseSelectedThemeFunction = RoactUtilsModule.Hooks.useSelectedTheme
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function _(p1)
	return if p1 == nil or p1.callId == "" then nil else p1
end

local function createThemeRoot(Elements, Light)
	-- upvalues: FFlagFriendsCallingCallPipExclusiveThemesModule (copy), ReactModule (copy), FoundationProvider (copy)
	return if FFlagFriendsCallingCallPipExclusiveThemesModule then ReactModule.createElement(ReactModule.Fragment, nil, Elements) else ReactModule.createElement(FoundationProvider, { colorMode = Light }, Elements)
end

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetFriendsCallingStoreModule (copy), FFlagFriendsCallingPipRequiresCallIdModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), ReactModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), FFlagFriendsCallingCallPipExclusiveThemesModule (copy), UseSelectedThemeFunction (copy), ColorMode (copy), FFlagFriendsCallingBugBashReportModule (copy), BugBashReportContainerModule (copy), FFlagFriendsCallingBugBashReportInChatModule (copy), FriendsChatOverlayDisplayOrder (copy), FFlagFriendsCallingCallEndedSnackbarModule (copy), createThemeRoot (copy), CallPipContainerModule (copy), CallEndedSnackbarContainerModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetFriendsCallingStoreModule(false).getCall)
	local UseSignalStateResult1 = if FFlagFriendsCallingPipRequiresCallIdModule and (UseSignalStateResult == nil or UseSignalStateResult.callId == "") then nil else UseSignalStateResult
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		local CallId = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.callId
		ReactModule.useEffect(function()
			-- upvalues: CallId (copy), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval)
			if CallId == nil then return end
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.PipMounted, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId)
			
			return function()
				-- upvalues: LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (upval)
				LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.PipUnmounted, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId)
			end
		end, { CallId })
	end
	local UseSelectedThemeResult = if FFlagFriendsCallingCallPipExclusiveThemesModule then nil else UseSelectedThemeFunction()
	local Light = if p1.host.followsAppColorMode and UseSelectedThemeResult == "light" then ColorMode.Light else ColorMode.Dark
	local Element = if FFlagFriendsCallingBugBashReportModule and BugBashReportContainerModule then ReactModule.createElement(BugBashReportContainerModule, {
		displayOrder = if FFlagFriendsCallingBugBashReportInChatModule and FriendsChatOverlayDisplayOrder and p1.host.isInExperience then FriendsChatOverlayDisplayOrder else p1.host.displayOrder + 1,
		isInExperience = p1.host.isInExperience
	}) else nil
	
	if not FFlagFriendsCallingCallEndedSnackbarModule then
		return createThemeRoot(if UseSignalStateResult1 == nil then if FFlagFriendsCallingBugBashReportModule and Element then { BugBashReport = Element } else nil else {
			[UseSignalStateResult1.callId] = ReactModule.createElement(CallPipContainerModule, { call = UseSignalStateResult1, host = p1.host }),
			BugBashReport = Element
		}, Light)
	end
	local Elements = {}
	
	if UseSignalStateResult1 ~= nil then
		Elements[UseSignalStateResult1.callId] = ReactModule.createElement(CallPipContainerModule, { call = UseSignalStateResult1, host = p1.host })
	end
	Elements.CallEndedSnackbar = ReactModule.createElement(CallEndedSnackbarContainerModule, { displayOrder = p1.host.displayOrder + 1 })
	
	if FFlagFriendsCallingBugBashReportModule then
		Elements.BugBashReport = Element
	end
	return createThemeRoot(Elements, Light)
end