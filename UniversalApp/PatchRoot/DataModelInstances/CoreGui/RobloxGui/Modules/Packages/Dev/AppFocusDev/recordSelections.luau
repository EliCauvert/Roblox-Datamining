local _ = script:FindFirstAncestor("AppFocusDev").Parent.Parent

return function(p1, p2)
	local NowResult = p2.now()
	local Log = {}
	local SelectionChangedConnection = p1.SelectionChanged:Connect(function()
		-- upvalues: Log (copy), p1 (copy), p2 (copy), NowResult (copy)
		table.insert(Log, { selection = p1.getSelection(), at = p2.now() - NowResult })
	end)
	
	return {
		log = Log,
		stop = function()
			-- upvalues: SelectionChangedConnection (copy)
			SelectionChangedConnection:Disconnect()
		end
	}
end