local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local FlyoutSidePanelFlagsModule = require(FlyoutSidePanel.FlyoutSidePanelFlags)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetFunction = require(Parent.AppShell.navigationStructureOf).get

return function(_)
	-- upvalues: GetRuntimeHostFunction (copy), GetFunction (copy), FlyoutSidePanelFlagsModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local GetResult = GetFunction(RuntimeHost)
	local DebugSettings = if FlyoutSidePanelFlagsModule.FFlagDebugEnableDebugSettings then GetResult ~= nil and GetResult.canOpen("DebugSettings") else false
	
	return {
		isDebugShown = function(_)
			-- upvalues: DebugSettings (copy)
			return DebugSettings
		end,
		onDebugActivated = function()
			-- upvalues: RuntimeHost (copy)
			RuntimeHost.navigation.navigate("DebugSettings")
		end
	}
end