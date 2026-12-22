local HostScopeModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Host.HostScope)

return function()
	-- upvalues: HostScopeModule (copy)
	local List = {}
	HostScopeModule.disposeAll(function(p1, p2)
		-- upvalues: List (copy)
		table.insert(List, `"{p1}": {tostring(p1)}`)
	end, { includeKept = true })
	
	if #List > 0 then
		error(`resetHostScope: dispose() threw for {table.concat(List, "; ")}`, 2)
	end
end