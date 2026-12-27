local _ = require(script.Parent.chatTypes)

return function(p1)
	return if p1.type == "resource" and p1.loadStatus ~= nil then p1.loadStatus else "Ready"
end