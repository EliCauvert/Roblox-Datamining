local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local SongData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.song_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: SongData (copy)
	return require(SongData)
end))