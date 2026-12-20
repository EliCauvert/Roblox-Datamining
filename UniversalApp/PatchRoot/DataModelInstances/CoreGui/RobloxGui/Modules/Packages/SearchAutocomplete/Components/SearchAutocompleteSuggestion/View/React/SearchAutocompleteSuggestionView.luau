local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseTextModule = require(Parent.Localization.View.React.useText)
local IconName = FoundationModule.Enums.IconName
local Callback = MemoByIdentityModule(function(SelectionImageObject)
	return {
		Selectable = true,
		SelectionImageObject = SelectionImageObject
	}
end)
local config = { Selectable = true }

return function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy), Callback (copy), config (copy), IconName (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local FeatureGameBadgesLabelExperience = UseTextModule("Feature.GameBadges.Label.Experience")
	local IsIsRich = p1.isRich == true
	local v1 = (p1.layoutOrder or 1) > 1
	local Size1600 = if IsIsRich then UseTokensResult.Size.Size_1600 else UseTokensResult.Size.Size_1400
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor({ radius = UDim.new(0, UseTokensResult.Radius.Medium) })
	local OnActivatedFunction = p1.onActivated
	
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = "--sdui-autocomplete-suggestion",
		tag = "col auto-y",
		LayoutOrder = p1.layoutOrder,
		Size = UDim2.new(1, 0, 0, Size1600),
		selection = if UseCursorResult then Callback(UseCursorResult) else config,
		onActivated = function()
			-- upvalues: OnActivatedFunction (copy)
			if OnActivatedFunction ~= nil then
				OnActivatedFunction()
			end
		end
	}, {
		Divider = if v1 then TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 1,
			testId = "--sdui-autocomplete-divider",
			Size = UDim2.new(1, 0, 0, UseTokensResult.Stroke.Standard),
			backgroundStyle = UseTokensResult.Color.Stroke.Default
		}) else nil,
		Container = TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			testId = "--sdui-autocomplete-container",
			tag = "row align-y-center gap-medium auto-y",
			Size = UDim2.new(1, 0, 0, Size1600)
		}, {
			SearchIcon = TypedReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 1,
				testId = "--sdui-autocomplete-search-icon",
				name = IconName.MagnifyingGlass,
				size = UseTokensResult.Size.Size_600
			}),
			Content = TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 2, tag = "col fill auto-y gap-xsmall" }, {
				Title = TypedReactModule.createElement(FoundationModule.Text, {
					LayoutOrder = 1,
					TextWrapped = true,
					testId = "--sdui-autocomplete-title",
					tag = "auto-y size-full-0 text-align-x-left text-body-large content-emphasis",
					Text = p1.title
				}),
				Category = if IsIsRich then TypedReactModule.createElement(FoundationModule.Text, {
					LayoutOrder = 2,
					TextWrapped = true,
					testId = "--sdui-autocomplete-category",
					tag = "auto-y size-full-0 text-align-x-left text-body-small content-muted",
					Text = FeatureGameBadgesLabelExperience
				}) else nil
			}),
			RichIcon = if IsIsRich and p1.richIcon ~= nil then TypedReactModule.createElement(FoundationModule.Image, {
				LayoutOrder = 3,
				testId = "--sdui-autocomplete-rich-icon-container",
				Image = p1.richIcon,
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_900, UseTokensResult.Size.Size_900),
				cornerRadius = UDim.new(0, UseTokensResult.Radius.Small)
			}) else nil
		})
	})
end