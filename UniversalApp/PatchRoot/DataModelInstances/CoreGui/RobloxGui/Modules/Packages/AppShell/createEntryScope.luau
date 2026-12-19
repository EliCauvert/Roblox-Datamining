local CreateCleanupEffectModule = require(script.Parent.createCleanupEffect)
local ReportShellErrorModule = require(script.Parent.reportShellError)
local RunCleanupsModule = require(script.Parent.runCleanups)
local AppShellErrorsModule = require(script.Parent.Generated.AppShellErrors)
local AppShell = require(script:FindFirstAncestor("AppShell").Parent.Host.createLogger)("AppShell")

local function _(p1)
	-- upvalues: AppShell (copy), AppShellErrorsModule (copy)
	local Message: string = `{p1} on a disposed route entry`
	AppShell.warning(Message)
	AppShellErrorsModule.report("entryScope", Message, { source = "AppShell.entryScope" })
end

return function()
	-- upvalues: AppShell (copy), AppShellErrorsModule (copy), CreateCleanupEffectModule (copy), RunCleanupsModule (copy), ReportShellErrorModule (copy)
	local List = {}
	local Flag = false
	
	return {
		effect = function(p1)
			-- upvalues: Flag (ref), AppShell (upval), AppShellErrorsModule (upval), List (copy), CreateCleanupEffectModule (upval)
			if Flag then
				AppShell.warning("effect on a disposed route entry")
				AppShellErrorsModule.report("entryScope", "effect on a disposed route entry", { source = "AppShell.entryScope" })
				
				return
			else
				table.insert(List, CreateCleanupEffectModule(p1))
			end
		end,
		onDispose = function(p1)
			-- upvalues: Flag (ref), AppShell (upval), AppShellErrorsModule (upval), List (copy)
			if Flag then
				AppShell.warning("onDispose on a disposed route entry")
				AppShellErrorsModule.report("entryScope", "onDispose on a disposed route entry", { source = "AppShell.entryScope" })
				
				return
			else
				table.insert(List, p1)
			end
		end,
		isDisposed = function()
			-- upvalues: Flag (ref)
			return Flag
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