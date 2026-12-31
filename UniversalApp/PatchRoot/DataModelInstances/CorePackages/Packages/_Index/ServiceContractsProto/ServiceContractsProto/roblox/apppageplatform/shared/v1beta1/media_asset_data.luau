local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local MediaAssetData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.media_asset_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: MediaAssetData (copy)
	return require(MediaAssetData)
end))