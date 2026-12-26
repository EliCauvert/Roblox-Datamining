-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CorePackages = game:GetService("CorePackages")

return function()
	-- upvalues: CorePackages (copy)
	require(CorePackages.Workspace.Packages.SduiSharedContent).registerSharedUiComponents()
	require(CorePackages.Workspace.Packages.SduiFoundation).registerFoundationComponents()
	require(CorePackages.Workspace.Packages.ServerDrivenUi).registerDiscoveryUiComponents()
end