-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LuaAppEnableSquadPage4 = game:DefineFastFlag("LuaAppEnableSquadPage4", false)
local ForceEnableSquad = game:DefineFastFlag("ForceEnableSquad", false)
local SquadEnabled = game:DefineFastFlag("SquadEnabled", false)

return function()
	-- upvalues: SquadEnabled (copy), LuaAppEnableSquadPage4 (copy), ForceEnableSquad (copy)
	return SquadEnabled or LuaAppEnableSquadPage4 and ForceEnableSquad
end