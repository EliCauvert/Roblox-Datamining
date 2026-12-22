local Parent = script:FindFirstAncestor("AppLifecycle").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local GetAppActiveModule = require(script.Parent.getAppActive)

local function _(p1, p2)
	p2.startedAt = p1.host.clock.now()
	p2.cancelTimer = p1.host.clock.delay(p2.remaining, function()
		-- upvalues: p2 (copy), p1 (copy)
		p2.cancelTimer = nil
		p1.pending[p2] = nil
		p2.callback()
	end)
end

local _ = function(p1, p2)
	local CancelTimerFunction: () -> () = p2.cancelTimer
	
	if CancelTimerFunction then
		p2.cancelTimer = nil
		CancelTimerFunction()
		p2.remaining = math.max(0, p2.remaining - (p1.host.clock.now() - p2.startedAt))
	end
end

local AppLifecycleTimerWatcher = HostScopedModule("AppLifecycle.timerWatcher", function(Host)
	-- upvalues: GetAppActiveModule (copy), SignalsModule (copy)
	local AppActiveModule = GetAppActiveModule()
	local v1 = nil
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: AppActiveModule (copy), v1 (ref)
		local AppActiveModuleResult = AppActiveModule(p1)
		
		if v1 == nil or AppActiveModuleResult == v1.isActive then return end
		v1.isActive = AppActiveModuleResult
		
		for i in v1.pending do
			if AppActiveModuleResult then
				local v2 = v1
				i.startedAt = v2.host.clock.now()
				i.cancelTimer = v2.host.clock.delay(i.remaining, function()
					-- upvalues: i (copy), v2 (copy)
					i.cancelTimer = nil
					v2.pending[i] = nil
					i.callback()
				end)
			else
				local v3 = v1
				local CancelTimerFunction: () -> () = i.cancelTimer
				
				if CancelTimerFunction then
					i.cancelTimer = nil
					CancelTimerFunction()
					i.remaining = math.max(0, i.remaining - (v3.host.clock.now() - i.startedAt))
				end
			end
		end
	end)
	v1 = {
		host = Host,
		pending = {},
		isActive = AppActiveModule(false),
		dispose = function()
			-- upvalues: Effect (copy), v1 (ref)
			Effect()
			
			for i in v1.pending do
				local v4 = v1
				local CancelTimerFunction: () -> () = i.cancelTimer
				
				if CancelTimerFunction then
					i.cancelTimer = nil
					CancelTimerFunction()
					i.remaining = math.max(0, i.remaining - (v4.host.clock.now() - i.startedAt))
				end
			end
			table.clear(v1.pending)
		end
	}
	
	return v1
end)

return function(Remaining, Callback)
	-- upvalues: AppLifecycleTimerWatcher (copy)
	local GetResult = AppLifecycleTimerWatcher.get()
	local config = {
		startedAt = 0,
		cancelTimer = nil,
		remaining = Remaining,
		callback = Callback
	}
	GetResult.pending[config] = true
	
	if GetResult.isActive then
		config.startedAt = GetResult.host.clock.now()
		config.cancelTimer = GetResult.host.clock.delay(config.remaining, function()
			-- upvalues: config (copy), GetResult (copy)
			config.cancelTimer = nil
			GetResult.pending[config] = nil
			config.callback()
		end)
	end
	return function()
		-- upvalues: GetResult (copy), config (copy)
		if GetResult.pending[config] then
			GetResult.pending[config] = nil
			local CancelTimerFunction: () -> () = config.cancelTimer
			
			if CancelTimerFunction then
				config.cancelTimer = nil
				CancelTimerFunction()
				config.remaining = math.max(0, config.remaining - (GetResult.host.clock.now() - config.startedAt))
			end
		end
	end
end