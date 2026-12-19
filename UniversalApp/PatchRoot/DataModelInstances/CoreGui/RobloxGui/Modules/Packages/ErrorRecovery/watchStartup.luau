local RuntimeHostModule = require(script:FindFirstAncestor("ErrorRecovery").Parent.Host.RuntimeHost)

local function _()
	return require(script.Parent.startupFatalError)
end

return function(Callback)
	-- upvalues: RuntimeHostModule (copy)
	local CurrentThread = coroutine.running()
	local v1 = nil
	local Flag = true
	local Flag1 = false
	local v2 = nil
	local Flag2 = false
	
	local function noop() end
	
	local Noop = noop
	local OnRuntimeHostChangedResult = noop
	
	local function stop()
		-- upvalues: Flag (ref), Noop (ref), noop (copy)
		Flag = false
		local Callback: () -> () = Noop
		Noop = noop
		Callback()
	end
	
	local function _(p1)
		-- upvalues: Flag (ref), Noop (ref), noop (copy), v1 (ref), v2 (ref)
		Flag = false
		local Callback: () -> () = Noop
		Noop = noop
		Callback()
		
		if v1 == nil then
			v2 = p1
			
			return
		else
			require(script.Parent.startupFatalError).save(v1, p1)
		end
	end
	
	local function checkStarter()
		-- upvalues: Flag (ref), Flag1 (ref), CurrentThread (copy), Noop (ref), noop (copy), v1 (ref), v2 (ref)
		if Flag and not Flag1 and coroutine.status(CurrentThread) == "dead" then
			Flag = false
			local Callback: () -> () = Noop
			Noop = noop
			Callback()
			
			if v1 ~= nil then
				require(script.Parent.startupFatalError).save(v1, "starter_death")
				
				return
			end
			v2 = "starter_death"
		end
	end
	
	local function attach()
		-- upvalues: RuntimeHostModule (upval), v1 (ref), OnRuntimeHostChangedResult (ref), noop (copy), v2 (ref), Flag2 (ref), Flag (ref), Flag1 (ref), CurrentThread (copy), Noop (ref)
		local Success, Result = pcall(RuntimeHostModule.getRuntimeHost)
		
		if v1 ~= nil or not Success then return end
		v1 = Result
		local Callback: () -> () = OnRuntimeHostChangedResult
		OnRuntimeHostChangedResult = noop
		Callback()
		require(script.Parent.startupFatalError).reportPending(Result)
		
		if v2 ~= nil then
			require(script.Parent.startupFatalError).save(Result, v2)
			v2 = nil
			
			return
		end
		if Flag2 then
			Flag2 = false
			
			if Flag and not Flag1 and coroutine.status(CurrentThread) == "dead" then
				Flag = false
				local Callback1: () -> () = Noop
				Noop = noop
				Callback1()
				
				if v1 ~= nil then
					require(script.Parent.startupFatalError).save(v1, "starter_death")
					
					return
				end
				v2 = "starter_death"
			end
		end
	end
	
	Noop = Callback(function(Text: string)
		-- upvalues: Flag (ref), Noop (ref), noop (copy), v1 (ref), v2 (ref), checkStarter (copy), Flag2 (ref)
		if not Flag then return end
		if string.find(Text, "[AppPageErrorBoundary]", 1, true) ~= nil then return end
		if string.find(Text, "------ Error caught by React ------", 1, true) ~= nil then
			Flag = false
			local Callback: () -> () = Noop
			Noop = noop
			Callback()
			
			if v1 == nil then
				v2 = "root_error"
				
				return
			else
				require(script.Parent.startupFatalError).save(v1, "root_error")
				
				return
			end
		elseif v1 == nil then
			Flag2 = true
			
			return
		else
			v1.clock.delay(0, checkStarter)
		end
	end)
	OnRuntimeHostChangedResult = RuntimeHostModule.onRuntimeHostChanged(attach)
	attach()
	
	return {
		markRootMounted = function()
			-- upvalues: Flag1 (ref)
			Flag1 = true
		end,
		rootCommitted = stop,
		isWatching = function()
			-- upvalues: Flag (ref)
			return Flag
		end,
		stop = stop
	}
end