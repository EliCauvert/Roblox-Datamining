-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Parent.Navigation)

return function(Tbl)
	if typeof(Tbl.clearAppScreens) == "function" then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		
		function Copy.clearAppScreens(RouteNames)
			-- upvalues: Tbl (copy)
			Tbl.dispatch({ type = "ClearAppScreensAction", routeNames = RouteNames })
		end
		
		return Copy
	end
end