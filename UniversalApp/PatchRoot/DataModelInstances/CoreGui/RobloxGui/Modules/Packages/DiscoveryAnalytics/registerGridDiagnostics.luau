local SetGridDiagnosticsFunction = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.CollectionLayout.gridDiagnostics).setGridDiagnostics
local DiscoveryGridDiagnosticsModule = require(script.Parent.discoveryGridDiagnostics)

return function()
	-- upvalues: SetGridDiagnosticsFunction (copy), DiscoveryGridDiagnosticsModule (copy)
	SetGridDiagnosticsFunction(DiscoveryGridDiagnosticsModule)
end