local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local _ = require(Parent.FloatingWindow)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagFriendsCallingBugBashReportModule = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReport)
local FFlagFriendsCallingCallEndedSnackbarModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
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

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetFriendsCallingStoreModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), ReactModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), UseSelectedThemeFunction (copy), ColorMode (copy), FFlagFriendsCallingBugBashReportModule (copy), BugBashReportContainerModule (copy), FFlagFriendsCallingCallEndedSnackbarModule (copy), FoundationProvider (copy), CallPipContainerModule (copy), CallEndedSnackbarContainerModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetFriendsCallingStoreModule(false).getCall)
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		local CallId = if UseSignalStateResult == nil then nil else UseSignalStateResult.callId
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
	local UseSelectedThemeResult = UseSelectedThemeFunction()
	local Light = if p1.host.followsAppColorMode and UseSelectedThemeResult == "light" then ColorMode.Light else ColorMode.Dark
	local Element = if FFlagFriendsCallingBugBashReportModule and BugBashReportContainerModule then ReactModule.createElement(BugBashReportContainerModule, {
		displayOrder = p1.host.displayOrder + 1,
		isInExperience = p1.host.isInExperience
	}) else nil
	
	if not FFlagFriendsCallingCallEndedSnackbarModule then
		return ReactModule.createElement(FoundationProvider, { colorMode = Light }, if UseSignalStateResult == nil then if FFlagFriendsCallingBugBashReportModule and Element then { BugBashReport = Element } else nil else {
			[UseSignalStateResult.callId] = ReactModule.createElement(CallPipContainerModule, { call = UseSignalStateResult, host = p1.host }),
			BugBashReport = Element
		})
	end
	local Elements = {}
	
	if UseSignalStateResult ~= nil then
		Elements[UseSignalStateResult.callId] = ReactModule.createElement(CallPipContainerModule, { call = UseSignalStateResult, host = p1.host })
	end
	Elements.CallEndedSnackbar = ReactModule.createElement(CallEndedSnackbarContainerModule, { displayOrder = p1.host.displayOrder + 1 })
	
	if FFlagFriendsCallingBugBashReportModule then
		Elements.BugBashReport = Element
	end
	return ReactModule.createElement(FoundationProvider, { colorMode = Light }, Elements)
end