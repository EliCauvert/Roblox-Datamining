local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.VirtualGameItemText
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local ReactResult = require(Parent.Tooltip.Components.Tooltip).react()
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy), ReactResult (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.content)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.ownedCountTooltip)
	local Title = UseViewModelModuleResultResult.title
	local Price = UseViewModelModuleResultResult.price
	local BasePrice = UseViewModelModuleResultResult.basePrice
	local OwnedCount = UseViewModelModuleResultResult.ownedCount
	local Element = if Title == nil then nil else TypedReactModule.createElement(FoundationModule.Text, {
		LayoutOrder = 1,
		TextWrapped = true,
		Text = Title.text,
		TextTruncate = Enum.TextTruncate.AtEnd,
		fontStyle = Title.fontStyle,
		Size = UDim2.new(1, 0, 0, Title.height),
		tag = Title.tag
	})
	local Element1 = if Price == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 1, tag = Price.rowTag }, {
		RobuxIcon = if Price.iconSize == nil then nil else TypedReactModule.createElement(FoundationModule.Icon, {
			LayoutOrder = 1,
			name = IconName.Robux,
			size = Price.iconSize,
			style = Price.iconStyle
		}),
		Price = TypedReactModule.createElement(FoundationModule.Text, { LayoutOrder = 2, Text = Price.text, tag = Price.tag })
	})
	local Element2 = if BasePrice == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 2, tag = BasePrice.tag }, {
		Content = TypedReactModule.createElement(FoundationModule.View, { tag = BasePrice.contentTag }, {
			RobuxIcon = TypedReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 1,
				name = IconName.Robux,
				size = BasePrice.iconSize,
				style = BasePrice.iconStyle
			}),
			Price = TypedReactModule.createElement(FoundationModule.Text, {
				LayoutOrder = 2,
				Text = BasePrice.text,
				tag = BasePrice.textTag
			})
		}),
		Strikethrough = TypedReactModule.createElement(FoundationModule.View, {
			ZIndex = 2,
			tag = BasePrice.strikethroughTag,
			Size = UDim2.new(1, 0, 0, 1)
		})
	})
	local Element3 = if OwnedCount == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 3, tag = OwnedCount.tag }, {
		Dot = if OwnedCount.separatorText == nil then nil else TypedReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 1,
			Text = OwnedCount.separatorText,
			tag = OwnedCount.separatorTag
		}),
		Label = TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			tag = "auto-xy",
			onActivated = ViewModel.onOwnedCountActivated,
			ref = ViewModel.onOwnedCountAnchorRef
		}, {
			Text = TypedReactModule.createElement(FoundationModule.Text, { Text = OwnedCount.text, tag = OwnedCount.textTag }),
			Tooltip = if UseViewModelModuleResultResult1 == nil then nil else TypedReactModule.createElement(ReactResult, { viewModel = UseViewModelModuleResultResult1 })
		})
	})
	
	return TypedReactModule.createElement(FoundationModule.View, {
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder,
		tag = UseViewModelModuleResultResult.tag
	}, {
		Title = Element,
		PriceRow = if UseViewModelModuleResultResult.priceRowTag == nil then nil else TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			tag = UseViewModelModuleResultResult.priceRowTag
		}, {
			CurrentPrice = Element1,
			BasePrice = Element2,
			OwnedCount = Element3
		})
	})
end