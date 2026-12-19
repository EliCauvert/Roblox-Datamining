local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local HostScopeModule = require(Parent.Host.HostScope)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local CursorType = FoundationModule.Enums.CursorType
local StateLayer = { mode = FoundationModule.Enums.StateLayerMode.Inverse }
local config = { Selectable = true }
local SduiSharedContentDualActionChipSelection = HostScopeModule.declare("SduiSharedContent.dualActionChipSelection", function()
	-- upvalues: MemoByIdentityModule (copy)
	return MemoByIdentityModule(function(SelectionImageObject)
		return {
			Selectable = true,
			SelectionImageObject = SelectionImageObject
		}
	end)
end)

local function doNothing() end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), CursorType (copy), SduiSharedContentDualActionChipSelection (copy), config (copy), TypedReactModule (copy), FoundationModule (copy), StateLayer (copy), doNothing (copy)
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor(CursorType.SmallPill)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	if p1.leadingIconName or p1.trailingIconName then
		local TestId = p1.testId
		local Config = if UseCursorResult == nil then config else SduiSharedContentDualActionChipSelection.get()(UseCursorResult)
		
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-0-800 auto-x radius-circle align-y-center",
			stateLayer = StateLayer,
			backgroundStyle = UseTokensResult.Color.ActionStandard.Background,
			LayoutOrder = p1.layoutOrder,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			testId = TestId
		}, {
			LeftActionButton = if p1.leadingIconName then TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY,
				selection = Config,
				onActivated = p1.leadingOnActivated or doNothing
			}, {
				UICorner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, UseTokensResult.Radius.Large) }),
				Content = TypedReactModule.createElement(FoundationModule.View, {
					tag = "row fill auto-xy size-full-800 align-y-center padding-left-medium padding-right-small gap-small",
					testId = if TestId then `{TestId}-leading` else nil
				}, {
					Icon = TypedReactModule.createElement(FoundationModule.Icon, {
						LayoutOrder = 1,
						name = p1.leadingIconName,
						variant = p1.leadingIconVariant,
						size = FoundationModule.Enums.IconSize.Small
					}),
					Text = if p1.text and p1.text ~= "" then TypedReactModule.createElement(FoundationModule.Text, {
						LayoutOrder = 2,
						tag = "auto-x size-0-full shrink text-label-medium text-truncate-end",
						Text = p1.text,
						textStyle = UseTokensResult.Color.ActionStandard.Foreground
					}) else nil
				})
			}) else nil,
			Divider = if p1.leadingIconName and p1.trailingIconName then TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 2,
				tag = "bg-shift-200",
				Size = UDim2.new(0, 1, 0, 16)
			}) else nil,
			RightActionButton = if p1.trailingIconName then TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 4,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY,
				selection = Config,
				onActivated = p1.trailingOnActivated or doNothing
			}, {
				UICorner = TypedReactModule.createElement("UICorner", {
					CornerRadius = UDim.new(0, UseTokensResult.Radius.Circle)
				}),
				Content = TypedReactModule.createElement(FoundationModule.View, {
					tag = "row fill auto-xy align-y-center align-x-center size-full-800 padding-right-medium padding-left-small",
					testId = if TestId then `{TestId}-trailing` else nil
				}, {
					Icon = TypedReactModule.createElement(FoundationModule.Icon, {
						LayoutOrder = 1,
						name = p1.trailingIconName,
						variant = p1.trailingIconVariant,
						size = FoundationModule.Enums.IconSize.Small
					})
				})
			}) else nil
		})
	else
		return nil
	end
end)