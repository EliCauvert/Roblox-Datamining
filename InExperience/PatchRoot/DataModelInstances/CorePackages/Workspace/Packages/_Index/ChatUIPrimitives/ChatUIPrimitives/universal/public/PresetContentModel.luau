-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PresetContentModelModule = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)

return {
	fromPreset = function(p1, p2, p3)
		-- upvalues: PresetContentModelModule (copy)
		return PresetContentModelModule.fromPreset(p1, p2, p3)
	end
}