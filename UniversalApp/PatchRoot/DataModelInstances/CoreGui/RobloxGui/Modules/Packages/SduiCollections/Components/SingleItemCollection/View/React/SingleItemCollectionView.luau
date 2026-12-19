local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.SingleItemCollection
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiCollectionItemFrameViewModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local config = {
	None = Enum.AutomaticSize.None,
	X = Enum.AutomaticSize.X,
	Y = Enum.AutomaticSize.Y,
	XY = Enum.AutomaticSize.XY
}
local _UDim2 = UDim2.new(1, 0, 0, 0)

local function noInstanceReport(_) end

local function _(AutomaticSize)
	-- upvalues: noInstanceReport (copy)
	return {
		index = 1,
		automaticSize = AutomaticSize,
		ref = noInstanceReport
	}
end

local Frozen = table.freeze({
	[Enum.AutomaticSize.None] = {
		index = 1,
		automaticSize = Enum.AutomaticSize.None,
		ref = noInstanceReport
	},
	[Enum.AutomaticSize.X] = {
		index = 1,
		automaticSize = Enum.AutomaticSize.X,
		ref = noInstanceReport
	},
	[Enum.AutomaticSize.Y] = {
		index = 1,
		automaticSize = Enum.AutomaticSize.Y,
		ref = noInstanceReport
	},
	[Enum.AutomaticSize.XY] = {
		index = 1,
		automaticSize = Enum.AutomaticSize.XY,
		ref = noInstanceReport
	}
})

return function(p1)
	-- upvalues: UseViewModelModule (copy), config (copy), TypedReactModule (copy), SduiCollectionItemFrameViewModule (copy), Frozen (copy), _UDim2 (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.itemNode)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.inputs)
	local AutomaticSize = UseViewModelModuleResultResult1.automaticSize
	
	return TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
		record = Frozen[if AutomaticSize == nil or config[AutomaticSize] == nil then Enum.AutomaticSize.Y else config[AutomaticSize]],
		node = UseViewModelModuleResultResult,
		size = UseViewModelModuleResultResult1.size or _UDim2,
		layoutOrder = UseViewModelModuleResultResult1.layoutOrder,
		anchorPoint = UseViewModelModuleResultResult1.anchorPoint,
		position = UseViewModelModuleResultResult1.position,
		impressionStamp = UseViewModelModuleResult(ViewModel.impressionStamp)
	})
end