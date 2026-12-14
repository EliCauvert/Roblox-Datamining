local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local DividerModule = require(Foundation.Components.Divider)
local NavigationBarActiveIndicatorModule = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTabModule = require(script.Parent.NavigationBarTab)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Width = require(Foundation.Utility.Responsive.BreakpointConfig).widths[require(Foundation.Enums.Breakpoint).Small]
local config = {
	isDocked = true,
	hasLabels = true,
	testId = "--foundation-navigation-bar"
}
local SizeConstraints = { false, false, false, false }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), DashModule (copy), ReactModule (copy), UseTokensModule (copy), NavigationBarActiveIndicatorModule (copy), NavigationBarTabModule (copy), WithCommonPropsModule (copy), SizeConstraints (copy), Width (copy), StateLayerAffordanceModule (copy), ViewModule (copy), DividerModule (copy)
	local WithDefaultsModuleResult1 = nil
	local Callback = nil
	local ActiveItemId = nil
	local OnActivated = nil
	local IsCapsule = nil
	local UseRefResult2 = nil
	local TabRefs = nil
	local CResult = ReactCompilerRuntimeModule.c(56)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(WithDefaultsModuleResult1.defaultActiveItemId or DashModule.get(WithDefaultsModuleResult1.items, { 1, "id" }))
	Callback = UseStateResult2
	local UseStateResult1 = if WithDefaultsModuleResult1.activeItemId == nil then UseStateResult else WithDefaultsModuleResult1.activeItemId
	ActiveItemId = UseStateResult1
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: Callback (ref), WithDefaultsModuleResult1 (ref)
		Callback(p2)
		
		if WithDefaultsModuleResult1.onActivated then
			WithDefaultsModuleResult1.onActivated(p2)
		end
	end, { WithDefaultsModuleResult1.onActivated })
	OnActivated = UseResult
	local UseTokensModuleResult = UseTokensModule()
	local NoIsDocked = not WithDefaultsModuleResult1.isDocked
	IsCapsule = NoIsDocked
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= true then
		CResultEntry = {}
		CResult[1] = true
		CResult[2] = CResultEntry
	end
	UseRefResult2 = ReactModule.useRef(CResultEntry)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult2 (ref), WithDefaultsModuleResult1 (ref), ReactModule (upval)
		local Current = UseRefResult2.current
		
		for _, item in WithDefaultsModuleResult1.items do
			if not Current[item.id] then
				Current[item.id] = ReactModule.createRef()
			end
		end
		return Current
	end, { WithDefaultsModuleResult1.items })
	TabRefs = UseMemoResult
	local SomeResult = DashModule.some(WithDefaultsModuleResult1.items, function(p2): boolean
		-- upvalues: ActiveItemId (ref)
		return p2.id == ActiveItemId
	end)
	local UseRefResult3 = if IsCapsule then UseRefResult1 else Ref or UseRefResult
	local Items = WithDefaultsModuleResult1.items
	local HasLabels = WithDefaultsModuleResult1.hasLabels
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--active-indicator"
	local HasLabels1 = WithDefaultsModuleResult.hasLabels
	local Items1 = WithDefaultsModuleResult.items
	local CResultEntry1 = CResult[11]
	
	if CResult[3] ~= HasLabels1 or CResult[4] ~= Items1 or CResult[5] ~= UseStateResult1 or CResult[6] ~= NoIsDocked or CResult[7] ~= UseMemoResult or CResult[8] ~= SomeResult or CResult[9] ~= UseRefResult3 or CResult[10] ~= Text then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(NavigationBarActiveIndicatorModule, {
			activeItemId = ActiveItemId,
			isVisible = SomeResult,
			isCapsule = IsCapsule,
			containerRef = UseRefResult3,
			tabRefs = TabRefs,
			items = Items,
			hasLabels = HasLabels,
			testId = Text
		})
		CResult[3] = HasLabels1
		CResult[4] = Items1
		CResult[5] = UseStateResult1
		CResult[6] = NoIsDocked
		CResult[7] = UseMemoResult
		CResult[8] = SomeResult
		CResult[9] = UseRefResult3
		CResult[10] = Text
		CResult[11] = CResultEntry1
	end
	local HasLabels2 = WithDefaultsModuleResult.hasLabels
	local Items2 = WithDefaultsModuleResult.items
	local TestId = WithDefaultsModuleResult.testId
	local CResultEntry11 = CResult[19]
	
	if CResult[12] ~= HasLabels2 or CResult[13] ~= Items2 or CResult[14] ~= TestId or CResult[15] ~= UseStateResult1 or CResult[16] ~= UseResult or CResult[17] ~= NoIsDocked or CResult[18] ~= UseMemoResult then
		local Items21 = WithDefaultsModuleResult1.items
		local HasLabels21 = WithDefaultsModuleResult.hasLabels
		local TestId1 = WithDefaultsModuleResult.testId
		local CResultEntry2: (any, any) -> any = CResult[26]
		
		if CResult[20] ~= HasLabels21 or CResult[21] ~= TestId1 or CResult[22] ~= UseStateResult1 or CResult[23] ~= UseResult or CResult[24] ~= NoIsDocked or CResult[25] ~= UseMemoResult then
			CResultEntry2 = function(Item, LayoutOrder)
				-- upvalues: ReactModule (upval), NavigationBarTabModule (upval), ActiveItemId (ref), WithDefaultsModuleResult1 (ref), IsCapsule (ref), OnActivated (ref), TabRefs (ref)
				return ReactModule.createElement(NavigationBarTabModule, {
					key = tostring(Item.id),
					item = Item,
					isActive = Item.id == ActiveItemId,
					hasLabel = WithDefaultsModuleResult1.hasLabels,
					isCapsule = IsCapsule,
					onActivated = OnActivated,
					LayoutOrder = LayoutOrder,
					ref = TabRefs[Item.id],
					testId = `{WithDefaultsModuleResult1.testId}--item-{Item.id}`
				})
			end
			
			CResult[20] = HasLabels21
			CResult[21] = TestId1
			CResult[22] = UseStateResult1
			CResult[23] = UseResult
			CResult[24] = NoIsDocked
			CResult[25] = UseMemoResult
			CResult[26] = CResultEntry2
		end
		CResultEntry11 = DashModule.map(Items21, CResultEntry2)
		CResult[12] = HasLabels2
		CResult[13] = Items2
		CResult[14] = TestId
		CResult[15] = UseStateResult1
		CResult[16] = UseResult
		CResult[17] = NoIsDocked
		CResult[18] = UseMemoResult
		CResult[19] = CResultEntry11
	end
	if IsCapsule then
		local CResultEntry3 = CResult[42]
		
		if CResult[40] ~= Ref or CResult[41] ~= WithDefaultsModuleResult then
			CResultEntry3 = WithCommonPropsModule(WithDefaultsModuleResult1, { tag = "size-full-0 auto-y margin-x-small", ref = Ref })
			CResult[40] = Ref
			CResult[41] = WithDefaultsModuleResult
			CResult[42] = CResultEntry3
		end
		local SizeConstraint = SizeConstraints[1]
		
		if SizeConstraint == false then
			SizeConstraint = { MaxSize = Vector2.new(Width, 1e999) }
			SizeConstraints[1] = SizeConstraint
		end
		local SizeConstraint1 = SizeConstraints[2]
		local SizeConstraint2 = SizeConstraints[3]
		
		if SizeConstraint1 == false then
			SizeConstraint1 = { affordance = StateLayerAffordanceModule.None }
			SizeConstraint2 = { Selectable = false }
			SizeConstraints[2] = SizeConstraint1
			SizeConstraints[3] = SizeConstraint2
		end
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--capsule"
		local CResultEntry6 = CResult[44]
		
		if CResult[43] ~= Text1 then
			CResultEntry6 = {
				tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100",
				sizeConstraint = SizeConstraint,
				onActivated = DashModule.noop,
				stateLayer = SizeConstraint1,
				selection = SizeConstraint2,
				testId = Text1
			}
			CResult[43] = Text1
			CResult[44] = CResultEntry6
		end
		local _UDim = UDim.new(0, UseTokensModuleResult.Size.Size_150)
		local CResultEntry7 = CResult[46]
		
		if CResult[45] ~= _UDim then
			CResultEntry7 = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = _UDim,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			CResult[45] = _UDim
			CResult[46] = CResultEntry7
		end
		local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--tabs"
		local CResultEntry8 = CResult[50]
		
		if CResult[47] ~= CResultEntry11 or CResult[48] ~= CResultEntry7 or CResult[49] ~= Text2 then
			CResultEntry8 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "size-full-0 auto-y",
				ZIndex = 2,
				layout = CResultEntry7,
				ref = UseRefResult1,
				testId = Text2
			}, CResultEntry11)
			CResult[47] = CResultEntry11
			CResult[48] = CResultEntry7
			CResult[49] = Text2
			CResult[50] = CResultEntry8
		end
		local _ = CResult[55]
		local Element1 = CResult[56]
		
		if CResult[51] ~= CResultEntry1 or CResult[52] ~= CResultEntry3 or CResult[53] ~= CResultEntry6 or CResult[54] ~= CResultEntry8 then
			local Element = ReactModule.createElement(ViewModule, CResultEntry6, { ActiveIndicator = CResultEntry1, Tabs = CResultEntry8 })
			Element1 = ReactModule.createElement(ViewModule, CResultEntry3, { Capsule = Element })
			CResult[51] = CResultEntry1
			CResult[52] = CResultEntry3
			CResult[53] = CResultEntry6
			CResult[54] = CResultEntry8
			CResult[55] = Element
			CResult[56] = Element1
		end
		return Element1
	else
		local NavigationBar = UseTokensModuleResult.Color.Common.NavigationBar
		local CResultEntry4 = CResult[28]
		local CResultEntry5 = CResult[29]
		
		if CResult[27] ~= true then
			CResultEntry4 = { affordance = StateLayerAffordanceModule.None }
			CResultEntry5 = { Selectable = false }
			CResult[27] = true
			CResult[28] = CResultEntry4
			CResult[29] = CResultEntry5
		end
		local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
			tag = "size-full-0 auto-y",
			backgroundStyle = NavigationBar,
			onActivated = DashModule.noop,
			stateLayer = CResultEntry4,
			selection = CResultEntry5,
			ref = Ref or UseRefResult
		})
		local Text3 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--divider"
		local CResultEntry9 = CResult[31]
		
		if CResult[30] ~= Text3 then
			CResultEntry9 = ReactCompilerRuntimeModule.jsx(DividerModule, { testId = Text3 })
			CResult[30] = Text3
			CResult[31] = CResultEntry9
		end
		local SizeConstraint = SizeConstraints[4]
		
		if SizeConstraint == false then
			SizeConstraint = { MaxSize = Vector2.new(Width, 1e999) }
			SizeConstraints[4] = SizeConstraint
		end
		local Text4 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--tabs"
		local JsxResult = CResult[34]
		
		if CResult[32] ~= CResultEntry11 or CResult[33] ~= Text4 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
				ZIndex = 2,
				sizeConstraint = SizeConstraint,
				testId = Text4
			}, CResultEntry11)
			CResult[32] = CResultEntry11
			CResult[33] = Text4
			CResult[34] = JsxResult
		end
		local Element = CResult[39]
		
		if CResult[35] ~= CResultEntry1 or CResult[36] ~= WithCommonPropsModuleResult or CResult[37] ~= CResultEntry9 or CResult[38] ~= JsxResult then
			Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, {
				ActiveIndicator = CResultEntry1,
				Divider = CResultEntry9,
				Tabs = JsxResult
			})
			CResult[35] = CResultEntry1
			CResult[36] = WithCommonPropsModuleResult
			CResult[37] = CResultEntry9
			CResult[38] = JsxResult
			CResult[39] = Element
		end
		return Element
	end
end))