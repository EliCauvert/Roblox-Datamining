-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local EngineFeatureEnableTextChannelDisplayModeModule = require(script.Parent.Flags.EngineFeatureEnableTextChannelDisplayMode)

return function(p1)
	-- upvalues: EngineFeatureEnableTextChannelDisplayModeModule (copy)
	if EngineFeatureEnableTextChannelDisplayModeModule then
		p1.IsDefaultTextChannel = true
	end
end