-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local MetricDetailSheetViewModule = require(script.Parent.MetricDetailSheetView)
local UseMetricDetailSheetViewModelModule = require(script.Parent.useMetricDetailSheetViewModel)

return function(p1)
	-- upvalues: UseMetricDetailSheetViewModelModule (copy), ReactModule (copy), MetricDetailSheetViewModule (copy)
	return ReactModule.createElement(MetricDetailSheetViewModule, (UseMetricDetailSheetViewModelModule(p1)))
end