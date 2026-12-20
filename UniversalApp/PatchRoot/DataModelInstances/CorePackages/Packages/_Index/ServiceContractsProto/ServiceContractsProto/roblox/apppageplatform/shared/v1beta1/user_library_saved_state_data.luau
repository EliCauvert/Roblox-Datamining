local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UserLibrarySavedStateData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.user_library_saved_state_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UserLibrarySavedStateData (copy)
	return require(UserLibrarySavedStateData)
end))