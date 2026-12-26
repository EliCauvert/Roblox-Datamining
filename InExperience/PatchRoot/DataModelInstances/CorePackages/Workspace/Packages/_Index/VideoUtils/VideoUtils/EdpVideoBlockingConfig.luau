-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	enableManufacturerDeny = game:DefineFastFlag("LuaAppEdpVideoManufacturerDeny2", false),
	enableDeviceDeny = game:DefineFastFlag("LuaAppEdpVideoDeviceDeny", false),
	enableMaxMemoryDeny = game:DefineFastFlag("LuaAppEdpVideoMaxMemoryDeny", false),
	enableAvailableRamDeny = game:DefineFastFlag("LuaAppEdpVideoAvailableRamDeny", false),
	manufacturerDenyList = game:DefineFastString("LuaAppEdpVideoManufacturerPipeDenyList", ""),
	deviceDenyList = game:DefineFastString("LuaAppEdpVideoDevicePipeDenyList", ""),
	maxMemoryThresholdMb = game:DefineFastInt("LuaAppEdpVideoMaxMemoryThresholdMb", -1),
	availableRamThresholdMb = game:DefineFastInt("LuaAppEdpVideoAvailableRamThresholdMb", -1)
}