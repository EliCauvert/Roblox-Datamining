-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AppLaunchTracker = script:FindFirstAncestor("AppLaunchTracker")
local RoduxPerfTrackerModule = require(AppLaunchTracker.RoduxPerfTracker)
local DiscoveryAppLaunchEventsModule = require(AppLaunchTracker.DiscoveryAppLaunchEvents)
local _ = require(AppLaunchTracker.AppLaunchTrackerTypes)
local FIntAppLaunchTrackerEnableHundredthsPercent = require(AppLaunchTracker.Flags).FIntAppLaunchTrackerEnableHundredthsPercent
local IsRandomValueBelow = math.random(10000) <= FIntAppLaunchTrackerEnableHundredthsPercent
local LuaAppShouldTrackTopThunks = game:DefineFastFlag("LuaAppShouldTrackTopThunks", false)
local LuaAppLaunchTrackerTimeoutSec = game:DefineFastInt("LuaAppLaunchTrackerTimeoutSec", 60)
local LuaAppLaunchTrackerMilestones = game:DefineFastString("LuaAppLaunchTrackerMilestones", "lua_app_starter_script_requires_begin,lua_app_starter_script_requires_end,startup_page_did_mount,fetch_homepage_data_begin,home_page_container_init,fetch_homepage_data_end,home_page_interactive_legacy,home_page_interactive")
local Module = {}
Module.__index = Module

function Module.isEnabled()
	-- upvalues: IsRandomValueBelow (ref)
	return IsRandomValueBelow
end

function Module.disable()
	-- upvalues: IsRandomValueBelow (ref)
	IsRandomValueBelow = false
end

function Module.new(LoggingProtocol)
	-- upvalues: LuaAppLaunchTrackerMilestones (copy), DiscoveryAppLaunchEventsModule (copy), RoduxPerfTrackerModule (copy), LuaAppShouldTrackTopThunks (copy), Module (copy), LuaAppLaunchTrackerTimeoutSec (copy), IsRandomValueBelow (ref)
	local Success, Result = pcall(function()
		-- upvalues: LuaAppLaunchTrackerMilestones (upval)
		local T = {}
		
		for i in LuaAppLaunchTrackerMilestones:gmatch("([A-Za-z0-9_]+)") do
			T[i] = true
		end
		return T
	end)
	
	if not Success then
		DiscoveryAppLaunchEventsModule.reportError(LoggingProtocol, "Failed to parse FStringLuaAppLaunchTrackerMilestones")
	end
	local Meta = setmetatable({
		numTileRenders = 0,
		numTilesInit = 0,
		numFeedRenders = 0,
		numFeedItems = 0,
		totalSduiDuration = 0,
		previousMilestone = "",
		previousMilestoneTime = 0,
		roduxTracker = RoduxPerfTrackerModule.new(true, LuaAppShouldTrackTopThunks, true),
		loggingProtocol = LoggingProtocol,
		supportedMilestones = if Success then Result else {}
	}, Module)
	
	if LuaAppLaunchTrackerTimeoutSec > 0 then
		task.delay(LuaAppLaunchTrackerTimeoutSec, function()
			-- upvalues: IsRandomValueBelow (upval), DiscoveryAppLaunchEventsModule (upval), LoggingProtocol (copy), Meta (copy), Module (upval)
			if IsRandomValueBelow then
				DiscoveryAppLaunchEventsModule.reportError(LoggingProtocol, `Timeout after previousMilestone: {Meta.previousMilestone}`)
				Meta.roduxTracker:stopTracking()
				Module.disable()
			end
		end)
	end
	return Meta
end

function Module:trackTileRender()
	self.numTileRenders += 1
end

function Module:trackTileInit()
	self.numTilesInit += 1
end

function Module:trackFeedRender()
	self.numFeedRenders += 1
end

function Module:trackNumFeedItems(NumFeedItems)
	self.numFeedItems = NumFeedItems
end

function Module:trackSduiDuration(p1)
	self.totalSduiDuration += p1
end

function Module:onMilestoneChanged(PreviousMilestone)
	-- upvalues: IsRandomValueBelow (ref), DiscoveryAppLaunchEventsModule (copy)
	if not IsRandomValueBelow then return end
	if not self.supportedMilestones[PreviousMilestone] then return end
	local ClockTime = os.clock()
	
	if self.previousMilestoneTime > 0 then
		DiscoveryAppLaunchEventsModule.reportStatsforMilestone(self.loggingProtocol, PreviousMilestone, self.previousMilestone, (ClockTime - self.previousMilestoneTime) * 1000, self.roduxTracker:getStats(), self.numTilesInit, self.numTileRenders, self.numFeedItems, self.numFeedRenders, self.totalSduiDuration)
	end
	self.roduxTracker:clear()
	self.numFeedRenders = 0
	self.numTilesInit = 0
	self.numTileRenders = 0
	self.totalSduiDuration = 0
	self.previousMilestone = PreviousMilestone
	self.previousMilestoneTime = ClockTime
end

function Module:stopTracking()
	-- upvalues: Module (copy)
	self.roduxTracker:stopTracking()
	Module.disable()
end

function Module.createDefault(...)
	-- upvalues: Module (copy)
	Module.default = Module.new(...)
end

return Module