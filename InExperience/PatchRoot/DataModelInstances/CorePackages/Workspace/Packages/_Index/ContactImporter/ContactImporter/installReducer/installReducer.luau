-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DependenciesModule = require(script.Parent.Parent.dependencies)
local Rodux = DependenciesModule.Rodux
local RoduxNetworking = DependenciesModule.RoduxNetworking
local ContactsModule = require(script.Parent.Contacts)
local ShowContactImporterParamsModule = require(script.Parent.ShowContactImporterParams)
local RoduxUserPermissions = DependenciesModule.RoduxUserPermissions

return function()
	-- upvalues: Rodux (copy), ContactsModule (copy), RoduxUserPermissions (copy), RoduxNetworking (copy), ShowContactImporterParamsModule (copy)
	return Rodux.combineReducers({
		Contacts = ContactsModule,
		UserPermissions = RoduxUserPermissions.installReducer(),
		NetworkStatus = RoduxNetworking.installReducer(),
		ShowContactImporterParams = ShowContactImporterParamsModule
	})
end