-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local NotInterestedSheetViewModule = require(script.Parent.NotInterestedSheetView)
local UseNotInterestedSheetViewModelModule = require(script.Parent.useNotInterestedSheetViewModel)

return ReactModule.memo(function(p1)
	-- upvalues: UseNotInterestedSheetViewModelModule (copy), ReactModule (copy), NotInterestedSheetViewModule (copy)
	local UseNotInterestedSheetViewModelModuleResult = UseNotInterestedSheetViewModelModule(p1)
	
	return if UseNotInterestedSheetViewModelModuleResult == nil then nil else ReactModule.createElement(NotInterestedSheetViewModule, UseNotInterestedSheetViewModelModuleResult)
end)