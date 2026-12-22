local Parent = script:FindFirstAncestor("Localization").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local BuildLocalizationStoreModule = require(script.Parent.buildLocalizationStore)

return {
	getLocalizationStore = HostScopeModule.declare("Localization.store", function()
		-- upvalues: BuildLocalizationStoreModule (copy), RuntimeHostModule (copy)
		return BuildLocalizationStoreModule(RuntimeHostModule.getRuntimeHost().loadTable)
	end, { dispose = true }).get
}