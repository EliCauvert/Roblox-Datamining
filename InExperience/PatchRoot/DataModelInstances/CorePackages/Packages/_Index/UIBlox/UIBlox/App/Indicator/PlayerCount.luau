-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local App = script:FindFirstAncestor("App")
local Parent = App.Parent
local ReactModule = require(Parent.Parent.React)
local _ = require(App.ImageSet.ImagesTypes)
local IconSizeModule = require(App.ImageSet.Enum.IconSize)
local GetIconSizeModule = require(App.ImageSet.getIconSize)
local StatWidgetModule = require(App.Indicator.StatWidget)
local _ = require(App.Style.Fonts)
local UseStyleModule = require(Parent.Core.Style.useStyle)
local GetTextSizeModule = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyleModule = require(Parent.Core.Text.GetFontFromFontStyle)
local UIBloxConfigModule = require(Parent.UIBloxConfig)
local _ = require(Parent.App.Style.StyleTypes)
local IconSizeModule1 = GetIconSizeModule(IconSizeModule.Large)

local function getTextWidth(CountText, CaptionHeader, p1) --[[ Line: 33 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: GetFontFromFontStyleModule (copy), GetTextSizeModule (copy)
	return GetTextSizeModule(CountText, CaptionHeader.RelativeSize * p1.Font.BaseSize, GetFontFromFontStyleModule(CaptionHeader), (Vector2.new(10000, 10000))).X
end

local function getMeasuredSectionWidth(p1, p2): number
	-- upvalues: UIBloxConfigModule (copy), GetIconSizeModule (copy), IconSizeModule (copy), IconSizeModule1 (copy), GetFontFromFontStyleModule (copy), GetTextSizeModule (copy), getTextWidth (copy)
	local IconSizeModule2 = if UIBloxConfigModule.enableScalingForSomeEdpIcons then GetIconSizeModule(IconSizeModule.Large, p2) else IconSizeModule1
	local Title = p2.Font.Title
	local CaptionHeader = p2.Font.CaptionHeader
	
	return math.max(getTextWidth(p1.countText, Title, p2), getTextWidth(p1.labelText, CaptionHeader, p2)) + IconSizeModule2 + 12
end

return function(p1)
	-- upvalues: UseStyleModule (copy), UIBloxConfigModule (copy), GetIconSizeModule (copy), IconSizeModule (copy), IconSizeModule1 (copy), GetFontFromFontStyleModule (copy), GetTextSizeModule (copy), ReactModule (copy), StatWidgetModule (copy), getTextWidth (copy)
	local UseStyleModuleResult = UseStyleModule()
	local CountLeft = p1.countLeft
	local IconSizeModule2 = if UIBloxConfigModule.enableScalingForSomeEdpIcons then GetIconSizeModule(IconSizeModule.Large, UseStyleModuleResult) else IconSizeModule1
	local Title = UseStyleModuleResult.Font.Title
	local CaptionHeader = UseStyleModuleResult.Font.CaptionHeader
	local NewLargest = math.max(getTextWidth(CountLeft.countText, Title, UseStyleModuleResult), getTextWidth(CountLeft.labelText, CaptionHeader, UseStyleModuleResult)) + IconSizeModule2 + 12
	local CountRight = p1.countRight
	local IconSizeModule3 = if UIBloxConfigModule.enableScalingForSomeEdpIcons then GetIconSizeModule(IconSizeModule.Large, UseStyleModuleResult) else IconSizeModule1
	local Title1 = UseStyleModuleResult.Font.Title
	local CaptionHeader1 = UseStyleModuleResult.Font.CaptionHeader
	local XScale = NewLargest / (NewLargest + (math.max(getTextWidth(CountRight.countText, Title1, UseStyleModuleResult), getTextWidth(CountRight.labelText, CaptionHeader1, UseStyleModuleResult)) + IconSizeModule3 + 12))
	local CountLeft1 = p1.countLeft
	local CountRight1 = p1.countRight
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		LayoutOrder = p1.layoutOrder,
		AutomaticSize = Enum.AutomaticSize.Y
	}, {
		LeftSection = ReactModule.createElement(StatWidgetModule, {
			layoutOrder = 1,
			countText = CountLeft1.countText,
			labelText = CountLeft1.labelText,
			icon = CountLeft1.icon,
			position = UDim2.new(0, 0, 0, 0),
			anchorPoint = Vector2.new(0, 0),
			size = UDim2.new(XScale, 0, 1, 0),
			horizontalAlignment = Enum.HorizontalAlignment.Left,
			styleProps = if UIBloxConfigModule.enableScalingForSomeEdpIcons then {
				iconSize = math.floor((GetIconSizeModule(IconSizeModule.Large, UseStyleModuleResult)))
			} else nil
		}),
		RightSection = ReactModule.createElement(StatWidgetModule, {
			layoutOrder = 2,
			countText = CountRight1.countText,
			labelText = CountRight1.labelText,
			icon = CountRight1.icon,
			position = UDim2.new(1, 0, 0, 0),
			anchorPoint = Vector2.new(1, 0),
			size = UDim2.new(1 - XScale, 0, 1, 0),
			horizontalAlignment = Enum.HorizontalAlignment.Right,
			styleProps = if UIBloxConfigModule.enableScalingForSomeEdpIcons then {
				iconSize = math.floor((GetIconSizeModule(IconSizeModule.Large, UseStyleModuleResult)))
			} else nil
		})
	})
end