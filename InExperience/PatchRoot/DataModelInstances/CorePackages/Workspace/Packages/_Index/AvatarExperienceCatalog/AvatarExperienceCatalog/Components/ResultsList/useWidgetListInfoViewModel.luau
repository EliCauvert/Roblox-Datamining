-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.8ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local ResponsiveModule = require(Parent.Responsive)
local InputModeStore = ResponsiveModule.GetInputModeStore(false)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXNoCarouselsOnCatalogWithGamepadModule = require(AvatarExperienceCatalog.Flags.FFlagAXNoCarouselsOnCatalogWithGamepad)
local FFlagAXHeroUnitActionButton = AvatarExperienceFlagsModule.FFlagAXHeroUnitActionButton
local _ = require(AvatarExperienceCatalog.Models.WidgetListInfo)
local _ = require(script.Parent.WidgetListInfoViewModel)
local WidgetListBreakPointEnumModule = require(script.Parent.WidgetListBreakPointEnum)
local ItemFooters = {
	{ contentType = "ItemName" },
	{ contentType = "Price" },
	{ contentType = "AgentName" }
}
local CarouselInfo = {
	type = "Carousel",
	numItemsToShow = 12,
	itemFooters = ItemFooters,
	previewRows = { default = 1 },
	previewColumns = {
		default = 3,
		medium = 4,
		large = 5,
		xLarge = 7,
		x2Large = 9
	}
}
local ItemGroupInfo = {
	type = "ItemGroup",
	itemFooters = ItemFooters,
	previewRows = { default = 1 },
	previewColumns = {
		default = 3,
		medium = 4,
		large = 5,
		xLarge = 7,
		x2Large = 9
	}
}
local HeroUnitInfo = {
	type = "HeroUnit",
	itemFooters = ItemFooters,
	previewRows = { default = 1 },
	previewColumns = {
		default = 3,
		medium = 4,
		large = 5,
		xLarge = 7,
		x2Large = 9
	}
}
local Config = {
	Default = "default",
	XSmall = "xSmall",
	Small = "small",
	Medium = "medium",
	Large = "large",
	XLarge = "xLarge",
	X2Large = "x2Large",
	Landscape = "landscape",
	Portrait = "portrait"
}
local Config1 = { Dark = "dark", Light = "light", Default = "default" }

local function getQueryStringForSearchWidgets(SearchesParameter): string?
	if not SearchesParameter or not SearchesParameter.searchKeyword then
		return nil
	end
	local List = { SearchesParameter.searchKeyword }
	
	if SearchesParameter.sortAndFilters and SearchesParameter.sortAndFilters.SelectedTopics then
		for _, SelectedTopic in SearchesParameter.sortAndFilters.SelectedTopics do
			table.insert(List, 1, SelectedTopic)
		end
	end
	return table.concat(List, " ")
end

local function getDefaultItemGroupTemplate(p1)
	-- upvalues: CryoModule (copy), ItemGroupInfo (copy)
	if p1 and p1.defaultItemGroupTemplate then
		return CryoModule.Dictionary.join(ItemGroupInfo, p1.defaultItemGroupTemplate)
	elseif p1 and p1.defaultTemplate then
		return CryoModule.Dictionary.join(ItemGroupInfo, p1.defaultTemplate)
	else
		return ItemGroupInfo
	end
end

local function getDefaultCarouselTemplate(p1)
	-- upvalues: CryoModule (copy), CarouselInfo (copy)
	if p1 and p1.defaultItemCarouselTemplate then
		return CryoModule.Dictionary.join(CarouselInfo, p1.defaultItemCarouselTemplate)
	else
		return CarouselInfo
	end
end

local function getResponsiveValue(PreviewColumns, p1) --[[ Line: 107 | Recovered 12 calls inlined by the compiler ]]
	-- upvalues: Config (copy)
	if PreviewColumns then
		local Setting = if p1 and Config[p1] then Config[p1] else "default"
		
		return if PreviewColumns[Setting] then PreviewColumns[Setting] else PreviewColumns.default
	else
		return nil
	end
end

local function getThemeValue(p1, p2) --[[ Line: 115 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config1 (copy)
	if p1 then
		local Setting = if p2 and Config1[p2] then Config1[p2] else "default"
		
		return if p1[Setting] then p1[Setting] else p1.default
	else
		return nil
	end
end

local function colorToColor3(Color): Color3
	return Color3.new(Color.r, Color.g, Color.b)
end

local function pointToVector2(Vector): Vector2
	return Vector2.new(Vector.x, Vector.y)
end

local function pointToUDim2(Vector): UDim2
	return UDim2.fromOffset(Vector.x, Vector.y)
end

local function formatResponsivePointToVector(p1, p2)
	-- upvalues: Config (copy), pointToVector2 (copy), getResponsiveValue (copy)
	local ResponsiveValue = getResponsiveValue(p1, p2)
	return pointToVector2(if ResponsiveValue then ResponsiveValue else { x = 0, y = 0 })
end

local function formatResponsivePointToUDim2(p1, p2)
	-- upvalues: Config (copy), pointToUDim2 (copy), getResponsiveValue (copy)
	local ResponsiveValue = getResponsiveValue(p1, p2)
	return pointToUDim2(if ResponsiveValue then ResponsiveValue else { x = 0, y = 0 })
end

local function formatColorSequence(ColorSequence1): ColorSequence
	-- upvalues: colorToColor3 (copy)
	local Keypoints = {}
	
	for _, Value in ColorSequence1 do
		table.insert(Keypoints, ColorSequenceKeypoint.new(Value.time, colorToColor3(Value.color)))
	end
	return ColorSequence.new(Keypoints)
end

local function formatNumberSequence(Keypoints): NumberSequence?
	if type(Keypoints) == "number" then
		return NumberSequence.new(Keypoints)
	end
	if #Keypoints == 0 then
		return nil
	end
	local Keypoints1 = {}
	
	for _, Keypoint in Keypoints do
		table.insert(Keypoints1, NumberSequenceKeypoint.new(Keypoint.time, Keypoint.number))
	end
	return NumberSequence.new(Keypoints1)
end

local function formatImageBackground(ImageBackgroundInfo, p1)
	-- upvalues: Config (copy), getResponsiveValue (copy)
	local AnchorPoint = nil
	if ImageBackgroundInfo.anchorPoint then
		local AnchorPoint1 = ImageBackgroundInfo.anchorPoint
		local ResponsiveValue = getResponsiveValue(AnchorPoint1, p1)
		local ResponsiveValue1 = if ResponsiveValue then ResponsiveValue else { x = 0, y = 0 }
		AnchorPoint = Vector2.new(ResponsiveValue1.x, ResponsiveValue1.y)
	else
		AnchorPoint = nil
	end
	local Position = nil
	if ImageBackgroundInfo.position then
		local Position1 = ImageBackgroundInfo.position
		local ResponsiveValue = getResponsiveValue(Position1, p1)
		local ResponsiveValue2 = if ResponsiveValue then ResponsiveValue else { x = 0, y = 0 }
		Position = UDim2.fromOffset(ResponsiveValue2.x, ResponsiveValue2.y)
	else
		Position = nil
	end
	local ImageBackgroundInfo1 = { type = "ImageBackground" }
	local ResponsiveValue = nil
	
	if ImageBackgroundInfo.resourceIdentifier then
		local ResourceIdentifier = ImageBackgroundInfo.resourceIdentifier
		ResponsiveValue = getResponsiveValue(ResourceIdentifier, p1)
	else
		ResponsiveValue = nil
	end
	ImageBackgroundInfo1.resourceIdentifier = ResponsiveValue
	local _Color3 = nil
	
	if ImageBackgroundInfo.color then
		local Color = ImageBackgroundInfo.color
		_Color3 = Color3.new(Color.r, Color.g, Color.b)
	else
		_Color3 = nil
	end
	ImageBackgroundInfo1.color = _Color3
	ImageBackgroundInfo1.anchorPoint = AnchorPoint
	ImageBackgroundInfo1.position = Position
	local ResponsiveValue3 = nil
	
	if ImageBackgroundInfo.transparency then
		local Transparency = ImageBackgroundInfo.transparency
		ResponsiveValue3 = getResponsiveValue(Transparency, p1)
	else
		ResponsiveValue3 = nil
	end
	ImageBackgroundInfo1.transparency = ResponsiveValue3
	
	return ImageBackgroundInfo1
end

local function formatGradientBackground(GradientBackgroundInfo)
	-- upvalues: formatColorSequence (copy), formatNumberSequence (copy)
	local GradientBackgroundInfo1 = {
		type = "GradientBackground",
		colorSequence = formatColorSequence(GradientBackgroundInfo.colorSequence),
		rotation = GradientBackgroundInfo.rotation,
		transparency = if GradientBackgroundInfo.transparency then formatNumberSequence(GradientBackgroundInfo.transparency) else nil
	}
	local _Vector2 = nil
	
	if GradientBackgroundInfo.offset then
		local Offset = GradientBackgroundInfo.offset
		_Vector2 = Vector2.new(Offset.x, Offset.y)
	else
		_Vector2 = nil
	end
	GradientBackgroundInfo1.offset = _Vector2
	
	return GradientBackgroundInfo1
end

local function getFormattedBackgroundLayers(BackgroundLayers, p1, p2)
	-- upvalues: Config1 (copy), formatImageBackground (copy), formatGradientBackground (copy), getThemeValue (copy)
	local ThemeValue = getThemeValue(BackgroundLayers, p2)
	if not ThemeValue then
		ThemeValue = {}
	end
	local List = {}
	
	for _, Value in ThemeValue do
		if Value.type == "ImageBackground" then
			table.insert(List, (formatImageBackground(Value, p1)))
		elseif Value.type == "GradientBackground" then
			table.insert(List, (formatGradientBackground(Value)))
		end
	end
	return List
end

local function formatCardStyle(CardStyle, p3, p4)
	-- upvalues: getFormattedBackgroundLayers (copy)
	return {
		backgroundLayers = if CardStyle.backgroundLayers then getFormattedBackgroundLayers(CardStyle.backgroundLayers, p3, p4) else nil,
		thumbnailAspectRatio = CardStyle.thumbnailAspectRatio
	}
end

local function formatWidgetStyle(p3, p4, p5)
	-- upvalues: getFormattedBackgroundLayers (copy)
	return {
		backgroundLayers = if p3.backgroundLayers then getFormattedBackgroundLayers(p3.backgroundLayers, p4, p5) else nil
	}
end

local function formatWidgetTemplateAsItemGroup(ItemGroupInfo, p3, p4)
	-- upvalues: Config (copy), getFormattedBackgroundLayers (copy), getResponsiveValue (copy)
	local PreviewColumns = ItemGroupInfo.previewColumns
	local ResponsiveValue = getResponsiveValue(PreviewColumns, p3)
	local ResponsiveValue1 = ResponsiveValue or 1
	local PreviewRows = ItemGroupInfo.previewRows
	local ResponsiveValue2 = getResponsiveValue(PreviewRows, p3)
	local ResponsiveValue21 = ResponsiveValue2 or 1
	local ItemGroupInfo1 = {
		type = "ItemGroup",
		seeAllButton = ItemGroupInfo.seeAllButton,
		title = ItemGroupInfo.title,
		localizedTitle = ItemGroupInfo.localizedTitle,
		description = ItemGroupInfo.description,
		localizedDescription = ItemGroupInfo.localizedDescription,
		itemFooters = ItemGroupInfo.itemFooters
	}
	local WidgetStyle1 = nil
	
	if ItemGroupInfo.widgetStyle then
		local WidgetStyle = ItemGroupInfo.widgetStyle
		WidgetStyle1 = {
			backgroundLayers = if WidgetStyle.backgroundLayers then getFormattedBackgroundLayers(WidgetStyle.backgroundLayers, p3, p4) else nil
		}
	else
		WidgetStyle1 = nil
	end
	ItemGroupInfo1.widgetStyle = WidgetStyle1
	local CardStyle1 = nil
	
	if ItemGroupInfo.cardStyle then
		local CardStyle = ItemGroupInfo.cardStyle
		CardStyle1 = {
			backgroundLayers = if CardStyle.backgroundLayers then getFormattedBackgroundLayers(CardStyle.backgroundLayers, p3, p4) else nil,
			thumbnailAspectRatio = CardStyle.thumbnailAspectRatio
		}
	else
		CardStyle1 = nil
	end
	ItemGroupInfo1.cardStyle = CardStyle1
	ItemGroupInfo1.previewRows = ResponsiveValue21
	ItemGroupInfo1.previewColumns = ResponsiveValue1
	
	return ItemGroupInfo1
end

local function formatWidgetTemplateAsCarousel(CarouselInfo, p3, p4)
	-- upvalues: Config (copy), getFormattedBackgroundLayers (copy), getResponsiveValue (copy)
	local PreviewColumns = CarouselInfo.previewColumns
	local ResponsiveValue = getResponsiveValue(PreviewColumns, p3)
	local ResponsiveValue1 = ResponsiveValue or 1
	local PreviewRows = CarouselInfo.previewRows
	local ResponsiveValue2 = getResponsiveValue(PreviewRows, p3)
	local ResponsiveValue21 = ResponsiveValue2 or 1
	local CarouselInfo1 = {
		type = "Carousel",
		numItemsToShow = CarouselInfo.numItemsToShow,
		seeAllButton = CarouselInfo.seeAllButton,
		title = CarouselInfo.title,
		localizedTitle = CarouselInfo.localizedTitle,
		description = CarouselInfo.description,
		localizedDescription = CarouselInfo.localizedDescription,
		itemFooters = CarouselInfo.itemFooters
	}
	local WidgetStyle1 = nil
	
	if CarouselInfo.widgetStyle then
		local WidgetStyle = CarouselInfo.widgetStyle
		WidgetStyle1 = {
			backgroundLayers = if WidgetStyle.backgroundLayers then getFormattedBackgroundLayers(WidgetStyle.backgroundLayers, p3, p4) else nil
		}
	else
		WidgetStyle1 = nil
	end
	CarouselInfo1.widgetStyle = WidgetStyle1
	local CardStyle1 = nil
	
	if CarouselInfo.cardStyle then
		local CardStyle = CarouselInfo.cardStyle
		CardStyle1 = {
			backgroundLayers = if CardStyle.backgroundLayers then getFormattedBackgroundLayers(CardStyle.backgroundLayers, p3, p4) else nil,
			thumbnailAspectRatio = CardStyle.thumbnailAspectRatio
		}
	else
		CardStyle1 = nil
	end
	CarouselInfo1.cardStyle = CardStyle1
	CarouselInfo1.previewRows = ResponsiveValue21
	CarouselInfo1.previewColumns = ResponsiveValue1
	
	return CarouselInfo1
end

local function formatWidgetTemplateAsHeroUnit(HeroUnitInfo, p3, p4)
	-- upvalues: Config (copy), getFormattedBackgroundLayers (copy), FFlagAXHeroUnitActionButton (copy), getResponsiveValue (copy)
	local PreviewColumns = HeroUnitInfo.previewColumns
	local ResponsiveValue = getResponsiveValue(PreviewColumns, p3)
	local ResponsiveValue1 = ResponsiveValue or 1
	local PreviewRows = HeroUnitInfo.previewRows
	local ResponsiveValue2 = getResponsiveValue(PreviewRows, p3)
	local ResponsiveValue21 = ResponsiveValue2 or 1
	local HeroUnitInfo1 = {
		type = "HeroUnit",
		numItemsToShow = HeroUnitInfo.numItemsToShow,
		seeAllButton = HeroUnitInfo.seeAllButton,
		title = HeroUnitInfo.title,
		localizedTitle = HeroUnitInfo.localizedTitle,
		description = HeroUnitInfo.description,
		localizedDescription = HeroUnitInfo.localizedDescription,
		itemFooters = HeroUnitInfo.itemFooters
	}
	local WidgetStyle1 = nil
	
	if HeroUnitInfo.widgetStyle then
		local WidgetStyle = HeroUnitInfo.widgetStyle
		WidgetStyle1 = {
			backgroundLayers = if WidgetStyle.backgroundLayers then getFormattedBackgroundLayers(WidgetStyle.backgroundLayers, p3, p4) else nil
		}
	else
		WidgetStyle1 = nil
	end
	HeroUnitInfo1.widgetStyle = WidgetStyle1
	local CardStyle1 = nil
	
	if HeroUnitInfo.cardStyle then
		local CardStyle = HeroUnitInfo.cardStyle
		CardStyle1 = {
			backgroundLayers = if CardStyle.backgroundLayers then getFormattedBackgroundLayers(CardStyle.backgroundLayers, p3, p4) else nil,
			thumbnailAspectRatio = CardStyle.thumbnailAspectRatio
		}
	else
		CardStyle1 = nil
	end
	HeroUnitInfo1.cardStyle = CardStyle1
	HeroUnitInfo1.previewRows = ResponsiveValue21
	HeroUnitInfo1.previewColumns = ResponsiveValue1
	HeroUnitInfo1.availableUntil = HeroUnitInfo.availableUntil
	HeroUnitInfo1.button = if FFlagAXHeroUnitActionButton then HeroUnitInfo.button else nil
	
	return HeroUnitInfo1
end

local function mergeCardStyle(CardStyle, CardStyle1)
	-- upvalues: CryoModule (copy)
	if CardStyle or CardStyle1 then
		local ThumbnailAspectRatio = if CardStyle1 then CardStyle1.thumbnailAspectRatio else nil
		local ThumbnailAspectRatio1 = if CardStyle then CardStyle.thumbnailAspectRatio else nil
		
		return {
			thumbnailAspectRatio = if ThumbnailAspectRatio == nil then ThumbnailAspectRatio1 else ThumbnailAspectRatio,
			backgroundLayers = CryoModule.Dictionary.join(if CardStyle and CardStyle.backgroundLayers then CardStyle.backgroundLayers else {}, if CardStyle1 and CardStyle1.backgroundLayers then CardStyle1.backgroundLayers else {})
		}
	else
		return nil
	end
end

local function mergeWidgetStyle(WidgetStyle, WidgetStyle1)
	-- upvalues: CryoModule (copy)
	return if WidgetStyle or WidgetStyle1 then {
		backgroundLayers = CryoModule.Dictionary.join(if WidgetStyle and WidgetStyle.backgroundLayers then WidgetStyle.backgroundLayers else {}, if WidgetStyle1 and WidgetStyle1.backgroundLayers then WidgetStyle1.backgroundLayers else {})
	} else nil
end

local function mergeItemGroupTemplates(ItemGroupInfo, ItemGroupInfo1)
	-- upvalues: mergeWidgetStyle (copy), mergeCardStyle (copy), CryoModule (copy)
	return {
		type = "ItemGroup",
		seeAllButton = if ItemGroupInfo1.seeAllButton == nil then ItemGroupInfo.seeAllButton else ItemGroupInfo1.seeAllButton,
		title = if ItemGroupInfo1.title == nil then ItemGroupInfo.title else ItemGroupInfo1.title,
		localizedTitle = if ItemGroupInfo1.localizedTitle == nil then ItemGroupInfo.localizedTitle else ItemGroupInfo1.localizedTitle,
		description = if ItemGroupInfo1.description == nil then ItemGroupInfo.description else ItemGroupInfo1.description,
		localizedDescription = if ItemGroupInfo1.localizedDescription == nil then ItemGroupInfo.localizedDescription else ItemGroupInfo1.localizedDescription,
		itemFooters = if ItemGroupInfo1.itemFooters == nil then ItemGroupInfo.itemFooters else ItemGroupInfo1.itemFooters,
		widgetStyle = mergeWidgetStyle(ItemGroupInfo.widgetStyle, ItemGroupInfo1.widgetStyle),
		cardStyle = mergeCardStyle(ItemGroupInfo.cardStyle, ItemGroupInfo1.cardStyle),
		previewRows = CryoModule.Dictionary.join(ItemGroupInfo.previewRows or {}, ItemGroupInfo1.previewRows or {}),
		previewColumns = CryoModule.Dictionary.join(ItemGroupInfo.previewColumns or {}, ItemGroupInfo1.previewColumns or {})
	}
end

local function mergeCarouselTemplates(CarouselInfo, CarouselInfo1)
	-- upvalues: mergeWidgetStyle (copy), mergeCardStyle (copy), CryoModule (copy)
	return {
		type = "Carousel",
		numItemsToShow = if CarouselInfo1.numItemsToShow == nil then CarouselInfo.numItemsToShow else CarouselInfo1.numItemsToShow,
		seeAllButton = if CarouselInfo1.seeAllButton == nil then CarouselInfo.seeAllButton else CarouselInfo1.seeAllButton,
		title = if CarouselInfo1.title == nil then CarouselInfo.title else CarouselInfo1.title,
		localizedTitle = if CarouselInfo1.localizedTitle == nil then CarouselInfo.localizedTitle else CarouselInfo1.localizedTitle,
		description = if CarouselInfo1.description == nil then CarouselInfo.description else CarouselInfo1.description,
		localizedDescription = if CarouselInfo1.localizedDescription == nil then CarouselInfo.localizedDescription else CarouselInfo1.localizedDescription,
		itemFooters = if CarouselInfo1.itemFooters == nil then CarouselInfo.itemFooters else CarouselInfo1.itemFooters,
		widgetStyle = mergeWidgetStyle(CarouselInfo.widgetStyle, CarouselInfo1.widgetStyle),
		cardStyle = mergeCardStyle(CarouselInfo.cardStyle, CarouselInfo1.cardStyle),
		previewRows = CryoModule.Dictionary.join(CarouselInfo.previewRows or {}, CarouselInfo1.previewRows or {}),
		previewColumns = CryoModule.Dictionary.join(CarouselInfo.previewColumns or {}, CarouselInfo1.previewColumns or {})
	}
end

local function mergeHeroUnitTemplates(HeroUnitInfo, HeroUnitInfo1)
	-- upvalues: mergeWidgetStyle (copy), mergeCardStyle (copy), CryoModule (copy), FFlagAXHeroUnitActionButton (copy)
	return {
		type = "HeroUnit",
		numItemsToShow = if HeroUnitInfo1.numItemsToShow == nil then HeroUnitInfo.numItemsToShow else HeroUnitInfo1.numItemsToShow,
		seeAllButton = if HeroUnitInfo1.seeAllButton == nil then HeroUnitInfo.seeAllButton else HeroUnitInfo1.seeAllButton,
		title = if HeroUnitInfo1.title == nil then HeroUnitInfo.title else HeroUnitInfo1.title,
		localizedTitle = if HeroUnitInfo1.localizedTitle == nil then HeroUnitInfo.localizedTitle else HeroUnitInfo1.localizedTitle,
		description = if HeroUnitInfo1.description == nil then HeroUnitInfo.description else HeroUnitInfo1.description,
		localizedDescription = if HeroUnitInfo1.localizedDescription == nil then HeroUnitInfo.localizedDescription else HeroUnitInfo1.localizedDescription,
		itemFooters = if HeroUnitInfo1.itemFooters == nil then HeroUnitInfo.itemFooters else HeroUnitInfo1.itemFooters,
		widgetStyle = mergeWidgetStyle(HeroUnitInfo.widgetStyle, HeroUnitInfo1.widgetStyle),
		cardStyle = mergeCardStyle(HeroUnitInfo.cardStyle, HeroUnitInfo1.cardStyle),
		previewRows = CryoModule.Dictionary.join(HeroUnitInfo.previewRows or {}, HeroUnitInfo1.previewRows or {}),
		previewColumns = CryoModule.Dictionary.join(HeroUnitInfo.previewColumns or {}, HeroUnitInfo1.previewColumns or {}),
		availableUntil = if HeroUnitInfo1.availableUntil == nil then HeroUnitInfo.availableUntil else HeroUnitInfo1.availableUntil,
		button = if FFlagAXHeroUnitActionButton then if HeroUnitInfo1.button == nil then HeroUnitInfo.button else HeroUnitInfo1.button else nil
	}
end

local function convertCarouselTemplateToItemGroupTemplate(Tbl) --[[ Line: 415 | Recovered 1 call inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy.type = "ItemGroup"
	Copy.numItemsToShow = nil
	
	return Copy
end

local function formatWidgetListStateToWidgetListInfoViewModel(p3, Default, Name, Directional)
	-- upvalues: FFlagAXNoCarouselsOnCatalogWithGamepadModule (copy), ResponsiveModule (copy), CryoModule (copy), CarouselInfo (copy), ItemGroupInfo (copy), formatWidgetTemplateAsHeroUnit (copy), mergeHeroUnitTemplates (copy), HeroUnitInfo (copy), formatWidgetTemplateAsCarousel (copy), mergeCarouselTemplates (copy), formatWidgetTemplateAsItemGroup (copy), mergeItemGroupTemplates (copy), convertCarouselTemplateToItemGroupTemplate (copy)
	local Config = { configuration = {}, widgets = {} }
	local Configuration = if p3 then p3.Configuration else nil
	local IsNotDirectionalMatch = if FFlagAXNoCarouselsOnCatalogWithGamepadModule then Directional ~= ResponsiveModule.Input.Directional else nil
	local JoinResult = if Configuration and Configuration.defaultItemCarouselTemplate then CryoModule.Dictionary.join(CarouselInfo, Configuration.defaultItemCarouselTemplate) else CarouselInfo
	local JoinResult1 = if Configuration and Configuration.defaultItemGroupTemplate then CryoModule.Dictionary.join(ItemGroupInfo, Configuration.defaultItemGroupTemplate) elseif Configuration and Configuration.defaultTemplate then CryoModule.Dictionary.join(ItemGroupInfo, Configuration.defaultTemplate) else ItemGroupInfo
	
	if p3 and p3.Details then
		for i, Detail in p3.Details do
			local Template = nil
			if FFlagAXNoCarouselsOnCatalogWithGamepadModule then
				if Detail.template.type == "Carousel" and not IsNotDirectionalMatch then
					Template = convertCarouselTemplateToItemGroupTemplate(Detail.template)
				else
					Template = Detail.template
				end
			else
				Template = nil
			end
			local Template1 = if FFlagAXNoCarouselsOnCatalogWithGamepadModule then Template else Detail.template
			local Type = Template1.type
			local IsCarousel = Type == "Carousel"
			local IsHeroUnit = Type == "HeroUnit"
			Config.widgets[i] = {
				id = Detail.id,
				type = Detail.type,
				content = Detail.content,
				tagId = Detail.tagId,
				template = if IsHeroUnit then formatWidgetTemplateAsHeroUnit(mergeHeroUnitTemplates(HeroUnitInfo, Template1), Default, Name) elseif IsCarousel then formatWidgetTemplateAsCarousel(mergeCarouselTemplates(JoinResult, Template1), Default, Name) else formatWidgetTemplateAsItemGroup(mergeItemGroupTemplates(JoinResult1, Template1), Default, Name),
				requestId = p3.RequestId
			}
		end
	end
	if Configuration then
		Config.configuration.customizedDataMap = Configuration.customizedDataMap
	end
	Config.configuration.defaultItemGroupTemplate = formatWidgetTemplateAsItemGroup(JoinResult1, Default, Name)
	Config.configuration.defaultItemCarouselTemplate = formatWidgetTemplateAsCarousel(JoinResult, Default, Name)
	
	return Config
end

return function(p4, p5, p6)
	-- upvalues: WidgetListBreakPointEnumModule (copy), FFlagAXNoCarouselsOnCatalogWithGamepadModule (copy), UseSignalStateFunction (copy), InputModeStore (copy), ReactModule (copy), getQueryStringForSearchWidgets (copy), UseSelectorFunction (copy), UseTokensFunction (copy), formatWidgetListStateToWidgetListInfoViewModel (copy)
	local Default = if p6 then p6 else WidgetListBreakPointEnumModule.Default
	local UseSignalStateResult = if FFlagAXNoCarouselsOnCatalogWithGamepadModule then UseSignalStateFunction(InputModeStore.getLastInputType) else nil
	local UseSelectorResult = UseSelectorFunction((ReactModule.useCallback(function(p7)
		-- upvalues: p4 (copy), getQueryStringForSearchWidgets (upval), p5 (copy)
		local SearchesParameter = p7.SearchesParameters[p4]
		local HasSearchKeyword: boolean = SearchesParameter and SearchesParameter.searchKeyword ~= nil
		local QueryStringForSearchWidgets = getQueryStringForSearchWidgets(SearchesParameter)
		
		return if HasSearchKeyword then p7.AvatarExperience.Common.Widgets.SearchPageWidgetInfo[QueryStringForSearchWidgets] elseif p5 then p7.AvatarExperience.Common.Widgets.ContextWidgetInfo[p5] else p7.AvatarExperience.Common.Widgets.WidgetInfo
	end, { p4, p5 })))
	local UseTokensResult = UseTokensFunction()
	
	return (ReactModule.useMemo(function()
		-- upvalues: formatWidgetListStateToWidgetListInfoViewModel (upval), UseSelectorResult (copy), Default (copy), UseTokensResult (copy), FFlagAXNoCarouselsOnCatalogWithGamepadModule (upval), UseSignalStateResult (copy)
		return (formatWidgetListStateToWidgetListInfoViewModel(UseSelectorResult, Default, UseTokensResult.Config.ColorMode.Name, if FFlagAXNoCarouselsOnCatalogWithGamepadModule then UseSignalStateResult else nil))
	end, {
		UseTokensResult.Config.ColorMode.Name,
		UseSelectorResult,
		Default,
		if FFlagAXNoCarouselsOnCatalogWithGamepadModule then UseSignalStateResult else nil
	}))
end