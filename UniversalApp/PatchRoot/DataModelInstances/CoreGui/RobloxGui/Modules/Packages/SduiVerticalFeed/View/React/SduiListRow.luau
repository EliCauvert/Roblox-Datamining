local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FoundationModule = require(Parent.Foundation)
local BackToTopButtonModule = require(Parent.SduiVerticalFeed.Components.BackToTopButton)
local SduiEntryFrameModule = require(Parent.SduiPage.View.React.SduiEntryFrame)
local SduiMapperRowModule = require(Parent.SduiPage.List.View.React.SduiMapperRow)
local Row = {}

return function(p1)
	-- upvalues: TypedReactModule (copy), BackToTopButtonModule (copy), FoundationModule (copy), SduiEntryFrameModule (copy), Row (copy), SduiMapperRowModule (copy)
	local View = p1.item.view
	local Kind = p1.item.kind
	
	return if View.kind == "backToTop" then TypedReactModule.createElement(BackToTopButtonModule.react(), { viewModel = View.backToTop }) elseif View.kind == "bottomSpacer" then TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.new(1, 0, 0, View.height) }) elseif View.kind == "mapperRow" then if Kind == nil or Kind == "sduiFeedRow" then TypedReactModule.createElement(SduiEntryFrameModule, { row = Row }) else TypedReactModule.createElement(SduiMapperRowModule, {
		componentType = View.componentType,
		kind = Kind,
		viewModel = View.row.viewModel,
		band = View.row.band,
		impressionStamp = View.impressionStamp,
		impressionIndex = View.impressionIndex,
		isListRow = View.isListRow,
		selectionBehaviorLeft = View.selectionBehaviorLeft,
		selectionBehaviorRight = View.selectionBehaviorRight
	}) else TypedReactModule.createElement(SduiEntryFrameModule, { row = View })
end