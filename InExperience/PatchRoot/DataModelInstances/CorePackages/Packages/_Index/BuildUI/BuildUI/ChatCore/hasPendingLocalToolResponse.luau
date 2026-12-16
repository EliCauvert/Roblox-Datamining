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
	return false
end