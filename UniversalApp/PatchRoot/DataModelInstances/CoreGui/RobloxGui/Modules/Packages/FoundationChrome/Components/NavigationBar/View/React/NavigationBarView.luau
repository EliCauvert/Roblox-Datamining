local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local UseAfterCommitModule = require(Parent.PageRuntime.View.React.useAfterCommit)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FoundationItemsModule = require(Parent.FoundationChrome.View.React.foundationItems)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseBoundModule (copy), UseAfterCommitModule (copy), TypedReactModule (copy), FoundationModule (copy), FoundationItemsModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.barPosition)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.barSize)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.insetVisible)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.insetPosition)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.insetSize)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.insetColor)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.insetTransparency)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.items)
	local UseViewModelModuleResultResult8 = UseViewModelModuleResult(ViewModel.activeItemId)
	local UseViewModelModuleResultResult9 = UseViewModelModuleResult(ViewModel.isDocked)
	local UseViewModelModuleResultResult10 = UseViewModelModuleResult(ViewModel.visibilityChange)
	local UseViewModelModuleResultResult11 = UseViewModelModuleResult(ViewModel.background)
	local UseBoundModuleResult = UseBoundModule(UseViewModelModuleResultResult)
	local UseBoundModuleResult1 = UseBoundModule(UseViewModelModuleResultResult1)
	local UseBoundModuleResult2 = UseBoundModule(UseViewModelModuleResultResult2)
	local UseBoundModuleResult3 = UseBoundModule(UseViewModelModuleResultResult3)
	local UseBoundModuleResult4 = UseBoundModule(UseViewModelModuleResultResult4)
	local UseBoundModuleResult5 = UseBoundModule(UseViewModelModuleResultResult5)
	local UseBoundModuleResult6 = UseBoundModule(UseViewModelModuleResultResult6)
	UseAfterCommitModule(ViewModel.onSelectionDrawn, {
		UseViewModelModuleResultResult7,
		UseViewModelModuleResultResult8
	})
	UseAfterCommitModule(ViewModel.onVisibilityDrawn, { UseViewModelModuleResultResult10 })
	
	return TypedReactModule.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = p1.zIndex,
		ref = ViewModel.onFrameRef,
		[TypedReactModule.Tag] = "data-testid=AppNavBarBottom"
	}, {
		InsetBackground = TypedReactModule.createElement("Frame", {
			Visible = UseBoundModuleResult2,
			ZIndex = 1,
			Position = UseBoundModuleResult3,
			Size = UseBoundModuleResult4,
			BackgroundColor3 = UseBoundModuleResult5,
			BackgroundTransparency = UseBoundModuleResult6,
			BorderSizePixel = 0,
			Active = true,
			[TypedReactModule.Tag] = "data-testid=AppBottomInsetBackground"
		}),
		Bar = TypedReactModule.createElement(FoundationModule.View, {
			ZIndex = 2,
			testId = "AppBottomBar",
			Position = UseBoundModuleResult,
			Size = UseBoundModuleResult1,
			backgroundStyle = UseViewModelModuleResultResult11
		}, {
			NavigationBar = TypedReactModule.createElement(FoundationModule.NavigationBar, {
				testId = "AppNavigationBar",
				items = FoundationItemsModule(UseViewModelModuleResultResult7),
				activeItemId = UseViewModelModuleResultResult8,
				isDocked = UseViewModelModuleResultResult9,
				onActivated = ViewModel.onActivated,
				spatialLayer = FoundationModule.Enums.SpatialLayer.Base
			})
		})
	})
end