local UseAuthEntryVariantModule = require(script.useAuthEntryVariant)

return {
	AuthEntryIxpGate = require(script.AuthEntryIxpGate),
	AuthEntryVariant = UseAuthEntryVariantModule.AuthEntryVariant,
	resolveAuthEntryVariant = UseAuthEntryVariantModule.resolveAuthEntryVariant,
	useAuthEntryVariant = UseAuthEntryVariantModule.useAuthEntryVariant
}