local Parent = script:FindFirstAncestor("Components").Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Popover = FoundationModule.Popover
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local config = {
	["size-full-0 auto-y text-truncate-end text-align-x-left content-inverse-emphasis"] = true,
	["text-caption-medium"] = true,
	["text-body-small"] = false
}
local config1 = {
	["size-full-0 auto-y text-truncate-end text-align-x-left content-inverse-emphasis"] = true,
	["text-caption-medium"] = false,
	["text-body-small"] = true
}
local Callback2 = MemoByIdentityModule(function(p1)
	-- upvalues: PopoverSide (copy)
	local t = {}
	
	for _, Position in PopoverSide do
		t[Position] = { position = Position, offset = p1.Size.Size_200 }
	end
	return t
end)

local function paddingOf(Offset, Offset1, Offset2)
	return {
		top = UDim.new(0, Offset),
		bottom = UDim.new(0, Offset1),
		left = UDim.new(0, Offset2),
		right = UDim.new(0, Offset2)
	}
end

local Callback1 = MemoByIdentityModule(function(p2)
	-- upvalues: paddingOf (copy)
	return (paddingOf(p2.Size.Size_150, p2.Size.Size_200, p2.Size.Size_200))
end)
local Callback = MemoByIdentityModule(function(p2)
	-- upvalues: paddingOf (copy)
	return (paddingOf(p2.Size.Size_100, p2.Size.Size_150, p2.Size.Size_150))
end)

return function(p2)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), Callback1 (copy), Callback (copy), TypedReactModule (copy), Popover (copy), PopoverAlign (copy), Callback2 (copy), PopoverSide (copy), FoundationModule (copy), config (copy), config1 (copy)
	local ViewModel = p2.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.content)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.mode)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.contentWidth)
	local UseTokensResult = UseTokensFunction()
	local Text = UseViewModelModuleResultResult.text or ""
	local IsNotTextMatch = Text ~= ""
	local CallbackResult = if IsNotTextMatch then Callback1(UseTokensResult) else Callback(UseTokensResult)
	
	return TypedReactModule.createElement(Popover.Content, {
		hasArrow = true,
		selectionGroup = false,
		align = UseViewModelModuleResultResult.align or PopoverAlign.Start,
		side = Callback2(UseTokensResult)[UseViewModelModuleResultResult.side or PopoverSide.Right],
		radius = FoundationModule.Enums.Radius.Small,
		backgroundStyle = UseTokensResult.Inverse.Surface.Surface_0,
		onPressedOutside = if UseViewModelModuleResultResult1 == "pinned" then ViewModel.onClose else nil,
		ref = ViewModel.onTetheredRef
	}, {
		Body = TypedReactModule.createElement(FoundationModule.View, {
			tag = "col gap-xsmall auto-y",
			Size = UDim2.fromOffset(UseViewModelModuleResultResult2 + CallbackResult.left.Offset + CallbackResult.right.Offset, 0),
			padding = CallbackResult
		}, {
			Title = if UseViewModelModuleResultResult.title == "" then nil else TypedReactModule.createElement(FoundationModule.Text, {
				LayoutOrder = 1,
				Text = UseViewModelModuleResultResult.title,
				tag = if IsNotTextMatch then config else config1
			}),
			Text = if IsNotTextMatch then TypedReactModule.createElement(FoundationModule.Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-inverse-default",
				Text = Text
			}) else nil
		})
	})
end