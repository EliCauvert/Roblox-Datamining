-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local HttpService = game:GetService("HttpService")
local CorePackages = game:GetService("CorePackages")
local StatsService = game:GetService("Stats")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InGameMenu = RobloxGui.Modules.InGameMenu
local Default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local IsNewInGameMenuEnabledModule = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local SendAnalyticsModule = require(InGameMenu.Utility.SendAnalytics)
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local ConstantsModule = require(InGameMenu.Resources.Constants)
local v1 = require(script.Parent.Flags.GetFFlagEnableInGameMenuDurationLogger)()
local FrameRateManager = if StatsService then StatsService:FindFirstChild("FrameRateManager") else nil
local RenderAverage = if FrameRateManager then FrameRateManager:FindFirstChild("RenderAverage") else nil

local function getCurrentMenuVersion(): number --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: IsNewInGameMenuEnabledModule (copy)
	return if IsNewInGameMenuEnabledModule() then 2 else 1
end

local function getMenuAnimationTime(p1)
	-- upvalues: ConstantsModule (copy)
	return if p1 then ConstantsModule.ShieldOpenAnimationTweenTime else ConstantsModule.ShieldCloseAnimationTweenTime
end

local function getMonoTimeSec(): number
	return os.clock()
end

local Guid = HttpService:GenerateGUID()
local ClockTime = os.clock()
local ClockTime1 = os.clock()
local Guid1 = nil
local Menu_session = nil
local Flag = false
local Interrupted_opening = false
local Count = 0

local function sendEvent(AnalyticsGameMenuCloseStart: string, p1)
	-- upvalues: RenderAverage (copy), IsNewInGameMenuEnabledModule (copy), v1 (copy), Default (copy), SendAnalyticsModule (copy), Constants (copy), getCurrentMenuVersion (copy)
	p1.fps = if RenderAverage then 1000 / RenderAverage:GetValue() else nil
	p1.menu_version = getCurrentMenuVersion()
	
	if v1 then
		AnalyticsGameMenuCloseStart ..= "_v" .. p1.menu_version
	end
	if p1.menu_session then
		if v1 then
			Default:logEvent(AnalyticsGameMenuCloseStart, p1)
			
			return
		end
		SendAnalyticsModule(Constants.AnalyticsInGameMenuName, AnalyticsGameMenuCloseStart, p1)
	end
end

local function sendMenuOpening()
	-- upvalues: v1 (copy), Constants (copy), Guid1 (ref), Guid (copy), Count (ref), Flag (ref), sendEvent (copy)
	local AnalyticsGameMenuOpenStart = if v1 then Constants.AnalyticsGameMenuOpenStart else Constants.AnalyticsPerfMenuOpening
	local Data = {
		menu_session = Guid1,
		game_session = Guid,
		count = Count,
		interrupted_closing = Flag
	}
	
	if v1 then
		sendEvent(Constants.AnalyticsGameMenuFlowStart, Data)
	end
	sendEvent(AnalyticsGameMenuOpenStart, Data)
end

local function sendMenuStarted(Transition_time_total, Transition_time_normalized) --[[ Line: 105 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (copy), Constants (copy), sendEvent (copy), Guid1 (ref)
	sendEvent(if v1 then Constants.AnalyticsGameMenuOpenEnd else Constants.AnalyticsPerfMenuStarted, {
		menu_session = Guid1,
		transition_time_total = Transition_time_total,
		transition_time_normalized = Transition_time_normalized
	})
end

local function sendMenuClosed(Transition_time_total, Transition_time_normalized)
	-- upvalues: v1 (copy), Constants (copy), Menu_session (ref), sendEvent (copy)
	local Data = {
		menu_session = Menu_session,
		transition_time_total = Transition_time_total,
		transition_time_normalized = Transition_time_normalized
	}
	sendEvent(if v1 then Constants.AnalyticsGameMenuCloseEnd else Constants.AnalyticsPerfMenuClosed, Data)
	
	if v1 then
		sendEvent(Constants.AnalyticsGameMenuFlowEnd, Data)
	end
end

local function sendMenuEnding(Session_time, p1)
	-- upvalues: v1 (copy), Constants (copy), sendEvent (copy), Guid1 (ref), Interrupted_opening (ref)
	sendEvent(if v1 then Constants.AnalyticsGameMenuCloseStart else Constants.AnalyticsPerfMenuEnding, {
		menu_session = Guid1,
		session_time = Session_time,
		reason = if p1 then "leaving" else "resume",
		interrupted_opening = Interrupted_opening
	})
end

return {
	menuOpenBegin = function()
		-- upvalues: Guid1 (ref), Count (ref), ClockTime (ref), HttpService (copy), sendMenuOpening (copy), Interrupted_opening (ref), Flag (ref)
		if not Guid1 then
			Count += 1
			ClockTime = os.clock()
			Guid1 = HttpService:GenerateGUID()
			sendMenuOpening()
			Interrupted_opening = true
			Flag = false
		end
	end,
	menuOpenComplete = function()
		-- upvalues: ClockTime (ref), ConstantsModule (copy), v1 (copy), Constants (copy), sendEvent (copy), Guid1 (ref), Interrupted_opening (ref), sendMenuStarted (copy)
		local Elapsed = os.clock() - ClockTime
		sendMenuStarted(Elapsed, Elapsed - ConstantsModule.ShieldOpenAnimationTweenTime)
		Interrupted_opening = false
	end,
	menuClose = function()
		-- upvalues: ClockTime1 (ref), ClockTime (ref), v1 (copy), Constants (copy), sendEvent (copy), Guid1 (ref), Interrupted_opening (ref), Menu_session (ref), Flag (ref)
		ClockTime1 = os.clock()
		sendEvent(if v1 then Constants.AnalyticsGameMenuCloseStart else Constants.AnalyticsPerfMenuEnding, {
			reason = "resume",
			menu_session = Guid1,
			session_time = ClockTime1 - ClockTime,
			interrupted_opening = Interrupted_opening
		})
		Menu_session = Guid1
		Guid1 = nil
		Interrupted_opening = false
		Flag = true
	end,
	menuCloseComplete = function()
		-- upvalues: ClockTime1 (ref), ConstantsModule (copy), sendMenuClosed (copy), Menu_session (ref), Flag (ref)
		local Elapsed = os.clock() - ClockTime1
		sendMenuClosed(Elapsed, Elapsed - ConstantsModule.ShieldCloseAnimationTweenTime)
		Menu_session = nil
		Flag = false
	end,
	leavingGame = function()
		-- upvalues: ClockTime (ref), v1 (copy), Constants (copy), sendEvent (copy), Guid1 (ref), Interrupted_opening (ref)
		sendEvent(if v1 then Constants.AnalyticsGameMenuCloseStart else Constants.AnalyticsPerfMenuEnding, {
			reason = "leaving",
			menu_session = Guid1,
			session_time = os.clock() - ClockTime,
			interrupted_opening = Interrupted_opening
		})
		Guid1 = nil
	end,
	getFps = function()
		-- upvalues: RenderAverage (copy)
		return if RenderAverage then 1000 / RenderAverage:GetValue() else nil
	end
}