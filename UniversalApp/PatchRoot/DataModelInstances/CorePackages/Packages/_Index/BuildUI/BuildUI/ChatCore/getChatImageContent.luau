local _ = require(script.Parent.chatTypes)

return function(p1)
	return if typeof(p1.capture) == "Object" then Content.fromObject(p1.capture) elseif p1.previewContent == nil then if p1.uri == nil or p1.uri == "" then nil else p1.uri else p1.previewContent
end