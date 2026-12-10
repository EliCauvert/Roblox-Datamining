local Parent = script:FindFirstAncestor("BugReporting").Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ScreenshotManager = require(Parent.TnSScreenshot).ScreenshotManager
local AppCommonLibModule = require(Parent.AppCommonLib)
local ReportDeviceLogsFunction = require(Parent.LogReporting).reportDeviceLogs
local MutedErrorFunction = require(Parent.Loggers).mutedError
local BugReporterInExpBackdropModule = require(script.Parent.BugReporterInExpBackdrop)
local BugReporterModalContainerModule = require(script.Parent.BugReporterModalContainer)
local BugReporterCounterName = require(script.Parent.BugReporterTypes).BugReporterCounterName
local PostBugReportApiModule = require(script.Parent.api.postBugReportApi)
local SharedConstantsModule = require(script.Parent.SharedConstants)
local FFlagBugReporterInExpShowBeforeScreenshotModule = require(script.Parent.Flags.FFlagBugReporterInExpShowBeforeScreenshot)
local DependenciesModule = require(script.Parent.dependencies)
local BugReportOmitDeviceLogUserId = game:DefineFastFlag("BugReportOmitDeviceLogUserId", false)
local GuiService = DependenciesModule.guiService
local RunService = DependenciesModule.runService
local UserInputService = DependenciesModule.userInputService

local function _(p1, UserId)
	local Success, Result = pcall(function()
		-- upvalues: UserId (copy), p1 (copy)
		return if UserId then p1:IsVoiceEnabledForUserIdAsync(UserId) else false
	end)
	
	return Success and Result
end

local _ = function(p1, UserId, p2, p3)
	-- upvalues: BugReportOmitDeviceLogUserId (copy), ReportDeviceLogsFunction (copy), MutedErrorFunction (copy)
	local Success, Result = pcall(function()
		-- upvalues: BugReportOmitDeviceLogUserId (upval), ReportDeviceLogsFunction (upval), p1 (copy), UserId (copy), p2 (copy), p3 (copy)
		return (if BugReportOmitDeviceLogUserId then ReportDeviceLogsFunction(p1, UserId, p2, p3, { omitUserId = true }) else ReportDeviceLogsFunction(p1, UserId, p2, p3)).url
	end)
	
	if not Success then
		MutedErrorFunction(`Failed to report device logs: {Result}`)
	end
	return Success and Result or ""
end

return function(p1)
	-- upvalues: ReactModule (copy), DependenciesModule (copy), AppCommonLibModule (copy), BugReporterCounterName (copy), ScreenshotManager (copy), SharedConstantsModule (copy), FFlagBugReporterInExpShowBeforeScreenshotModule (copy), RunService (copy), BugReportOmitDeviceLogUserId (copy), ReportDeviceLogsFunction (copy), MutedErrorFunction (copy), PostBugReportApiModule (copy), DashModule (copy), BugReporterInExpBackdropModule (copy), BugReporterModalContainerModule (copy), GuiService (copy), UserInputService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local OnCloseFunction = p1.onClose
	ReactModule.useEffect(function()
		-- upvalues: DependenciesModule (upval), AppCommonLibModule (upval), BugReporterCounterName (upval), ScreenshotManager (upval), UseStateResult2 (copy), SharedConstantsModule (upval), OnCloseFunction (copy), FFlagBugReporterInExpShowBeforeScreenshotModule (upval), RunService (upval)
		local ReportMenu = DependenciesModule.makeLogger(DependenciesModule.loggingProtocol, "reportMenu")
		local NewResult = AppCommonLibModule.Signal.new()
		local Flag = true
		ReportMenu.reportCounter(BugReporterCounterName.ReportInitiated)
		local TakeScreenshotWithResult = ScreenshotManager:TakeScreenshotWithCallback(function(ScreenshotRemoteId)
			-- upvalues: ReportMenu (copy), BugReporterCounterName (upval), NewResult (copy)
			ReportMenu.reportCounter(BugReporterCounterName.ScreenshotUploaded, { screenshotRemoteId = ScreenshotRemoteId })
			NewResult:fire(ScreenshotRemoteId)
		end, function(ScreenshotLocalId)
			-- upvalues: ReportMenu (copy), BugReporterCounterName (upval), Flag (ref), UseStateResult2 (upval), NewResult (copy)
			ReportMenu.reportCounter(BugReporterCounterName.ScreenshotCaptured, { screenshotLocalId = ScreenshotLocalId })
			
			if Flag then
				UseStateResult2({
					logger = ReportMenu,
					screenshotLocalId = ScreenshotLocalId,
					onScreenshotUploaded = NewResult
				})
			end
		end, SharedConstantsModule.SCREENSHOT_BUCKET)
		
		if not TakeScreenshotWithResult then
			OnCloseFunction()
		end
		local Connection = nil
		
		if FFlagBugReporterInExpShowBeforeScreenshotModule and TakeScreenshotWithResult then
			local Count = 2
			Connection = RunService.Heartbeat:Connect(function()
				-- upvalues: Count (ref), Connection (ref), Flag (ref), UseStateResult2 (upval), ReportMenu (copy), NewResult (copy)
				Count -= 1
				
				if Count > 0 then return end
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				if Flag then
					UseStateResult2(function(p2)
						-- upvalues: ReportMenu (upval), NewResult (upval)
						return p2 or {
							screenshotLocalId = "",
							logger = ReportMenu,
							onScreenshotUploaded = NewResult
						}
					end)
				end
			end)
		end
		return function()
			-- upvalues: Flag (ref), Connection (ref)
			Flag = false
			
			if Connection then
				Connection:Disconnect()
			end
		end
	end, {})
	local OnReportCompleteFunction = p1.onReportComplete
	local UseResult = ReactModule.useCallback(function(p2, p3)
		-- upvalues: DependenciesModule (upval), BugReportOmitDeviceLogUserId (upval), ReportDeviceLogsFunction (upval), MutedErrorFunction (upval), BugReporterCounterName (upval), PostBugReportApiModule (upval), DashModule (upval), OnReportCompleteFunction (copy)
		local LocalPlayer = DependenciesModule.localPlayer
		local UserId = LocalPlayer and LocalPlayer.UserId or 0
		local DisplayName = LocalPlayer and LocalPlayer.DisplayName or ""
		local LogReporterService = DependenciesModule.logReporterService
		local PlaceId = DependenciesModule.getPlaceId()
		local VoiceChatService = DependenciesModule.voiceChatService
		local Success, Result = pcall(function()
			-- upvalues: UserId (copy), VoiceChatService (copy)
			return if UserId then VoiceChatService:IsVoiceEnabledForUserIdAsync(UserId) else false
		end)
		local Result1 = Success and Result
		local Success1, Result2 = pcall(function()
			-- upvalues: BugReportOmitDeviceLogUserId (upval), ReportDeviceLogsFunction (upval), LogReporterService (copy), UserId (copy), PlaceId (copy), Result1 (copy)
			return (if BugReportOmitDeviceLogUserId then ReportDeviceLogsFunction(LogReporterService, UserId, PlaceId, Result1, { omitUserId = true }) else ReportDeviceLogsFunction(LogReporterService, UserId, PlaceId, Result1)).url
		end)
		
		if not Success1 then
			MutedErrorFunction(`Failed to report device logs: {Result2}`)
		end
		local Result2_1 = Success1 and Result2 or ""
		p2.reportCounter(BugReporterCounterName.ReportSubmitted)
		p2.reportMilestone(BugReporterCounterName.ReportSubmitted, { screen = p3.additionalInfo.screen })
		PostBugReportApiModule(DependenciesModule.networking, DashModule.join(p3, {
			userId = UserId,
			userDisplayName = DisplayName,
			logUrl = Result2_1
		})):andThen(function(Result)
			-- upvalues: p2 (copy), BugReporterCounterName (upval), OnReportCompleteFunction (upval)
			p2.reportCounter(BugReporterCounterName.ReportSucceeded)
			p2.reportMilestone(BugReporterCounterName.ReportSucceeded, { issueId = Result.issue.id })
			OnReportCompleteFunction(true)
		end):catch(function(Err)
			-- upvalues: p2 (copy), p3 (copy), OnReportCompleteFunction (upval)
			p2.reportError(Err.type, {
				screen = p3.additionalInfo.screen,
				message = Err.message
			})
			OnReportCompleteFunction(false)
		end)
	end, { OnReportCompleteFunction })
	
	return if UseStateResult == nil then nil else ReactModule.createElement(BugReporterInExpBackdropModule, nil, {
		Modal = ReactModule.createElement(BugReporterModalContainerModule, {
			screen = "InExperienceReportMenu",
			guiService = GuiService,
			runService = RunService,
			userInputService = UserInputService,
			systemInfoProtocol = DependenciesModule.systemInfoProtocol,
			screenshotLocalId = UseStateResult.screenshotLocalId,
			onScreenshotUploaded = UseStateResult.onScreenshotUploaded,
			onSubmitBugReport = UseResult,
			logger = UseStateResult.logger,
			onDismiss = OnCloseFunction
		})
	})
end