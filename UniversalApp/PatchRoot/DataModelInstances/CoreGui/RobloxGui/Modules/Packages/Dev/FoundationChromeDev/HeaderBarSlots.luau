local Parent = script:FindFirstAncestor("FoundationChromeDev").Parent.Parent
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)

local function _(p1)
	return p1
end

return function(Callback: (any) -> ())
	-- upvalues: ShellTestStructureModule (copy), CreateTestDisplayStoreModule (copy), CreateAppShellModule (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Games" } })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CreateTestDisplayStoreModule()
	})
	Callback(AppShellModule.destroy)
	
	return { shell = AppShellModule }
end