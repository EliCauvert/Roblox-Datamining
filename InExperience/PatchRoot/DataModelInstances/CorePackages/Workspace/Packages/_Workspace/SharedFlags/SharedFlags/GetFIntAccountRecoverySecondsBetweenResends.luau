-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.2ms ]]

game:DefineFastInt("AccountRecoverySecondsBetweenResends", 30)

return function()
	return game:GetFastInt("AccountRecoverySecondsBetweenResends")
end