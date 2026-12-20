local _ = require(script.Parent.chatTypes)

return function(p1): boolean
	for i in p1.askUserByToolCallId do
		if not p1.submittedToolCallIds[i] then
			return true
		end
	end
	for i1 in p1.planByToolCallId do
		if not p1.submittedToolCallIds[i1] then
			return true
		end
	end
	if p1.devProductByToolCallId ~= nil then
		for i2 in p1.devProductByToolCallId do
			if not p1.submittedToolCallIds[i2] then
				return true
			end
		end
	end
	return false
end