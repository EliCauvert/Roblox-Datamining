local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local BuildDefaultPropModule = require(SduiBuilder.PropBuilder.buildDefaultProp)
local BuildStringPropModule = require(SduiBuilder.PropBuilder.buildStringProp)
local BuildTablePropModule = require(SduiBuilder.PropBuilder.buildTableProp)
local BuildRepeatedPropModule = require(SduiBuilder.PropBuilder.buildRepeatedProp)
local SduiParsersModule = require(SduiBuilder.SduiParsers)
local SduiClientBindingParsersModule = require(SduiBuilder.PropBuilder.SduiClientBindingParsers)
local CompilableDefaultPropsModule = require(SduiBuilder.PropBuilder.compilableDefaultProps)
local ApplyParserModule = require(SduiBuilder.PropBuilder.applyParser)
local SduiBuilder1 = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.createLogger)("SduiBuilder")
local config = {
	ImageStringProp = ApplyParserModule(BuildStringPropModule, SduiParsersModule.parseImageStringProp_),
	ImageSetProp = ApplyParserModule(BuildStringPropModule, SduiParsersModule.parseImageSetOrImageProp_),
	NestedComponentProp = require(SduiBuilder.PropBuilder.buildNestedComponentProp),
	LazyNestedComponentProp = require(SduiBuilder.PropBuilder.buildLazyNestedComponentProp),
	NestedComponentListProp = require(SduiBuilder.PropBuilder.buildNestedComponentListProp),
	LazyNestedComponentListProp = require(SduiBuilder.PropBuilder.buildLazyNestedComponentListProp),
	IconProp = ApplyParserModule(BuildDefaultPropModule, SduiParsersModule.parseIconProp_),
	ActionProp = require(SduiBuilder.PropBuilder.buildActionProp),
	TableProp = BuildTablePropModule,
	ContainerProp = require(SduiBuilder.PropBuilder.buildContainerProp),
	ArrayOfMenuItemProp = BuildRepeatedPropModule,
	MenuItemProp = BuildTablePropModule,
	MenuItem = BuildTablePropModule,
	GenericShareLinkData = BuildTablePropModule,
	ShareLinkFetchData = BuildTablePropModule,
	ExperienceShareLinkPayload = BuildTablePropModule,
	EventShareLinkPayload = BuildTablePropModule,
	MediaGallerySchema_MediaItemArrayProp = BuildRepeatedPropModule,
	ArrayOfSystemBannerActionsProp = BuildRepeatedPropModule,
	SystemBannerActionProp = BuildTablePropModule,
	FoundationInternalNoticeLinkProp = BuildTablePropModule,
	FoundationInternalNoticeLink = BuildTablePropModule,
	FoundationIconConfigProp = BuildTablePropModule,
	HoldActionConfigProp = BuildTablePropModule,
	HoldActionConfig = BuildTablePropModule,
	OpenPurchasePromptAction_ProductPayload = BuildTablePropModule,
	OpenPurchasePromptAction_DisplayInfo = BuildTablePropModule,
	OpenPurchasePromptAction_PurchaseOptions = BuildTablePropModule,
	OpenPurchasePromptAction_PurchaseAnalyticsMetadata = BuildTablePropModule,
	ArrayOfCatalogCategoryMenuItemProp = BuildRepeatedPropModule,
	CatalogCategoryMenuItem = BuildTablePropModule,
	ArrayOfCategoryMenuButtonProp = BuildRepeatedPropModule,
	CategoryMenuButtonProp = BuildTablePropModule,
	CategoryMenuButton = BuildTablePropModule,
	ArrayOfCatalogCategoryMenuTooltipInfoProp = BuildRepeatedPropModule,
	CatalogCategoryMenuTooltipInfoProp = BuildTablePropModule,
	CatalogCategoryMenuTooltipInfo = BuildTablePropModule,
	ArrayOfTooltipInfoActionsProp = BuildRepeatedPropModule,
	TooltipInfoActionPropsProp = BuildTablePropModule,
	TooltipInfoActionProps = BuildTablePropModule,
	ArrayOfCatalogSortContentProp = BuildRepeatedPropModule,
	ArrayOfItemFooterProp = BuildRepeatedPropModule,
	CardStyleProp = BuildTablePropModule,
	FocusNavActionsProp = ApplyParserModule(BuildTablePropModule, SduiClientBindingParsersModule.parseFocusNavActions),
	FocusNavActionsBoundProp = require(SduiBuilder.PropBuilder.applyParserToBinding)(BuildTablePropModule, SduiClientBindingParsersModule.parseFocusNavActions),
	ListItemInputControlProp = BuildTablePropModule,
	LaunchExperienceAction_ExperienceJoinData = BuildTablePropModule,
	AvatarConfigProp = BuildTablePropModule,
	ArrayOfAvatarProp = BuildRepeatedPropModule,
	ArrayOfFloatProp = BuildRepeatedPropModule,
	ArrayOfNumericAvatarProp = require(SduiBuilder.PropBuilder.buildNumericAvatarsProp)
}

for i, builder in CompilableDefaultPropsModule.builders do
	config[i] = builder
end
return function(p1, p2)
	-- upvalues: config (copy), SduiBuilder1 (copy), BuildDefaultPropModule (copy)
	if not p1 then
		error("Failed to find prop builder -- missing propDescriptorName")
	end
	local Entry = config[p1]
	
	if not Entry then
		if p2 then
			error(`No prop builder registered under the name '{p0}'`)
		end
		SduiBuilder1.warning(`Could not find propBuilder for propDescriptorName {p1}. Using default.`)
		Entry = BuildDefaultPropModule
	end
	return Entry
end