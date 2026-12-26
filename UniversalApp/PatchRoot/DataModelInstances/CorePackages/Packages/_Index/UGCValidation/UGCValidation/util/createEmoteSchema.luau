-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Names = {
	"ThumbnailCharacterRotation", "ThumbnailHorizontalOffset", "ThumbnailKeyframe",
	"ThumbnailVerticalOffset", "ThumbnailZoom", "ThumbnailTime",
	"ThumbnailFieldOfView"
}

return function()
	-- upvalues: Names (copy)
	local Config = { ClassName = "Animation", _children = {} }
	
	for _, Name in Names do
		table.insert(Config._children, { ClassName = "NumberValue", _optional = true, Name = Name })
	end
	return Config
end