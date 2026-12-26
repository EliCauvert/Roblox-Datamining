-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastInt("LuaAppCredentialsProtocolAvailableTimeout", 2)

return function(): number
	local LuaAppCredentialsProtocolAvailableTimeoutFastInt: number = game:GetFastInt("LuaAppCredentialsProtocolAvailableTimeout")
	
	return if LuaAppCredentialsProtocolAvailableTimeoutFastInt <= 0 then 2 else LuaAppCredentialsProtocolAvailableTimeoutFastInt
end