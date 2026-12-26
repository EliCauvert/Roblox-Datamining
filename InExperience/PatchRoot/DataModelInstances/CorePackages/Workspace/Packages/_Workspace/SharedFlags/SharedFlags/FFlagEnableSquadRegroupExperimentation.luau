-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local EnableSquadRegroupExperimentation1 = game:DefineFastFlag("EnableSquadRegroupExperimentation1", false)
local FFlagEnableSquadRegroupExperimentationSmallScreenFixModule = require(script.Parent.FFlagEnableSquadRegroupExperimentationSmallScreenFix)

return require(script.Parent.FFlagForceEnableSquadRegroup) or (EnableSquadRegroupExperimentation1 or FFlagEnableSquadRegroupExperimentationSmallScreenFixModule)