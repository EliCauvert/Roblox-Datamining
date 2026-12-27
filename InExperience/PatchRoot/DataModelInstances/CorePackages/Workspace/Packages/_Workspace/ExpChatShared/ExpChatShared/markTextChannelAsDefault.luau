local EngineFeatureEnableTextChannelDisplayModeModule = require(script.Parent.Flags.EngineFeatureEnableTextChannelDisplayMode)

return function(p1)
	-- upvalues: EngineFeatureEnableTextChannelDisplayModeModule (copy)
	if EngineFeatureEnableTextChannelDisplayModeModule then
		p1.IsDefaultTextChannel = true
		
		return
	end
end