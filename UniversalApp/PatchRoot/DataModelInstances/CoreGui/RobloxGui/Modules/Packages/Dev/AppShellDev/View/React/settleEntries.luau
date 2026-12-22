local _ = script:FindFirstAncestor("AppShellDev").Parent.Parent

return function(p1, Callback: (any) -> ())
	Callback(function()
		-- upvalues: p1 (copy)
		if not p1.isResolved(false) then return end
		local SurfacesResult = p1.surfaces(false)
		
		for _, value in { SurfacesResult.main, SurfacesResult.support } do
			for _, value1 in value do
				if not p1.reveal(value1.entry).isShown(false) then
					error(`page {value1.entry.name} is not yet shown`)
				end
			end
		end
		for _, value2 in { SurfacesResult.transients, SurfacesResult.appTransients } do
			for _, value3 in value2 do
				local TransientPresentation = p1.transientPresentation
				
				if value3.element == "sheet" and not TransientPresentation.sheet(value3.entry.key).reveal.isShown(false) then
					error(`sheet {value3.entry.name} is not yet shown`)
				elseif value3.element == "dialog" and not TransientPresentation.dialog(value3.entry.key).reveal.isShown(false) then
					error(`dialog {value3.entry.name} is not yet shown`)
				end
			end
		end
	end)
end