local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UniverseUserFavoriteData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.universe_user_favorite_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UniverseUserFavoriteData (copy)
	return require(UniverseUserFavoriteData)
end))