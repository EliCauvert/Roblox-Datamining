local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetFunction = require(Parent.AppShell.navigationStructureOf).get
local AppPageModule = require(Parent.Sessionization.AppPage)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: GetRuntimeHostFunction (copy), GetFunction (copy), AppPageModule (copy), SduiErrorType (copy), SduiActionTypeModule (copy)
		local Destination = p1.destination
		local RuntimeHost = GetRuntimeHostFunction()
		local GetResult = GetFunction(RuntimeHost)
		local AppPageModuleEntry = AppPageModule[Destination]
		
		if AppPageModuleEntry == nil or GetResult == nil or not GetResult.canOpen(AppPageModuleEntry) then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "destination",
				name = SduiActionTypeModule.Navigate,
				message = `Unknown destination: {Destination}`
			}, p2.appPage)
			
			return
		else
			RuntimeHost.navigation.navigate(AppPageModuleEntry)
		end
	end
}