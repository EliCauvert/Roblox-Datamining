local _ = require(script.Parent.types)

return function(p1, p2, Callback)
	local v1 = nil
	local v2 = nil
	
	for i, toolCall in p1.toolCalls do
		if (not p2 or not p2[i]) and (toolCall.status ~= "completed" and toolCall.status ~= "failed" and toolCall.status ~= "cancelled" and (v1 == nil or v1 > i)) and Callback(toolCall) then
			v1 = i
			v2 = toolCall
		end
	end
	return v1, v2
end