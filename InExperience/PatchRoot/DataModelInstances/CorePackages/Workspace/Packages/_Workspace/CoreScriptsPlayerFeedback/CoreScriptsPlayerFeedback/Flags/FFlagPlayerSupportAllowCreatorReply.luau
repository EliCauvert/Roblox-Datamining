local FFlagPlayerSupportSharedFormFieldsModule = require(script.Parent.FFlagPlayerSupportSharedFormFields)

return game:DefineFastFlag("PlayerSupportAllowCreatorReply", false) and (FFlagPlayerSupportSharedFormFieldsModule and game:GetEngineFeature("PlayerSupportReplyChoice"))