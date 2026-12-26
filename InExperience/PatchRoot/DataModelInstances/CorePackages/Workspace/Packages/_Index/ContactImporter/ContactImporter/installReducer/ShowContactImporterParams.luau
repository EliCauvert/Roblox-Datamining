-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local SetContactImporterDisplayLogicModule = require(Parent.Actions.SetContactImporterDisplayLogic)
local UpdateContactImporterModalLogic = DependenciesModule.SocialModalsCommon.Actions.UpdateContactImporterModalLogic
local SetIsPhoneVerifiedModule = require(Parent.Actions.SetIsPhoneVerified)
local UpdateIsDiscoverabilityUnset = DependenciesModule.SocialModalsCommon.Actions.UpdateIsDiscoverabilityUnset
local Rodux = DependenciesModule.Rodux
local Llama = DependenciesModule.llama
local ConstantsModule = require(Parent.Common.Constants)

return Rodux.createReducer({
	[ConstantsModule.SHOULD_SHOW_CONTACT_IMPORTER_FEATURE] = false,
	[ConstantsModule.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL] = false,
	hasOSPermissions = false,
	isPhoneVerified = false,
	isDiscoverabilityUnset = false
}, {
	[SetContactImporterDisplayLogicModule.name] = function(_, p1)
		-- upvalues: ConstantsModule (copy)
		local HasOSPermissions = p1.hasOSPermissions
		local ShouldShowContactImporterUpsellAgain = p1.shouldShowContactImporterUpsellAgain
		
		return {
			[ConstantsModule.SHOULD_SHOW_CONTACT_IMPORTER_FEATURE] = true,
			[ConstantsModule.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL] = not (HasOSPermissions and p1.isUserOptedInLocalStorage) and ShouldShowContactImporterUpsellAgain,
			hasOSPermissions = HasOSPermissions,
			isPhoneVerified = p1.isPhoneVerified,
			isDiscoverabilityUnset = p1.phoneNumberDiscoverability == ConstantsModule.DISCOVERABILITY_UNSET
		}
	end,
	[UpdateContactImporterModalLogic.name] = function(p1, p2)
		-- upvalues: Llama (copy), ConstantsModule (copy)
		return (Llama.Dictionary.join(p1, {
			hasOSPermissions = p2.hasOSPermissions,
			[ConstantsModule.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL] = p2[ConstantsModule.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL]
		}))
	end,
	[SetIsPhoneVerifiedModule.name] = function(p1, p2)
		-- upvalues: Llama (copy)
		return Llama.Dictionary.join(p1, { isPhoneVerified = p2.isPhoneVerified })
	end,
	[UpdateIsDiscoverabilityUnset.name] = function(p1, p2)
		-- upvalues: Llama (copy)
		return Llama.Dictionary.join(p1, { isDiscoverabilityUnset = p2.isDiscoverabilityUnset })
	end
})