local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Post = script.Parent.Parent.Parent.Parent.Parent.specs.posts.postasset.v1.post

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	duration = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.duration)
}, "roblox.posts.postasset.v1.", function()
	-- upvalues: Post (copy)
	return require(Post)
end))