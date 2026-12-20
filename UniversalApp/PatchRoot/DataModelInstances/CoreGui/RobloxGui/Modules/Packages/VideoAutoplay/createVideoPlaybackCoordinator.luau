local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local VideoFramerateThrottleModule = require(script.Parent.videoFramerateThrottle)
local HttpService = game:GetService("HttpService")

return function()
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), VideoFramerateThrottleModule (copy), HttpService (copy)
	local Clock = GetRuntimeHostFunction().clock
	local Signal, Signal2 = SignalsModule.createSignal({ playingVideoKey = nil, endReason = nil })
	local Config = nil
	local DelayResults = {}
	local Callback = nil
	
	local function start(Key, ItemIndex, Analytics)
		-- upvalues: VideoFramerateThrottleModule (upval), Config (ref), HttpService (upval), Clock (copy), Signal2 (copy)
		VideoFramerateThrottleModule.onPlaybackStarted(Config ~= nil)
		local Guid = HttpService:GenerateGUID(false)
		Config = {
			key = Key,
			sessionId = Guid,
			startedAt = Clock.now(),
			itemIndex = ItemIndex,
			analytics = Analytics
		}
		
		if Analytics then
			Analytics.reportVideoPlay(ItemIndex, Guid)
		end
		Signal2({ endReason = nil, playingVideoKey = Key })
	end
	
	local function endCurrent(EndReason, ItemIndex, p1, Analytics)
		-- upvalues: Config (ref), VideoFramerateThrottleModule (upval), Clock (copy), Signal2 (copy)
		local Config1 = Config
		
		if Config1 == nil then return end
		Config = nil
		VideoFramerateThrottleModule.onPlaybackEnded()
		
		if Analytics then
			local NowResult = Clock.now()
			Analytics.reportVideoEnd(ItemIndex, EndReason, Config1.sessionId, if Config1.startedAt <= NowResult then NowResult - Config1.startedAt else -1, p1)
		end
		Signal2({ playingVideoKey = nil, endReason = EndReason })
	end
	
	local function _()
		-- upvalues: DelayResults (ref)
		local DelayResults1 = DelayResults
		DelayResults = {}
		
		for _, value in DelayResults1 do
			value()
		end
	end
	
	local v1 = nil
	v1 = {
		state = Signal,
		requestPlayback = function(_, Key, p1, p2, ItemIndex, Analytics)
			-- upvalues: Config (ref), DelayResults (ref), Clock (copy), start (copy)
			local Config1 = Config
			
			if Config1 and Config1.key == Key or DelayResults[Key] ~= nil then return end
			if p1 then
				DelayResults[Key] = Clock.delay(p2, function()
					-- upvalues: DelayResults (upval), Key (copy), start (upval), ItemIndex (copy), Analytics (copy)
					DelayResults[Key] = nil
					start(Key, ItemIndex, Analytics)
				end)
				
				return
			else
				start(Key, ItemIndex, Analytics)
			end
		end,
		forcePlayback = function(_, Key, EndReason, ItemIndex, Analytics)
			-- upvalues: Config (ref), endCurrent (copy), DelayResults (ref), v1 (ref)
			local Config1 = Config
			
			if Config1 and Config1.key == Key then return end
			endCurrent(EndReason, ItemIndex, nil, if Config1 then Config1.analytics else nil)
			local DelayResult: () -> () = DelayResults[Key]
			
			if DelayResult then
				DelayResults[Key] = nil
				DelayResult()
			end
			v1:requestPlayback(Key, false, 0, ItemIndex, Analytics)
		end,
		cancelPlayback = function(_, Key, EndReason, p1, p2)
			-- upvalues: Config (ref), DelayResults (ref), endCurrent (copy), VideoFramerateThrottleModule (upval)
			local Config1 = Config
			local DelayResult: () -> () = DelayResults[Key]
			
			if Config1 and Config1.key == Key then
				endCurrent(EndReason, p1, nil, p2)
				VideoFramerateThrottleModule.restoreIfIdle()
				
				return
			end
			if DelayResult then
				DelayResults[Key] = nil
				DelayResult()
			end
		end,
		reset = function(_, EndReason, p1)
			-- upvalues: Config (ref), endCurrent (copy), DelayResults (ref), VideoFramerateThrottleModule (upval), Callback (ref)
			local Config1 = Config
			
			if Config1 then
				endCurrent(EndReason, Config1.itemIndex, p1, Config1.analytics)
			end
			local DelayResults1 = DelayResults
			DelayResults = {}
			
			for _, value in DelayResults1 do
				value()
			end
			VideoFramerateThrottleModule.restoreIfIdle()
			
			if Callback then
				Callback(EndReason, p1)
			end
		end,
		currentPlaybackSessionId = function(_)
			-- upvalues: Config (ref)
			return if Config then Config.sessionId else nil
		end,
		cancelPendingDwells = function(_)
			-- upvalues: DelayResults (ref)
			local DelayResults1 = DelayResults
			DelayResults = {}
			
			for _, value in DelayResults1 do
				value()
			end
		end,
		setResetHook = function(_, Value)
			-- upvalues: Callback (ref)
			Callback = Value
		end
	}
	
	return v1
end