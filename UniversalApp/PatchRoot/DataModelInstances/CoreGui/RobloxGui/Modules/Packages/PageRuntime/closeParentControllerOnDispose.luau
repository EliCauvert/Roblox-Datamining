local _ = script:FindFirstAncestor("PageRuntime").Parent

return function(p1, p2)
	p1.onDispose(function()
		-- upvalues: p2 (copy)
		if p2.isOpen(false) then
			p2.closeSilently()
		end
	end)
end