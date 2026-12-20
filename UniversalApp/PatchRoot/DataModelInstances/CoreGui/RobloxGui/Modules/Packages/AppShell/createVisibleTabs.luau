local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local AppShellErrorsModule = require(script.Parent.Generated.AppShellErrors)

return function(Callback, Callback1)
	-- upvalues: SignalsModule (copy), AppShellErrorsModule (copy), TypedTutilsModule (copy)
	return SignalsModule.createComputed(function(p1)
		-- upvalues: Callback (copy), Callback1 (copy), AppShellErrorsModule (upval)
		local List = {}
		local t = {}
		
		for _, value in Callback(p1).bar do
			if Callback1(value, p1) then
				if t[value.route] then
					AppShellErrorsModule.report("visibleTabs", `route {value.route} is visible under two bar entries; the later one is dropped`, { source = "AppShell.visibleTabs", route = value.route })
				else
					t[value.route] = true
					table.insert(List, value)
				end
			end
		end
		return List
	end, TypedTutilsModule.shallowEqual)
end