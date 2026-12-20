local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy)
		local Shell = p1.shell
		local Frames = p1.frames
		local OpenApp = p1.openApp
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Frames (copy), p1 (copy), Shell (copy), OpenApp (copy)
			local EntriesResult = Frames.entries(p2)
			local List = {}
			local DrawerScopeResult = p1.drawerScope(p2)
			
			if DrawerScopeResult ~= nil then
				table.insert(List, DrawerScopeResult)
			end
			for _, value in Shell.appLayer(p2) do
				local EntriesResultEntry = EntriesResult[value.entry.key]
				
				if EntriesResultEntry == nil then break end
				table.insert(List, { key = value.entry.key, frame = EntriesResultEntry })
			end
			p1.syncScopes(OpenApp, List)
		end)
		
		return function()
			-- upvalues: Effect (copy), OpenApp (copy)
			Effect()
			
			for i = #OpenApp, 1, -1 do
				OpenApp[i].scope.close()
			end
			table.clear(OpenApp)
		end
	end
}