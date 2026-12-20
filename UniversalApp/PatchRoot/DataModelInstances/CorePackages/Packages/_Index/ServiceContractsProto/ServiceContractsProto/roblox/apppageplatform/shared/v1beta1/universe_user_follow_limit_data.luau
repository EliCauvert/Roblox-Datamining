local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UniverseUserFollowLimitData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.universe_user_follow_limit_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UniverseUserFollowLimitData (copy)
	return require(UniverseUserFollowLimitData)
end))