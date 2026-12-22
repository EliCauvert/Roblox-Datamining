local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local ErrorRecoveryErrorsModule = require(script.Parent.Generated.ErrorRecoveryErrors)
local ErrorRecovery = require(Parent.Host.createLogger)("ErrorRecovery")

local function _(p1, p2, p3)
	return require(script.Parent.claimAutoRestart)(p1, p2, p3)
end

local function formatCaughtError(p1, p2, p3)
	return require(script.Parent.formatCaughtError)(p1, p2, p3)
end

local _ = function()
	return require(script.Parent.ErrorRecoveryAnalytics)
end

local _ = function()
	return require(script.Parent.startupFatalError)
end

return function(p1)
	-- upvalues: HostFlagsModule (copy), ErrorRecovery (copy), ErrorRecoveryErrorsModule (copy), formatCaughtError (copy)
	local v1 = nil
	
	local function _()
		-- upvalues: v1 (ref), p1 (copy)
		if v1 == nil then
			v1 = require(script.Parent.RootUnmountQuitTracker)(p1)
		end
		return v1
	end
	
	local DelayResult = nil
	local Flag = false
	local StartupWatch = nil
	local Count = 0
	
	local function scheduleRestart()
		-- upvalues: DelayResult (ref), HostFlagsModule (upval), p1 (copy)
		if DelayResult ~= nil then
			return "claimed"
		end
		local HostFlagsModuleResult = HostFlagsModule()
		local v2 = require(script.Parent.claimAutoRestart)(p1, p1.clock.wallTimeMillis() // 1000, HostFlagsModuleResult.FIntLuaAppRootErrorBoundaryAutoRestartCooldownSeconds)
		
		if v2 == "claimed" then
			DelayResult = p1.clock.delay(HostFlagsModuleResult.FIntLuaAppRootErrorBoundaryAutoRestartSeconds, function()
				-- upvalues: DelayResult (upval), p1 (upval)
				DelayResult = nil
				p1.lifecycle.restartApp()
			end)
		end
		return v2
	end
	
	local function recordUnmount(p2)
		-- upvalues: v1 (ref), p1 (copy), ErrorRecovery (upval), ErrorRecoveryErrorsModule (upval)
		local Success, Result = pcall(function()
			-- upvalues: v1 (upval), p1 (upval), p2 (copy)
			if v1 == nil then
				v1 = require(script.Parent.RootUnmountQuitTracker)(p1)
			end
			v1.recordUnmount(p2)
		end)
		
		if not Success then
			ErrorRecovery.warning(`recordUnmount: {tostring(Result)}`)
			ErrorRecoveryErrorsModule.report("quitTracker", tostring(Result), { source = "ErrorRecovery.recordUnmount" })
		end
	end
	
	local function reportPrevious()
		-- upvalues: Flag (ref), v1 (ref), p1 (copy), ErrorRecovery (upval), ErrorRecoveryErrorsModule (upval)
		if Flag then return end
		Flag = true
		local Success, Result = pcall(function()
			-- upvalues: v1 (upval), p1 (upval)
			if v1 == nil then
				v1 = require(script.Parent.RootUnmountQuitTracker)(p1)
			end
			v1.reportPreviousUnmount()
		end)
		
		if not Success then
			ErrorRecovery.warning(`reportPreviousUnmount: {tostring(Result)}`)
			ErrorRecoveryErrorsModule.report("quitTracker", tostring(Result), { source = "ErrorRecovery.reportPreviousUnmount" })
		end
	end
	
	return {
		rootCaught = function(p2, p3)
			-- upvalues: Count (ref), StartupWatch (ref), p1 (copy), scheduleRestart (copy), ErrorRecoveryErrorsModule (upval), formatCaughtError (upval), recordUnmount (copy)
			Count += 1
			
			if StartupWatch ~= nil and StartupWatch.isWatching() then
				require(script.Parent.startupFatalError).save(p1, "root_error")
				StartupWatch.stop()
			end
			local ScheduleRestartResult = scheduleRestart()
			require(script.Parent.ErrorRecoveryAnalytics).sendLuaAppRootErrorBoundaryCaught({ restart = ScheduleRestartResult })
			ErrorRecoveryErrorsModule.report("rootBoundary", formatCaughtError("LuaAppRootErrorBoundary", p2, p3))
			recordUnmount({ trigger = "boundary", restart = ScheduleRestartResult })
		end,
		startupCaught = function(p2)
			-- upvalues: ErrorRecovery (upval), ErrorRecoveryErrorsModule (upval), p1 (copy), scheduleRestart (copy)
			local LuaAppStartup = require(script.Parent.formatCaughtError)("LuaAppStartup", p2, nil)
			ErrorRecovery.error(`the app build threw: {LuaAppStartup}`)
			ErrorRecoveryErrorsModule.report("startup", LuaAppStartup)
			require(script.Parent.startupFatalError).save(p1, "root_error")
			scheduleRestart()
		end,
		pageCaught = function(Route, p2, p3)
			-- upvalues: ErrorRecoveryErrorsModule (upval)
			require(script.Parent.ErrorRecoveryAnalytics).sendLuaAppErrorRecovery_PageBoundaryCaught({ route = Route })
			ErrorRecoveryErrorsModule.report("pageBoundary", require(script.Parent.formatCaughtError)("AppPageErrorBoundary", p2, p3), { route = Route })
		end,
		setStartupWatch = function(Value)
			-- upvalues: StartupWatch (ref)
			StartupWatch = Value
		end,
		rootMounted = function()
			-- upvalues: reportPrevious (copy), Count (ref), p1 (copy), StartupWatch (ref)
			reportPrevious()
			local Count1 = Count
			p1.clock.delay(0, function()
				-- upvalues: StartupWatch (upval), Count (upval), Count1 (copy)
				if StartupWatch ~= nil and Count == Count1 then
					StartupWatch.rootCommitted()
				end
			end)
		end,
		rootUnmounted = function()
			-- upvalues: DelayResult (ref), recordUnmount (copy)
			if DelayResult ~= nil then
				DelayResult()
				DelayResult = nil
			end
			recordUnmount({ trigger = "root_unmount" })
		end,
		dispose = function()
			-- upvalues: DelayResult (ref), v1 (ref)
			if DelayResult ~= nil then
				DelayResult()
				DelayResult = nil
			end
			if v1 ~= nil then
				v1.stop()
			end
		end
	}
end