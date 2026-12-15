local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local BadgeModule = require(Foundation.Components.Badge)
local _ = require(Foundation.Enums.CardHeaderSize)
local ClampedTextModule = require(script.Parent.ClampedText)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local InputSizeModule = require(Foundation.Enums.InputSize)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetSharedVariantsModule = require(Foundation.Components.Button.getSharedVariants)
local UseCardHeaderVariantsModule = require(script.Parent.Parent.useCardHeaderVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1)
	-- upvalues: UseTokensModule (copy), UseCardHeaderVariantsModule (copy), FlagsModule (copy), ReactModule (copy), ViewModule (copy), BadgeModule (copy), TextModule (copy), IconModule (copy), ClampedTextModule (copy), GetSharedVariantsModule (copy), InputSizeModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Badge = p1.badge
	local HasTitle: boolean = p1.eyebrow ~= nil and p1.title ~= nil
	local UseCardHeaderVariantsModuleResult = UseCardHeaderVariantsModule(UseTokensModuleResult, p1.headerSize, not HasTitle and (p1.description == nil and Badge == nil), p1.fillTitle or p1.titleLineClamp ~= nil)
	local Name = if typeof(p1.icon) == "table" then p1.icon.name else p1.icon
	local Variant = if typeof(p1.icon) == "table" then p1.icon.variant else nil
	local ScaledLineHeight = if FlagsModule.FoundationCardBannerRefresh or p1.descriptionLineClamp == nil then nil else UseCardHeaderVariantsModuleResult.description.lineHeight * p1.descriptionLineClamp
	
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = UseCardHeaderVariantsModuleResult.header.tag,
		sizeConstraint = {
			MinSize = Vector2.new(0, GetSharedVariantsModule(UseTokensModuleResult).sizes[InputSizeModule.Small].container.height)
		},
		testId = `{p1.testId}--header`
	}, {
		Text = ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = UseCardHeaderVariantsModuleResult.headerText.tag,
			testId = `{p1.testId}--header-content`
		}, {
			Badge = if Badge then ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = UseCardHeaderVariantsModuleResult.badge.tag,
				testId = `{p1.testId}--badge-container`
			}, {
				Badge = ReactModule.createElement(BadgeModule, {
					text = Badge.text,
					icon = Badge.icon,
					variant = Badge.variant,
					size = UseCardHeaderVariantsModuleResult.badge.size,
					testId = `{p1.testId}--badge`
				})
			}) else nil,
			Eyebrow = if HasTitle then ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				Text = p1.eyebrow,
				tag = UseCardHeaderVariantsModuleResult.eyebrow.tag,
				testId = `{p1.testId}--eyebrow`
			}) else nil,
			TitleRow = if p1.title == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 3,
				tag = UseCardHeaderVariantsModuleResult.titleRow.tag,
				layout = if UseCardHeaderVariantsModuleResult.titleRow.gap then {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, UseCardHeaderVariantsModuleResult.titleRow.gap)
				} else nil,
				testId = `{p1.testId}--title-row`
			}, {
				Icon = if Name then ReactModule.createElement(IconModule, {
					LayoutOrder = 1,
					name = Name,
					variant = Variant,
					size = UseCardHeaderVariantsModuleResult.icon.size,
					testId = `{p1.testId}--icon`
				}) else nil,
				Title = if p1.title and p1.titleLineClamp then ReactModule.createElement(ClampedTextModule, {
					LayoutOrder = 2,
					Text = p1.title,
					lineClamp = p1.titleLineClamp,
					typography = UseCardHeaderVariantsModuleResult.title.typography,
					verticalPadding = UseCardHeaderVariantsModuleResult.title.verticalPadding,
					tag = UseCardHeaderVariantsModuleResult.title.tag,
					testId = `{p1.testId}--title`
				}) elseif p1.title then ReactModule.createElement(TextModule, {
					LayoutOrder = 2,
					Text = p1.title,
					tag = UseCardHeaderVariantsModuleResult.title.tag,
					testId = `{p1.testId}--title`
				}) else nil
			}),
			Description = if p1.description and FlagsModule.FoundationCardBannerRefresh and p1.descriptionLineClamp then ReactModule.createElement(ClampedTextModule, {
				LayoutOrder = 4,
				Text = p1.description,
				lineClamp = p1.descriptionLineClamp,
				typography = UseCardHeaderVariantsModuleResult.description.typography,
				verticalPadding = UseCardHeaderVariantsModuleResult.description.verticalPadding,
				tag = UseCardHeaderVariantsModuleResult.description.tag,
				testId = `{p1.testId}--description`
			}) elseif p1.description then ReactModule.createElement(TextModule, {
				LayoutOrder = 4,
				Text = p1.description,
				TextTruncate = if ScaledLineHeight then Enum.TextTruncate.AtEnd else nil,
				sizeConstraint = if ScaledLineHeight then { MaxSize = Vector2.new(1e999, ScaledLineHeight) } else nil,
				tag = UseCardHeaderVariantsModuleResult.description.tag,
				testId = `{p1.testId}--description`
			}) else nil
		}),
		Actions = p1.actions
	})
end