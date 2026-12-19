local _ = script:FindFirstAncestor("AppShell").Parent

return {
	start = function(p1)
		local Shell = p1.shell
		local Frames = p1.frames
		
		function p1.drawerScope(p2)
			-- upvalues: Shell (copy), Frames (copy)
			local DrawerResult = Shell.drawer(p2)
			
			if DrawerResult == nil or not Shell.requests.drawerOpen(p2) then
				return nil
			else
				local EntriesResultEntry = Frames.entries(p2)[DrawerResult.entry.key]
				
				return if EntriesResultEntry == nil then nil else { key = DrawerResult.entry.key, frame = EntriesResultEntry }
			end
		end
		
		return function() end
	end
}