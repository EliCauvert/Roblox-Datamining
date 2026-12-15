local _ = require(script.Parent.chatTypes)

return function(p1): string
	return if p1.capture == nil then "Photo" else "Capture"
end