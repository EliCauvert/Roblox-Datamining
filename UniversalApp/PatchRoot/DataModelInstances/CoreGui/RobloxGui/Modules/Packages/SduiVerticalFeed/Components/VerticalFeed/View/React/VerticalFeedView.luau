local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local BackToTopButtonModule = require(script:FindFirstAncestor("Components").BackToTopButton)
local FeedImpressionsModule = require(script:FindFirstAncestor("Components").FeedImpressions)
local RenderFeedRowsModule = require(script:FindFirstAncestor("SduiVerticalFeed").View.React.renderFeedRows)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), BackToTopButtonModule (copy), FeedImpressionsModule (copy), RenderFeedRowsModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local v1 = nil
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.backToTop)
	local YOffset = UseViewModelModuleResult(ViewModel.pageBottomPadding)
	local YOffset1 = UseViewModelModuleResult(ViewModel.stickyGap)
	local YOffset2 = UseViewModelModuleResult(ViewModel.topMargin)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.impressions)
	
	if UseViewModelModuleResult(ViewModel.isReady) then
		local config = {
			BottomSpacer = if UseViewModelModuleResultResult then TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 1000000,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}, {
				Layout = TypedReactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 0)
				}),
				Spacer = TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, YOffset) }),
				BackToTop = TypedReactModule.createElement(BackToTopButtonModule.react(), { viewModel = UseViewModelModuleResultResult })
			}) else TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 1000000,
				Size = UDim2.new(1, 0, 0, YOffset)
			}),
			UIListLayout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 0),
				ref = ViewModel.onListLayoutRef
			}),
			StickyGap = if YOffset1 == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 0, Size = UDim2.new(1, 0, 0, YOffset1) }),
			NoStickyTopMargin = if YOffset2 == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 0, Size = UDim2.new(1, 0, 0, YOffset2) }),
			FeedImpressionsDetector = if UseViewModelModuleResultResult1 then TypedReactModule.createElement(FeedImpressionsModule.react(), { viewModel = UseViewModelModuleResultResult1 }) else nil
		}
		
		for i, value in RenderFeedRowsModule(UseViewModelModuleResult(ViewModel.rows)) do
			config[i] = value
		end
		v1 = config
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Content = TypedReactModule.createElement(FoundationModule.View, {
			ref = ViewModel.onContentRef,
			tag = UseViewModelModuleResult(ViewModel.contentTag),
			LayoutOrder = UseViewModelModuleResult(ViewModel.layoutOrder),
			backgroundStyle = UseViewModelModuleResult(ViewModel.backgroundStyle)
		}, {
			Feed = TypedReactModule.createElement(TypedReactModule.Fragment, nil, v1)
		})
	})
end