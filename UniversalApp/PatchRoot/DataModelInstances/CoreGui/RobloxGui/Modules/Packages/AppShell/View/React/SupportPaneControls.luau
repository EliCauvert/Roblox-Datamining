local Parent = script:FindFirstAncestor("AppShell").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local IconName = FoundationModule.Enums.IconName
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens

local function controlButton(Icon, LayoutOrder, TestId, OnActivated)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "col align-x-center align-y-center auto-xy radius-circle bg-over-media-0",
		LayoutOrder = LayoutOrder
	}, {
		Button = TypedReactModule.createElement(FoundationModule.IconButton, {
			isCircular = true,
			icon = Icon,
			size = FoundationModule.Enums.IconSize.Medium,
			variant = FoundationModule.Enums.ButtonVariant.Utility,
			onActivated = OnActivated,
			testId = TestId
		})
	})
end

local function CollapseControl(p1)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy)
	local Shell = p1.shell
	local Small = UseTokensFunction().Padding.Small
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y margin-x-medium padding-y-small",
		ZIndex = 100,
		testId = "support-pane-collapse-controls"
	}, {
		Row = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row align-y-center align-x-right size-full-1200",
			padding = TypedReactModule.useMemo(function()
				-- upvalues: Small (copy)
				return { right = UDim.new(0, -Small) }
			end, { Small })
		}, {
			CollapseButton = TypedReactModule.createElement(FoundationModule.IconButton, {
				testId = "support-pane-collapse-button",
				icon = IconName.RectangleRightPaneChevronRight,
				size = FoundationModule.Enums.InputSize.Medium,
				variant = FoundationModule.Enums.ButtonVariant.Utility,
				onActivated = function()
					-- upvalues: Shell (copy)
					Shell.layoutMode.toggleSupportPaneMode("collapsed")
				end
			})
		})
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), CollapseControl (copy), FoundationModule (copy), controlButton (copy), IconName (copy)
	local Shell = p1.layout.shell
	local UseSignalStateResult = SignalsReactModule.useSignalState(Shell.supportPaneControls)
	local CanBack = UseSignalStateResult.canBack or (UseSignalStateResult.canExpand or UseSignalStateResult.canClose)
	
	return if CanBack or UseSignalStateResult.canCollapse then TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Collapse = if UseSignalStateResult.canCollapse then TypedReactModule.createElement(CollapseControl, { shell = Shell }) else nil,
		Controls = if CanBack then TypedReactModule.createElement(FoundationModule.View, {
			ZIndex = 100,
			testId = "support-pane-controls",
			tag = if UseSignalStateResult.canBack then "row align-y-center size-full-0 auto-y padding-medium flex-between" else "row align-y-center size-full-0 auto-y padding-medium align-x-right"
		}, {
			BackButton = if UseSignalStateResult.canBack then controlButton(IconName.ChevronLargeLeft, 1, "support-pane-back-button", function()
				-- upvalues: Shell (copy)
				Shell.splitPaneTelemetry.logPaneControlPressed("back")
				Shell.commands.goBack({ region = "support" })
			end) else nil,
			RightControls = TypedReactModule.createElement(FoundationModule.View, {
				tag = "row align-y-center gap-small auto-xy",
				LayoutOrder = 2
			}, {
				ExpandButton = if UseSignalStateResult.canExpand then controlButton(if UseSignalStateResult.isExpanded then IconName.TwoArrowsToCenter else IconName.TwoArrowsFromCenter, 1, "support-pane-expand-button", function()
					-- upvalues: Shell (copy)
					Shell.splitPaneTelemetry.logPaneControlPressed("expand")
					Shell.layoutMode.toggleSupportPaneMode("expanded")
				end) else nil,
				CloseButton = if UseSignalStateResult.canClose then controlButton(IconName.X, 2, "support-pane-close-button", function()
					-- upvalues: Shell (copy)
					Shell.splitPaneTelemetry.logPaneControlPressed("close")
					Shell.commands.close({ region = "support" })
				end) else nil
			})
		}) else nil
	}) else nil
end)