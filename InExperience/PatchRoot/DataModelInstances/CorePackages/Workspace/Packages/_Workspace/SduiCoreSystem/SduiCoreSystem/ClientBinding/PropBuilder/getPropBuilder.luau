-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local BuildDefaultPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildDefaultProp)
local BuildStringPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildStringProp)
local BuildTablePropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildTableProp)
local BuildRepeatedPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildRepeatedProp)
local BuildContainerPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildContainerProp)
local BuildNestedComponentPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentProp)
local BuildLazyNestedComponentPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentProp)
local BuildLazyNestedComponentListPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentListProp)
local BuildNestedComponentListPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentListProp)
local BuildActionPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildActionProp)
local SduiParsersModule = require(SduiCoreSystem.SduiParsers)
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiClientBindingParsersModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiClientBindingParsers)
local ProtoVariableMapperModule = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local FFlagSduiMarketplaceCatalogCategorySupport = require(Parent.SharedFlags).FFlagSduiMarketplaceCatalogCategorySupport
local FFlagSduiMarketplaceCatalogSortSupport = require(Parent.SharedFlags).FFlagSduiMarketplaceCatalogSortSupport
local FFlagSduiCatalogItemCard = require(Parent.SharedFlags).FFlagSduiCatalogItemCard
local FFlagSduiSheetComponent = require(Parent.SharedFlags).FFlagSduiSheetComponent
local FFlagSduiTabs = require(Parent.SharedFlags).FFlagSduiTabs
local FFlagSduiSystemBannerComponent = require(Parent.SharedFlags).FFlagSduiSystemBannerComponent
local FFlagLuaAppSduiHomePageSupport = require(Parent.SharedFlags).FFlagLuaAppSduiHomePageSupport
local FFlagSduiExperimentalComponent = require(Parent.SharedFlags).FFlagSduiExperimentalComponent
local FFlagSduiListComponents = require(Parent.SharedFlags).FFlagSduiListComponents

local function applyParser(p1, p2)
	return function(p3, p4, p5, p6, p7, p8)
		-- upvalues: p1 (copy), p2 (copy)
		local v1, v2 = p1(p3, p4, p5, p6, p7, p8, p2)
		
		return v1, v2
	end
end

local function createEngineEnumProtoBuilder(p1, p2)
	-- upvalues: BuildDefaultPropModule (copy), SduiParsersModule (copy), ProtoVariableMapperModule (copy)
	local function v89(p3)
		-- upvalues: SduiParsersModule (upval), p1 (copy), ProtoVariableMapperModule (upval), p2 (copy)
		return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p3, p2, (SduiParsersModule.getEngineEnumParser(p1)))
	end
	
	return function(p3, p4, p5, p6, p7, p8)
		-- upvalues: BuildDefaultPropModule (copy), v89 (copy)
		local v1, v2 = BuildDefaultPropModule(p3, p4, p5, p6, p7, p8, v89)
		
		return v1, v2
	end
end

local ParseStruct = SduiClientBindingParsersModule.parseStruct

local function StructProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseStruct (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseStruct)
	
	return v1, v2
end

local ParseImageStringProp = SduiParsersModule.parseImageStringProp_

local function ImageStringProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildStringPropModule (copy), ParseImageStringProp (copy)
	local v1, v2 = BuildStringPropModule(p1, p2, p3, p4, p5, p6, ParseImageStringProp)
	
	return v1, v2
end

local ParseImageSetOrImageProp = SduiParsersModule.parseImageSetOrImageProp_

local function ImageSetProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildStringPropModule (copy), ParseImageSetOrImageProp (copy)
	local v1, v2 = BuildStringPropModule(p1, p2, p3, p4, p5, p6, ParseImageSetOrImageProp)
	
	return v1, v2
end

local ParseColorPropLegacy = SduiClientBindingParsersModule.parseColorPropLegacy

local function ColorProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseColorPropLegacy (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseColorPropLegacy)
	
	return v1, v2
end

local ParseColor3 = SduiClientBindingParsersModule.parseColor3

local function Color3Prop(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseColor3 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseColor3)
	
	return v1, v2
end

local ParseUDim = SduiClientBindingParsersModule.parseUDim

local function UDimProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseUDim (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseUDim)
	
	return v1, v2
end

local ParseUDim2 = SduiClientBindingParsersModule.parseUDim2

local function UDim2Prop(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseUDim2 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseUDim2)
	
	return v1, v2
end

local ParseVector2Prop = SduiParsersModule.parseVector2Prop_

local function Vector2Prop(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseVector2Prop (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseVector2Prop)
	
	return v1, v2
end

local ParseStringArray = SduiClientBindingParsersModule.parseStringArray

local function StringArrayProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseStringArray (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseStringArray)
	
	return v1, v2
end

local ParseIconProp = SduiParsersModule.parseIconProp_

local function IconProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseIconProp (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseIconProp)
	
	return v1, v2
end

local ParseGradient = SduiClientBindingParsersModule.parseGradient

local function GradientProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseGradient (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseGradient)
	
	return v1, v2
end

local ParseArrayOfStruct = SduiClientBindingParsersModule.parseArrayOfStruct
local Data = {
	StringProp = BuildStringPropModule,
	BoolProp = BuildDefaultPropModule,
	FloatProp = BuildDefaultPropModule,
	DoubleProp = BuildDefaultPropModule,
	Int32Prop = BuildDefaultPropModule,
	Int64Prop = BuildDefaultPropModule,
	StructProp = StructProp,
	ImageStringProp = ImageStringProp,
	ImageSetProp = ImageSetProp,
	ColorProp = ColorProp,
	Color3Prop = Color3Prop,
	TypographyProp = BuildDefaultPropModule,
	TypographyFontProp = BuildDefaultPropModule,
	UDimProp = UDimProp,
	UDim2Prop = UDim2Prop,
	Vector2Prop = Vector2Prop,
	NestedComponentProp = BuildNestedComponentPropModule,
	LazyNestedComponentProp = BuildLazyNestedComponentPropModule,
	NestedComponentListProp = BuildNestedComponentListPropModule,
	LazyNestedComponentListProp = BuildLazyNestedComponentListPropModule,
	StringArrayProp = StringArrayProp,
	IconProp = IconProp,
	GradientProp = GradientProp,
	ArrayOfStructProp = function(p1, p2, p3, p4, p5, p6)
		-- upvalues: BuildDefaultPropModule (copy), ParseArrayOfStruct (copy)
		local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseArrayOfStruct)
		
		return v1, v2
	end,
	ArrayOfFloatProp = if FFlagSduiSheetComponent then BuildRepeatedPropModule else nil
}
local ArrayOfPymkItemDataProp = nil

if FFlagLuaAppSduiHomePageSupport then
	local ParsePymkItems = SduiClientBindingParsersModule.parsePymkItems
	
	ArrayOfPymkItemDataProp = function(p1, p2, p3, p4, p5, p6)
		-- upvalues: BuildDefaultPropModule (copy), ParsePymkItems (copy)
		local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParsePymkItems)
		
		return v1, v2
	end
else
	ArrayOfPymkItemDataProp = nil
end
Data.ArrayOfPymkItemDataProp = ArrayOfPymkItemDataProp
Data.ActionProp = BuildActionPropModule
Data.TableProp = BuildTablePropModule
Data.ContainerProp = BuildContainerPropModule
Data.ArrayOfMenuItemProp = BuildRepeatedPropModule
Data.ArrayOfTabItemDataProp = if FFlagSduiTabs then BuildRepeatedPropModule else nil
Data.TabItemData = if FFlagSduiTabs then BuildTablePropModule else nil
Data.MenuItemProp = BuildTablePropModule
Data.MenuItem = BuildTablePropModule
Data.GenericShareLinkData = BuildTablePropModule
Data.ShareLinkFetchData = BuildTablePropModule
Data.ExperienceShareLinkPayload = BuildTablePropModule
Data.EventShareLinkPayload = BuildTablePropModule
Data.LandingPageShareLinkPayload = BuildTablePropModule
Data.MediaGallerySchema_MediaItemArrayProp = BuildRepeatedPropModule
Data.ArrayOfSystemBannerActionsProp = if FFlagSduiSystemBannerComponent then BuildRepeatedPropModule else nil
Data.SystemBannerActionProp = if FFlagSduiSystemBannerComponent then BuildTablePropModule else nil
Data.FoundationInternalNoticeLinkProp = BuildTablePropModule
Data.FoundationInternalNoticeLink = BuildTablePropModule
Data.FoundationIconConfigProp = BuildTablePropModule
Data.HoldActionConfigProp = BuildTablePropModule
Data.HoldActionConfig = BuildTablePropModule
Data.OpenPurchasePromptAction_ProductPayload = BuildTablePropModule
Data.OpenPurchasePromptAction_DisplayInfo = BuildTablePropModule
Data.OpenPurchasePromptAction_PurchaseOptions = BuildTablePropModule
Data.OpenPurchasePromptAction_PurchaseAnalyticsMetadata = BuildTablePropModule
Data.ArrayOfCatalogCategoryMenuItemProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildRepeatedPropModule else nil
Data.CatalogCategoryMenuItem = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.ArrayOfCategoryMenuButtonProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildRepeatedPropModule else nil
Data.CategoryMenuButtonProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.CategoryMenuButton = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.ArrayOfCatalogCategoryMenuTooltipInfoProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildRepeatedPropModule else nil
Data.CatalogCategoryMenuTooltipInfoProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.CatalogCategoryMenuTooltipInfo = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.ArrayOfTooltipInfoActionsProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildRepeatedPropModule else nil
Data.TooltipInfoActionPropsProp = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.TooltipInfoActionProps = if FFlagSduiMarketplaceCatalogCategorySupport then BuildTablePropModule else nil
Data.ArrayOfCatalogSortContentProp = if FFlagSduiMarketplaceCatalogSortSupport then BuildRepeatedPropModule else nil
Data.ArrayOfItemFooterProp = if FFlagSduiMarketplaceCatalogSortSupport then BuildRepeatedPropModule else nil
Data.CardStyleProp = if FFlagSduiMarketplaceCatalogSortSupport or FFlagSduiCatalogItemCard then BuildTablePropModule else nil
Data.AnalyticsDataField = BuildDefaultPropModule
local AutomaticSize = Enum.AutomaticSize
local Str = "AUTOMATIC_SIZE_"

local function v55(p1)
	-- upvalues: SduiParsersModule (copy), AutomaticSize (copy), ProtoVariableMapperModule (copy), Str (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str, (SduiParsersModule.getEngineEnumParser(AutomaticSize)))
end

function Data.AutomaticSizeProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v55 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v55)
	
	return v1, v2
end

local TextTruncate = Enum.TextTruncate
local Str1 = "TEXT_TRUNCATE_"

local function v58(p1)
	-- upvalues: SduiParsersModule (copy), TextTruncate (copy), ProtoVariableMapperModule (copy), Str1 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str1, (SduiParsersModule.getEngineEnumParser(TextTruncate)))
end

function Data.TextTruncateProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v58 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v58)
	
	return v1, v2
end

local TextXAlignment = Enum.TextXAlignment
local Str2 = "TEXT_X_ALIGNMENT_"

local function v61(p1)
	-- upvalues: SduiParsersModule (copy), TextXAlignment (copy), ProtoVariableMapperModule (copy), Str2 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str2, (SduiParsersModule.getEngineEnumParser(TextXAlignment)))
end

function Data.TextXAlignmentProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v61 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v61)
	
	return v1, v2
end

local TextYAlignment = Enum.TextYAlignment
local Str3 = "TEXT_Y_ALIGNMENT_"

local function v64(p1)
	-- upvalues: SduiParsersModule (copy), TextYAlignment (copy), ProtoVariableMapperModule (copy), Str3 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str3, (SduiParsersModule.getEngineEnumParser(TextYAlignment)))
end

function Data.TextYAlignmentProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v64 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v64)
	
	return v1, v2
end

local UIFlexMode = Enum.UIFlexMode
local Str4 = "UI_FLEX_MODE_"

local function v67(p1)
	-- upvalues: SduiParsersModule (copy), UIFlexMode (copy), ProtoVariableMapperModule (copy), Str4 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str4, (SduiParsersModule.getEngineEnumParser(UIFlexMode)))
end

function Data.UIFlexModeProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v67 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v67)
	
	return v1, v2
end

local ScaleType = Enum.ScaleType
local Str5 = "SCALE_TYPE_"

local function v70(p1)
	-- upvalues: SduiParsersModule (copy), ScaleType (copy), ProtoVariableMapperModule (copy), Str5 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str5, (SduiParsersModule.getEngineEnumParser(ScaleType)))
end

function Data.ScaleTypeProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v70 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v70)
	
	return v1, v2
end

local ResamplerMode = Enum.ResamplerMode
local Str6 = "RESAMPLER_MODE_"

local function v73(p1)
	-- upvalues: SduiParsersModule (copy), ResamplerMode (copy), ProtoVariableMapperModule (copy), Str6 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str6, (SduiParsersModule.getEngineEnumParser(ResamplerMode)))
end

function Data.ResamplerModeProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v73 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v73)
	
	return v1, v2
end

local SizeConstraint = Enum.SizeConstraint
local Str7 = "SIZE_CONSTRAINT_"

local function v76(p1)
	-- upvalues: SduiParsersModule (copy), SizeConstraint (copy), ProtoVariableMapperModule (copy), Str7 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str7, (SduiParsersModule.getEngineEnumParser(SizeConstraint)))
end

function Data.SizeConstraintProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v76 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v76)
	
	return v1, v2
end

local SelectionBehavior = Enum.SelectionBehavior
local Str8 = "SELECTION_BEHAVIOR_"

local function v79(p1)
	-- upvalues: SduiParsersModule (copy), SelectionBehavior (copy), ProtoVariableMapperModule (copy), Str8 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str8, (SduiParsersModule.getEngineEnumParser(SelectionBehavior)))
end

function Data.SelectionBehaviorProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v79 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v79)
	
	return v1, v2
end

local KeyCode = Enum.KeyCode
local Str9 = "KEY_CODE_"

local function v82(p1)
	-- upvalues: SduiParsersModule (copy), KeyCode (copy), ProtoVariableMapperModule (copy), Str9 (copy)
	return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, Str9, (SduiParsersModule.getEngineEnumParser(KeyCode)))
end

function Data.KeyCodeProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), v82 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, v82)
	
	return v1, v2
end

local ParseFocusNavActions = SduiClientBindingParsersModule.parseFocusNavActions

function Data.FocusNavActionsProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildTablePropModule (copy), ParseFocusNavActions (copy)
	local v1, v2 = BuildTablePropModule(p1, p2, p3, p4, p5, p6, ParseFocusNavActions)
	
	return v1, v2
end

Data.ColorStyleProp = BuildDefaultPropModule
local ParseUiScaledUDim2 = SduiClientBindingParsersModule.parseUiScaledUDim2

function Data.UiScaledUDim2Prop(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseUiScaledUDim2 (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseUiScaledUDim2)
	
	return v1, v2
end

local ParseUiScaledUDim = SduiClientBindingParsersModule.parseUiScaledUDim

function Data.UiScaledUDimProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseUiScaledUDim (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseUiScaledUDim)
	
	return v1, v2
end

local ParseUiScaledNumber = SduiClientBindingParsersModule.parseUiScaledNumber

function Data.UiScaledFloatProp(p1, p2, p3, p4, p5, p6)
	-- upvalues: BuildDefaultPropModule (copy), ParseUiScaledNumber (copy)
	local v1, v2 = BuildDefaultPropModule(p1, p2, p3, p4, p5, p6, ParseUiScaledNumber)
	
	return v1, v2
end

Data.FillBehaviorProp = BuildDefaultPropModule
Data.InputSizeProp = BuildDefaultPropModule
Data.ListItemInputControlProp = if FFlagSduiListComponents then BuildTablePropModule else nil
Data.LaunchExperienceAction_ExperienceJoinData = BuildTablePropModule
Data.AvatarConfigProp = BuildTablePropModule
Data.ArrayOfAvatarProp = BuildRepeatedPropModule

return function(p1, p2)
	-- upvalues: Data (copy), FFlagSduiExperimentalComponent (copy), BuildDefaultPropModule (copy)
	if not p1 then
		error("Failed to find prop builder -- missing propDescriptorName")
	end
	local Entry = Data[p1]
	
	if not Entry then
		if FFlagSduiExperimentalComponent and p2 then
			error(`No prop builder registered under the name '{p11}'`)
		end
		warn(`Could not find propBuilder for propDescriptorName {p1}. Using default.`)
		Entry = BuildDefaultPropModule
	end
	return Entry
end