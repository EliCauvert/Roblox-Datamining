local _ = script:FindFirstAncestor("ServerConfiguredEvents").Parent

return function(Trues)
	for i, _true in Trues do
		if type(_true) == "boolean" then
			Trues[i] = if _true == true then "true" elseif _true == false then "false" else nil
		end
	end
end