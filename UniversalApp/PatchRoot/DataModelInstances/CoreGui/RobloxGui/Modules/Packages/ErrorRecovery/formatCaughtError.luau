local _ = script:FindFirstAncestor("ErrorRecovery").Parent

return function(p1, p2, Text): string
	local Text1: string = `[{p1}]`
	
	if Text then
		Text1 ..= Text
	end
	return if typeof(p2) == "table" and p2.message ~= nil and p2.stack ~= nil then Text1 .. "\n------ Error caught by React ------\n" .. tostring(p2.message) .. "\n------ Error caught by React ------\n" .. tostring(p2.stack) else tostring(p2) .. "\n" .. Text1
end