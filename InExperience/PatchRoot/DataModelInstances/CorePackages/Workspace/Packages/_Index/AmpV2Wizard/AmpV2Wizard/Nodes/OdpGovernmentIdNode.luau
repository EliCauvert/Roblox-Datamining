-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local TypesModule = require(AmpV2Wizard.OdpVerification.Types)

return require(AmpV2Wizard.Nodes.createOdpVerificationNode)(TypesModule.OdpVerificationMethod.Idv)