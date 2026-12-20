local IsSquadEnabledModule = require(script.Parent.isSquadEnabled)

return game:GetEngineFeature("PrivatePartyJoin") and (IsSquadEnabledModule and game:DefineFastFlag("EnablePrivatePartyAcceptInvite", false))