local _ = script:FindFirstAncestor("AppShell").Parent

return function(Tbl, Callback: (any, any) -> ())
	for i = #Tbl, 1, -1 do
		local Success, Result = pcall(Tbl[i])
		
		if not Success then
			Callback(Result, { source = "scope", stage = "dispose", index = i })
		end
	end
	table.clear(Tbl)
end