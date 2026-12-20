local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local VerticalListWithImpressions = Components.VerticalListWithImpressions
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local ImpressionItemFramesModule = require(VerticalListWithImpressions.View.React.ImpressionItemFrames)

local function _(Children)
	return { children = Children }
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), ImpressionItemFramesModule (copy), SduiNodeModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local Element = TypedReactModule.createElement(ImpressionItemFramesModule, {
		rows = UseViewModelModuleResult(ViewModel.rows),
		impressionStamp = UseViewModelModuleResult(ViewModel.impressionStamp)
	})
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.viewNode)
	
	return if UseViewModelModuleResultResult == nil then TypedReactModule.createElement(FoundationModule.View, {
		tag = "col size-full-0 auto-y",
		ref = UseViewModelModuleResult(ViewModel.containerRef),
		LayoutOrder = UseViewModelModuleResult(ViewModel.layoutOrder)
	}, Element) else TypedReactModule.createElement(SduiNodeModule, {
		node = UseViewModelModuleResultResult,
		props = { children = Element }
	})
end