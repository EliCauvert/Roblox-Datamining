local Parent = script:FindFirstAncestor("AppShell").Parent
local ReportShellErrorModule = require(script.Parent.reportShellError)

local function _(Text): string
	-- upvalues: Parent (copy)
	return require(Parent.TimeToInteractiveTracker.Utilities.navigationEventPrefix) .. Text
end

return {
	start = function(p1, Route)
		-- upvalues: Parent (copy), ReportShellErrorModule (copy)
		local Success, Result = pcall(function()
			-- upvalues: Parent (upval), p1 (copy), Route (copy)
			local v1 = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p1)
			v1.trackStart(require(Parent.TimeToInteractiveTracker.Utilities.navigationEventPrefix) .. Route, true)
			v1.updateMetadata(require(Parent.TimeToInteractiveTracker.Utilities.navigationEventPrefix) .. Route, { route = Route })
		end)
		
		if not Success then
			ReportShellErrorModule(Result, {
				source = "AppShell",
				hook = "navigationStart",
				route = Route
			})
		end
	end,
	committed = function(p1, Route)
		-- upvalues: Parent (copy), ReportShellErrorModule (copy)
		local Success, Result = pcall(require(Parent.TimeToInteractiveTracker.stampHostNavigationCommit), p1, Route)
		
		if not Success then
			ReportShellErrorModule(Result, {
				source = "AppShell",
				hook = "navigationCommitted",
				route = Route
			})
		end
	end
}