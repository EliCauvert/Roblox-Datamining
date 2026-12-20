local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local DisplayLocation = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.display_location

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "", function()
	-- upvalues: DisplayLocation (copy)
	return require(DisplayLocation)
end))