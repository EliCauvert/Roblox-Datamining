local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReframePanelViewModule = require(MomentsCreation.Components.Reframe.ReframePanelView)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local UseReframePanelViewModelModule = require(MomentsCreation.Components.Reframe.useReframePanelViewModel)
local View = FoundationModule.View

return function(p1)
	-- upvalues: UseReframePanelViewModelModule (copy), ReactModule (copy), View (copy), ReframePanelViewModule (copy)
	return ReactModule.createElement(View, {
		testId = "moments-reframe-panel-container",
		LayoutOrder = p1.layoutOrder,
		Size = if p1.placement == "Beside" then UDim2.new(0, 384, 1, 0) else UDim2.fromScale(1, 0.4)
	}, {
		Panel = ReactModule.createElement(ReframePanelViewModule, (UseReframePanelViewModelModule(p1.controller)))
	})
end