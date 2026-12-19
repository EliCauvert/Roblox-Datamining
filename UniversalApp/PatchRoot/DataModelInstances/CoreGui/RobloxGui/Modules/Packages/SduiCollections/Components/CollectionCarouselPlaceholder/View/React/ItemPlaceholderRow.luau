local Parent = script:FindFirstAncestor("SduiCollections").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local t = {}
local Callback = MemoByIdentityModule(function(TransparencyBinding)
	return { transparencyBinding = TransparencyBinding }
end)

local function itemGapOf(p1): UDim
	return UDim.new(0, if p1 then p1.gutter else 0)
end

local function itemWrapperSizeOf(p1): UDim2
	return if p1 then UDim2.fromOffset(p1.itemSize.X, p1.itemSize.Y) else UDim2.new()
end

local function peekItemVisibleOf(p1)
	return p1 ~= nil and p1.isPeekItemVisible
end

local function rowSizeOf(p1): UDim2
	return UDim2.new(1, 0, 0, if p1 then p1.itemSize.Y else 0)
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), itemGapOf (copy), Callback (copy), t (copy), itemWrapperSizeOf (copy), peekItemVisibleOf (copy), SduiNodeModule (copy), rowSizeOf (copy)
	local config = {
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = p1.layout:map(itemGapOf)
		})
	}
	local NewItemsPerRow = p1.itemsPerRow + 1
	local CallbackResult = if p1.transparencyBinding then Callback(p1.transparencyBinding) else t
	for i = 1, NewItemsPerRow do
		config[`Item{i}`] = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = i,
			Size = p1.layout:map(itemWrapperSizeOf),
			Visible = if i == NewItemsPerRow then p1.layout:map(peekItemVisibleOf) else nil
		}, {
			ItemPlaceholder = TypedReactModule.createElement(SduiNodeModule, { node = p1.itemPlaceholderNode, props = CallbackResult })
		})
	end
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = p1.layoutOrder,
		Size = p1.layout:map(rowSizeOf)
	}, config)
end)