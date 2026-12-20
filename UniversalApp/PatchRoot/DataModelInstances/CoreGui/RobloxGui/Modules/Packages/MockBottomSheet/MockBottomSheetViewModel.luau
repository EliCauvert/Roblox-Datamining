local MockBottomSheet = script:FindFirstAncestor("MockBottomSheet")
local GetRuntimeHostFunction = require(MockBottomSheet.Parent.Host.RuntimeHost).getRuntimeHost
local MockBottomSheetSheetRoutesModule = require(MockBottomSheet.Generated.MockBottomSheetSheetRoutes)

return function(_)
	-- upvalues: GetRuntimeHostFunction (copy), MockBottomSheetSheetRoutesModule (copy)
	return {
		onOpenViaHost = function()
			-- upvalues: GetRuntimeHostFunction (upval), MockBottomSheetSheetRoutesModule (upval)
			GetRuntimeHostFunction().showSheet(MockBottomSheetSheetRoutesModule.Routes.MockBottomSheet)
		end
	}
end