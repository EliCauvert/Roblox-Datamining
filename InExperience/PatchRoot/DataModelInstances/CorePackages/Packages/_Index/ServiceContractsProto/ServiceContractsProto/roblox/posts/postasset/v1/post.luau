local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Specs = script.specs

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	duration = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.duration)
}, "roblox.posts.postasset.v1.", function()
	-- upvalues: Specs (copy)
	return require(Specs)
end))