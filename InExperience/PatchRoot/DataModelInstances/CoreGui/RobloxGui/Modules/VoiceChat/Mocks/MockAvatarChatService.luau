-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Module = {}
Module.__index = Module

function Module.new(IsEnabled, EnableVoice, GetPropertyChangedSignal, GetClientFeaturesAsync)
	-- upvalues: Module (copy)
	return (setmetatable({
		IsEnabled = IsEnabled,
		EnableVoice = EnableVoice,
		GetPropertyChangedSignal = GetPropertyChangedSignal,
		GetClientFeaturesAsync = GetClientFeaturesAsync
	}, Module))
end

return Module