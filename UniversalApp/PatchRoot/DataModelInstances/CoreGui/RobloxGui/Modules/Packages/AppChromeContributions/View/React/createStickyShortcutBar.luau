local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UseTextModule = require(Parent.Localization.View.React.useText)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local EasingStyle = { 0.2, 0, 0, 1 }
local Selection = { Selectable = false }
local Shortcut = {}

local function keyList(Item)
	local List = {}
	
	for _, keyCode in Item.keyCodes do
		table.insert(List, { keyCode = keyCode })
	end
	return List
end

local function ItemView(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), Selection (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "auto-xy",
		LayoutOrder = p1.layoutOrder,
		selection = Selection,
		onActivated = function()
			-- upvalues: p1 (copy)
			p1.press(p1.item)
		end,
		testId = `ShortcutBarItem_{p1.item.event}`
	}, p1.children)
end

local function ShortcutItem(p1)
	-- upvalues: UseTextModule (copy), TypedReactModule (copy), ItemView (copy), FoundationModule (copy), keyList (copy)
	return TypedReactModule.createElement(ItemView, {
		item = p1.item,
		press = p1.press,
		layoutOrder = p1.layoutOrder
	}, {
		Shortcut = TypedReactModule.createElement(FoundationModule.Shortcut, {
			shortcut = keyList(p1.item),
			keybinding = UseTextModule(p1.item.labelKey)
		})
	})
end

local function HoldItem(p1)
	-- upvalues: UseTokensFunction (copy), UseTextModule (copy), SignalsReactModule (copy), ReactOtterModule (copy), TypedReactModule (copy), SignalsModule (copy), EasingStyle (copy), ItemView (copy), FoundationModule (copy), keyList (copy), Shortcut (copy)
	local UseTokensResult = UseTokensFunction()
	local UseTextModuleResult = UseTextModule(p1.item.labelKey)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.progress)
	local Size800 = UseTokensResult.Size.Size_800
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local MapResult = UseAnimatedBindingResult:map(function(p2: number): number
		return p2 * -0.19999999999999996 + 1
	end)
	local MapResult1 = UseAnimatedBindingResult:map(function(p2: number): number
		return (p2 * -0.19999999999999996 + 1) * (p2 * 0.1499999999999999 + 1)
	end)
	TypedReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), p1 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), EasingStyle (upval)
		local v1 = false
		
		return SignalsModule.createEffect(function(p2)
			-- upvalues: p1 (upval), v1 (ref), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), EasingStyle (upval)
			local IsProgressResultAbove = p1.progress(p2) > 0
			
			if IsProgressResultAbove ~= v1 then
				v1 = IsProgressResultAbove
				UseAnimatedBindingResult2(ReactOtterModule.ease(if IsProgressResultAbove then 1 else 0, {
					duration = if IsProgressResultAbove then 0.3 else 0.2,
					easingStyle = EasingStyle
				}))
				
				return
			end
		end)
	end, { p1.progress, UseAnimatedBindingResult2 })
	
	return TypedReactModule.createElement(ItemView, {
		item = p1.item,
		press = p1.press,
		layoutOrder = p1.layoutOrder
	}, {
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, UseTokensResult.Gap.XSmall)
		}),
		Ring = TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(Size800, Size800),
			testId = `ShortcutBarRing_{p1.item.event}`
		}, {
			RingFrame = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(1, 1)
			}, {
				RingScale = TypedReactModule.createElement("UIScale", { Scale = MapResult1 }),
				Progress = TypedReactModule.createElement(FoundationModule.Progress, {
					testId = `ShortcutBarProgress_{p1.item.event}`,
					shape = FoundationModule.Enums.ProgressShape.Circle,
					size = FoundationModule.Enums.ProgressSize.Medium,
					value = UseSignalBindingResult:map(function(p2: number): number
						return p2 * 100
					end)
				})
			}),
			IconFrame = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(1, 1)
			}, {
				IconScale = TypedReactModule.createElement("UIScale", { Scale = MapResult }),
				Keys = TypedReactModule.createElement(FoundationModule.Shortcut, {
					tag = "anchor-center-center position-center-center",
					shortcut = keyList(p1.item)
				})
			})
		}),
		Keybinding = TypedReactModule.createElement(FoundationModule.Shortcut, {
			LayoutOrder = 2,
			shortcut = Shortcut,
			keybinding = UseTextModuleResult
		})
	})
end

local function Item(p1)
	-- upvalues: TypedReactModule (copy), HoldItem (copy), ShortcutItem (copy)
	local HoldProgressResult = p1.holdProgress(p1.item.event)
	
	return if HoldProgressResult then TypedReactModule.createElement(HoldItem, {
		item = p1.item,
		press = p1.press,
		layoutOrder = p1.layoutOrder,
		progress = HoldProgressResult
	}) else TypedReactModule.createElement(ShortcutItem, {
		item = p1.item,
		press = p1.press,
		layoutOrder = p1.layoutOrder
	})
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), SignalsReactModule (copy), TypedReactModule (copy), Item (copy), FoundationModule (copy)
	return TypedReactModule.memo(function(_)
		-- upvalues: UseTokensFunction (upval), SignalsReactModule (upval), p1 (copy), TypedReactModule (upval), Item (upval), FoundationModule (upval)
		local UseTokensResult = UseTokensFunction()
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.items)
		local config = {
			Layout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, UseTokensResult.Gap.Large)
			})
		}
		
		for LayoutOrder, Item1 in UseSignalStateResult.right do
			config[`Item_{Item1.event}`] = TypedReactModule.createElement(Item, {
				item = Item1,
				press = p1.press,
				layoutOrder = LayoutOrder,
				holdProgress = p1.holdProgress
			})
		end
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = "bg-surface-0",
			testId = "StickyShortcutBar",
			Size = UDim2.fromScale(1, 1)
		}, {
			Divider = TypedReactModule.createElement(FoundationModule.Divider, {}),
			Padding = TypedReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, UseTokensResult.Size.Size_800),
				PaddingRight = UDim.new(0, UseTokensResult.Size.Size_800),
				PaddingTop = UDim.new(0, UseTokensResult.Padding.XSmall),
				PaddingBottom = UDim.new(0, UseTokensResult.Padding.XSmall)
			}),
			Left = if UseSignalStateResult.back then TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0, 0.5),
				AutomaticSize = Enum.AutomaticSize.X,
				Position = UDim2.fromScale(0, 0.5),
				Size = UDim2.fromScale(0, 1)
			}, {
				Layout = TypedReactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center
				}),
				Back = TypedReactModule.createElement(Item, {
					layoutOrder = 1,
					item = UseSignalStateResult.back,
					press = p1.press,
					holdProgress = p1.holdProgress
				})
			}) else nil,
			Right = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0.5),
				AutomaticSize = Enum.AutomaticSize.X,
				Position = UDim2.fromScale(1, 0.5),
				Size = UDim2.fromScale(0, 1)
			}, config)
		})
	end)
end