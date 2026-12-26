-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

if game:DefineFastFlag("DebugVersionedFlagTest_RealConsumerCpp", false) then
	print("DebugVersionedFlagTest_RealConsumerCpp is flipped, version ONE (Lua)")
end
game:DefineFastFlag("DebugVersionedFastFlagTest_RealConsumerLua", false)

if game:GetFastFlag("DebugVersionedFastFlagTest_RealConsumerLua") then
	print("DebugVersionedFastFlagTest_RealConsumerLua is flipped, version ONE (Lua)")
end