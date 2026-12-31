local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local _ = require(script.Parent.custom_options)
local VoteData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.vote_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: VoteData (copy)
	return require(VoteData)
end))