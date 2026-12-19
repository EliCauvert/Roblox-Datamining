local Parent = script:FindFirstAncestor("Components").Parent.Parent
local VariableItemWidthCarouselModule = require(Parent.CollectionViews.Components.VariableItemWidthCarousel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ScrollDetectorModule = require(Parent.ScrollTelemetry.View.React.ScrollDetector)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SduiCollectionItemFrameViewModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), VariableItemWidthCarouselModule (copy), TypedReactModule (copy), SduiCollectionItemFrameViewModule (copy), SduiNodeModule (copy), ScrollDetectorModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local YOffset = UseViewModelModuleResult(ViewModel.itemHeight)
	local Callback = UseViewModelModuleResult(ViewModel.nodeOf)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.impressionStamp)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.header)
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Carousel = TypedReactModule.createElement(VariableItemWidthCarouselModule.react(), {
			viewModel = UseViewModelModuleResult(ViewModel.carousel),
			headerComponent = if UseViewModelModuleResultResult1 then TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult1 }) else nil,
			renderRecord = function(Record, p2)
				-- upvalues: TypedReactModule (upval), SduiCollectionItemFrameViewModule (upval), Callback (copy), YOffset (copy), UseViewModelModuleResultResult (copy)
				return TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
					record = Record,
					node = Callback((tostring(p2))),
					size = UDim2.new(0, 0, 0, YOffset),
					impressionStamp = UseViewModelModuleResultResult
				}), "item"
			end
		}),
		ScrollDetector = TypedReactModule.createElement(ScrollDetectorModule, {
			scrollingFrameRef = UseViewModelModuleResult(ViewModel.scrollingFrameRef),
			sendScrollEvent = UseViewModelModuleResult(ViewModel.sendScrollEvent)
		})
	})
end