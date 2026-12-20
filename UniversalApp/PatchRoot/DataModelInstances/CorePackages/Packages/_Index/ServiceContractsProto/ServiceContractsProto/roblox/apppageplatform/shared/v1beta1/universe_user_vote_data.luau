local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UniverseUserVoteData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.universe_user_vote_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UniverseUserVoteData (copy)
	return require(UniverseUserVoteData)
end))