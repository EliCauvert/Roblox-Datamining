local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local NotInterestedSheetViewModule = require(script.Parent.NotInterestedSheetView)
local UseNotInterestedSheetViewModelModule = require(script.Parent.useNotInterestedSheetViewModel)

return ReactModule.memo(function(p1)
	-- upvalues: UseNotInterestedSheetViewModelModule (copy), ReactModule (copy), NotInterestedSheetViewModule (copy)
	local UseNotInterestedSheetViewModelModuleResult = UseNotInterestedSheetViewModelModule(p1)
	
	return if UseNotInterestedSheetViewModelModuleResult == nil then nil else ReactModule.createElement(NotInterestedSheetViewModule, UseNotInterestedSheetViewModelModuleResult)
end)