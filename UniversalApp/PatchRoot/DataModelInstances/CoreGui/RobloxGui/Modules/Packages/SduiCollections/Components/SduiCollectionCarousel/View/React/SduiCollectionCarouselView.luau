local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ScrollDetectorModule = require(Parent.ScrollTelemetry.View.React.ScrollDetector)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SduiCollectionItemFrameViewModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

local function _(p1, ImpressionStamp)
	-- upvalues: TypedReactModule (copy), SduiCollectionItemFrameViewModule (copy)
	return function(Record, CarouselIndex, Size)
		-- upvalues: TypedReactModule (upval), SduiCollectionItemFrameViewModule (upval), p1 (copy), ImpressionStamp (copy)
		return TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
			record = Record,
			node = p1[tostring(CarouselIndex)],
			size = Size,
			carouselIndex = CarouselIndex,
			impressionStamp = ImpressionStamp
		}), "item"
	end
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), CollectionCarouselModule (copy), TypedReactModule (copy), SduiCollectionItemFrameViewModule (copy), SduiNodeModule (copy), ScrollDetectorModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local ReactResult = CollectionCarouselModule.react()
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.nodes)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.impressionStamp)
	
	local function RenderRecord(Record, CarouselIndex, Size)
		-- upvalues: TypedReactModule (upval), SduiCollectionItemFrameViewModule (upval), UseViewModelModuleResultResult (copy), UseViewModelModuleResultResult1 (copy)
		return TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
			record = Record,
			node = UseViewModelModuleResultResult[tostring(CarouselIndex)],
			size = Size,
			carouselIndex = CarouselIndex,
			impressionStamp = UseViewModelModuleResultResult1
		}), "item"
	end
	
	local Elements = {}
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.children)
	
	if UseViewModelModuleResultResult2 then
		for i, Node in UseViewModelModuleResultResult2 do
			Elements[i] = TypedReactModule.createElement(SduiNodeModule, { node = Node })
		end
	end
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.header)
	Elements.CollectionCarousel = TypedReactModule.createElement(ReactResult, {
		viewModel = UseViewModelModuleResult(ViewModel.carousel),
		headerComponent = if UseViewModelModuleResultResult3 then TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult3 }) else nil,
		renderRecord = RenderRecord
	})
	Elements.ScrollDetector = TypedReactModule.createElement(ScrollDetectorModule, {
		scrollingFrameRef = UseViewModelModuleResult(ViewModel.scrollingFrameRef),
		sendScrollEvent = UseViewModelModuleResult(ViewModel.sendScrollEvent),
		onScrollStart = ViewModel.onScrollStart,
		onScrollSettled = ViewModel.onScrollSettled
	})
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.focusNavActions)
	Elements.FocusNavActions = if UseViewModelModuleResultResult4 then TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult4 }) else nil
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
end