local Parent = script:FindFirstAncestor("PageRuntime").Parent
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local CreateCleanupEffectModule = require(Parent.AppShell.createCleanupEffect)
local RunCleanupsModule = require(Parent.AppShell.runCleanups)
local SignalsModule = require(Parent.Signals)
local PageRuntimeErrorsModule = require(script.Parent.Generated.PageRuntimeErrors)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")

local function _(p1)
	-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy)
	local Message: string = `{p1} on a disposed ViewModel scope`
	PageRuntime.warning(Message)
	PageRuntimeErrorsModule.report("scope", Message, { source = "PageRuntime.scope" })
end

local function createEffectOnChange(Callback1, Callback)
	-- upvalues: SignalsModule (copy)
	local t = {}
	local v1 = -1
	local v2 = nil
	
	local function changed(...): boolean
		-- upvalues: v1 (ref), t (copy)
		local Selected: number = select("#", ...)
		local IsNotSelectedMatch = Selected ~= v1
		for i = 1, Selected do
			local Selected1 = select(i, ...)
			
			if t[i] ~= Selected1 then
				IsNotSelectedMatch = true
				t[i] = Selected1
			end
		end
		for i1 = Selected + 1, v1 do
			t[i1] = nil
		end
		v1 = Selected
		
		return IsNotSelectedMatch
	end
	
	local function runWith(...)
		-- upvalues: changed (copy), v2 (ref), Callback (copy)
		if not changed(...) then return end
		if v2 then
			local Callback1: () -> () = v2
			v2 = nil
			Callback1()
		end
		v2 = Callback(...)
	end
	
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: runWith (copy), Callback1 (copy)
		runWith(Callback1(p1))
	end)
	
	return function()
		-- upvalues: Effect (copy), v2 (ref)
		Effect()
		
		if v2 then
			local Callback: () -> () = v2
			v2 = nil
			Callback()
		end
	end
end

return function()
	-- upvalues: PageRuntime (copy), PageRuntimeErrorsModule (copy), CreateCleanupEffectModule (copy), createEffectOnChange (copy), RunCleanupsModule (copy), ReportShellErrorModule (copy)
	local List = {}
	local Flag = false
	
	return {
		effect = function(p1)
			-- upvalues: Flag (ref), PageRuntime (upval), PageRuntimeErrorsModule (upval), List (copy), CreateCleanupEffectModule (upval)
			if Flag then
				PageRuntime.warning("effect on a disposed ViewModel scope")
				PageRuntimeErrorsModule.report("scope", "effect on a disposed ViewModel scope", { source = "PageRuntime.scope" })
				
				return
			else
				table.insert(List, CreateCleanupEffectModule(p1))
			end
		end,
		effectOnChange = function(p1, p2)
			-- upvalues: Flag (ref), PageRuntime (upval), PageRuntimeErrorsModule (upval), List (copy), createEffectOnChange (upval)
			if Flag then
				PageRuntime.warning("effectOnChange on a disposed ViewModel scope")
				PageRuntimeErrorsModule.report("scope", "effectOnChange on a disposed ViewModel scope", { source = "PageRuntime.scope" })
				
				return
			else
				table.insert(List, (createEffectOnChange(p1, p2)))
			end
		end,
		onDispose = function(p1)
			-- upvalues: Flag (ref), PageRuntime (upval), PageRuntimeErrorsModule (upval), List (copy)
			if Flag then
				PageRuntime.warning("onDispose on a disposed ViewModel scope")
				PageRuntimeErrorsModule.report("scope", "onDispose on a disposed ViewModel scope", { source = "PageRuntime.scope" })
				
				return
			else
				table.insert(List, p1)
			end
		end
	}, function()
		-- upvalues: Flag (ref), RunCleanupsModule (upval), List (copy), ReportShellErrorModule (upval)
		if not Flag then
			Flag = true
			RunCleanupsModule(List, ReportShellErrorModule)
			
			return
		end
	end
end