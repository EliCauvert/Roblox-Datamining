-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local SignalsModule = require(Parent.Signals)
local GetSduiApiStoreFunction = require(Parent.SduiSharedUtilities).getSduiApiStore
local HomeConstantsModule = require(Home.HomeConstants)
local RefreshHomePageModule = require(Home.refreshHomePage)
local FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule = require(Home.Flags.FFlagLuaAppSduiHomeAutoRefreshFailureBackoff)
local SduiHomePageAutoRefreshIntervalSeconds = game:DefineFastInt("SduiHomePageAutoRefreshIntervalSeconds", 10800)

local function defaultSchedule(p1, p2)
	local Enabled = true
	local DeferredThread = task.defer(function()
		-- upvalues: p1 (copy), Enabled (ref), p2 (copy)
		local Largest: number = p1
		while Largest > 0 and Enabled do
			Largest -= task.wait((math.min(Largest, 300)))
		end
		if Enabled then
			Enabled = false
			p2()
		end
	end)
	
	return function()
		-- upvalues: Enabled (ref), DeferredThread (copy)
		if Enabled then
			Enabled = false
			task.cancel(DeferredThread)
		end
	end
end

return function()
	-- upvalues: FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule (copy), RefreshHomePageModule (copy), HomeConstantsModule (copy), SduiHomePageAutoRefreshIntervalSeconds (copy), SignalsModule (copy), GetSduiApiStoreFunction (copy)
	local Callback: (() -> ())? = nil
	local Effect: (() -> ())? = nil
	local ClockTime = nil
	
	local function clearTimer() --[[ Line: 46 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Callback (ref)
		if Callback then
			Callback()
			Callback = nil
		end
	end
	
	local function stop() --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Effect (ref), Callback (ref), clearTimer (copy)
		if Effect then
			Effect()
			Effect = nil
		end
		clearTimer()
	end
	
	local function scheduleRefresh(SduiHomePageAutoRefreshIntervalSeconds1)
		-- upvalues: Callback (ref), FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule (upval), ClockTime (ref), RefreshHomePageModule (upval), HomeConstantsModule (upval), SduiHomePageAutoRefreshIntervalSeconds (upval), scheduleRefresh (copy)
		local function v16()
			-- upvalues: Callback (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule (upval), ClockTime (upval), RefreshHomePageModule (upval), HomeConstantsModule (upval), SduiHomePageAutoRefreshIntervalSeconds (upval), scheduleRefresh (upval)
			Callback = nil
			
			if FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule then
				ClockTime = os.clock()
			end
			local Promise = RefreshHomePageModule(HomeConstantsModule.RequestIntent.AutoRefresh, nil, false)
			
			if Promise then
				Promise:catch(function(Err)
					-- upvalues: SduiHomePageAutoRefreshIntervalSeconds (upval), scheduleRefresh (upval)
					warn("We failed to auto-refresh SDUI Home!", Err)
					
					if SduiHomePageAutoRefreshIntervalSeconds > 0 then
						scheduleRefresh(SduiHomePageAutoRefreshIntervalSeconds)
					end
				end)
			end
		end
		
		local Enabled = true
		local DeferredThread = task.defer(function()
			-- upvalues: SduiHomePageAutoRefreshIntervalSeconds1 (copy), Enabled (ref), v16 (copy)
			local Largest: number = SduiHomePageAutoRefreshIntervalSeconds1
			while Largest > 0 and Enabled do
				Largest -= task.wait((math.min(Largest, 300)))
			end
			if Enabled then
				Enabled = false
				v16()
			end
		end)
		
		Callback = function()
			-- upvalues: Enabled (ref), DeferredThread (copy)
			if Enabled then
				Enabled = false
				task.cancel(DeferredThread)
			end
		end
	end
	
	return {
		start = function()
			-- upvalues: Effect (ref), Callback (ref), SignalsModule (upval), GetSduiApiStoreFunction (upval), HomeConstantsModule (upval), SduiHomePageAutoRefreshIntervalSeconds (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule (upval), ClockTime (ref), RefreshHomePageModule (upval), scheduleRefresh (copy), stop (copy), clearTimer (copy)
			stop()
			Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: GetSduiApiStoreFunction (upval), HomeConstantsModule (upval), Callback (upval), SduiHomePageAutoRefreshIntervalSeconds (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule (upval), ClockTime (upval), RefreshHomePageModule (upval), scheduleRefresh (upval), clearTimer (upval)
				local DataUpdatedTimestamp = GetSduiApiStoreFunction().getDataUpdatedTimestamp(HomeConstantsModule.ConfigKey, p3)
				clearTimer()
				if DataUpdatedTimestamp and SduiHomePageAutoRefreshIntervalSeconds > 0 then
					local Largest: number = DataUpdatedTimestamp
					
					if FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule and ClockTime then
						Largest = math.max(Largest, ClockTime)
					end
					local Largest1 = math.max(0, Largest + SduiHomePageAutoRefreshIntervalSeconds - os.clock())
					
					local function v23()
						-- upvalues: Callback (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule (upval), ClockTime (upval), RefreshHomePageModule (upval), HomeConstantsModule (upval), SduiHomePageAutoRefreshIntervalSeconds (upval), scheduleRefresh (upval)
						Callback = nil
						
						if FFlagLuaAppSduiHomeAutoRefreshFailureBackoffModule then
							ClockTime = os.clock()
						end
						local Promise = RefreshHomePageModule(HomeConstantsModule.RequestIntent.AutoRefresh, nil, false)
						
						if Promise then
							Promise:catch(function(Err)
								-- upvalues: SduiHomePageAutoRefreshIntervalSeconds (upval), scheduleRefresh (upval)
								warn("We failed to auto-refresh SDUI Home!", Err)
								
								if SduiHomePageAutoRefreshIntervalSeconds > 0 then
									scheduleRefresh(SduiHomePageAutoRefreshIntervalSeconds)
								end
							end)
						end
					end
					
					local Enabled = true
					local DeferredThread = task.defer(function()
						-- upvalues: Largest1 (copy), Enabled (ref), v23 (copy)
						local Largest: number = Largest1
						while Largest > 0 and Enabled do
							Largest -= task.wait((math.min(Largest, 300)))
						end
						if Enabled then
							Enabled = false
							v23()
						end
					end)
					
					Callback = function()
						-- upvalues: Enabled (ref), DeferredThread (copy)
						if Enabled then
							Enabled = false
							task.cancel(DeferredThread)
						end
					end
				end
			end)
			
			return stop
		end
	}
end