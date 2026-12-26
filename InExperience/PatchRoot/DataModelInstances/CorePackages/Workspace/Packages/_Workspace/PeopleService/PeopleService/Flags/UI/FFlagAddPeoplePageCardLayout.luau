-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastFlag("AddPeoplePageCardLayout4", false)
local AddPeoplePageLayoutSettingsEngineFeature = game:GetEngineFeature("AddPeoplePageLayoutSettings")

return function()
	-- upvalues: AddPeoplePageLayoutSettingsEngineFeature (copy)
	return game:GetFastFlag("AddPeoplePageCardLayout4") and AddPeoplePageLayoutSettingsEngineFeature
end