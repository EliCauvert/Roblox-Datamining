-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local DividerModule = require(Foundation.Components.Divider)
local NavigationBarActiveIndicatorModule = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTabModule = require(script.Parent.NavigationBarTab)
local OrientationModule = require(Foundation.Enums.Orientation)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseNavigationBarVariantsModule = require(script.Parent.useNavigationBarVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	isDocked = true,
	hasLabels = true,
	testId = "--foundation-navigation-bar",
	orientation = OrientationModule.Horizontal
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), ReactModule (copy), DashModule (copy), UseTokensModule (copy), UseNavigationBarVariantsModule (copy), OrientationModule (copy), NavigationBarActiveIndicatorModule (copy), NavigationBarTabModule (copy), ViewModule (copy), StateLayerAffordanceModule (copy), WithCommonPropsModule (copy), DividerModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseStateResult, UseStateResult2 = ReactModule.useState(WithDefaultsModuleResult.defaultActiveItemId or DashModule.get(WithDefaultsModuleResult.items, { 1, "id" }))
	local UseStateResult1 = if WithDefaultsModuleResult.activeItemId == nil then UseStateResult else WithDefaultsModuleResult.activeItemId
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), WithDefaultsModuleResult (copy)
		UseStateResult2(p2)
		
		if WithDefaultsModuleResult.onActivated then
			WithDefaultsModuleResult.onActivated(p2)
		end
	end, { WithDefaultsModuleResult.onActivated })
	local UseTokensModuleResult = UseTokensModule()
	local Size200: number = UseTokensModuleResult.Size.Size_200
	local Orientation = WithDefaultsModuleResult.orientation
	local UseNavigationBarVariantsModuleResult = UseNavigationBarVariantsModule(UseTokensModuleResult, Orientation, WithDefaultsModuleResult.isDocked, WithDefaultsModuleResult.hasLabels)
	local IsOrientationMatch = Orientation == OrientationModule.Vertical
	local NoIsDocked: boolean = not WithDefaultsModuleResult.isDocked or IsOrientationMatch
	local NoIsOrientationMatch: boolean = WithDefaultsModuleResult.hasLabels and not IsOrientationMatch
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef({})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult2 (copy), WithDefaultsModuleResult (copy), ReactModule (upval)
		local Current = UseRefResult2.current
		
		for _, Item in WithDefaultsModuleResult.items do
			if not Current[Item.id] then
				Current[Item.id] = ReactModule.createRef()
			end
		end
		return Current
	end, { WithDefaultsModuleResult.items })
	local SomeResult = DashModule.some(WithDefaultsModuleResult.items, function(p2): boolean
		-- upvalues: UseStateResult1 (copy)
		return p2.id == UseStateResult1
	end)
	local Element = ReactModule.createElement(NavigationBarActiveIndicatorModule, {
		activeItemId = UseStateResult1,
		isVisible = SomeResult,
		isCapsule = NoIsDocked,
		orientation = Orientation,
		containerRef = if NoIsDocked then UseRefResult1 else Ref or UseRefResult,
		tabRefs = UseMemoResult,
		items = WithDefaultsModuleResult.items,
		hasLabels = NoIsOrientationMatch,
		testId = `{WithDefaultsModuleResult.testId}--active-indicator`
	})
	local MapResult = DashModule.map(WithDefaultsModuleResult.items, function(Item, LayoutOrder)
		-- upvalues: ReactModule (upval), NavigationBarTabModule (upval), UseStateResult1 (copy), NoIsOrientationMatch (copy), NoIsDocked (copy), Orientation (copy), UseResult (copy), UseMemoResult (copy), WithDefaultsModuleResult (copy)
		return ReactModule.createElement(NavigationBarTabModule, {
			key = tostring(Item.id),
			item = Item,
			isActive = Item.id == UseStateResult1,
			hasLabel = NoIsOrientationMatch,
			isCapsule = NoIsDocked,
			orientation = Orientation,
			onActivated = UseResult,
			LayoutOrder = LayoutOrder,
			ref = UseMemoResult[Item.id],
			testId = `{WithDefaultsModuleResult.testId}--item-{Item.id}`
		})
	end)
	
	if NoIsDocked then
		local CountItems = #WithDefaultsModuleResult.items
		local NewCountItems = CountItems * (UseTokensModuleResult.Size.Size_2400 - 2 * Size200) + math.max(CountItems - 1, 0) * UseTokensModuleResult.Size.Size_150 + UseTokensModuleResult.Padding.Medium * 2
		
		return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseNavigationBarVariantsModuleResult.container.tag,
			ref = Ref
		}), {
			[Orientation] = ReactModule.createElement(ViewModule, {
				tag = UseNavigationBarVariantsModuleResult.capsule.tag,
				sizeConstraint = if IsOrientationMatch then nil else { MaxSize = Vector2.new(NewCountItems, math.huge) },
				onActivated = DashModule.noop,
				stateLayer = { affordance = StateLayerAffordanceModule.None },
				selection = { Selectable = false },
				testId = `{WithDefaultsModuleResult.testId}--capsule`
			}, {
				ActiveIndicator = Element,
				Tabs = ReactModule.createElement(ViewModule, {
					ZIndex = 2,
					tag = UseNavigationBarVariantsModuleResult.tabs.tag,
					layout = UseNavigationBarVariantsModuleResult.tabs.layout,
					ref = UseRefResult1,
					testId = `{WithDefaultsModuleResult.testId}--tabs`
				}, MapResult)
			})
		})
	else
		return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseNavigationBarVariantsModuleResult.container.tag,
			backgroundStyle = UseNavigationBarVariantsModuleResult.container.backgroundStyle,
			onActivated = DashModule.noop,
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			selection = { Selectable = false },
			ref = Ref or UseRefResult
		}), {
			ActiveIndicator = Element,
			Divider = ReactModule.createElement(DividerModule, { testId = `{WithDefaultsModuleResult.testId}--divider` }),
			Tabs = ReactModule.createElement(ViewModule, {
				ZIndex = 2,
				tag = UseNavigationBarVariantsModuleResult.tabs.tag,
				sizeConstraint = UseNavigationBarVariantsModuleResult.tabs.sizeConstraint,
				testId = `{WithDefaultsModuleResult.testId}--tabs`
			}, MapResult)
		})
	end
end))