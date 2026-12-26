-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Core = Parent.Core
local Parent1 = Parent.Parent
local NormalizeFontFaceFunction = require(Parent1.Foundation).Utility.normalizeFontFace
local ReactModule = require(Parent1.React)
local UseStyleModule = require(Core.Style.useStyle)
local UseTextSizeOffsetModule = require(Parent.Core.Style.useTextSizeOffset)
local _ = require(Parent.App.Style.Fonts)
local _ = require(Parent.App.Style.StyleTypes)
local SetDefaultModule = require(Parent.Utility.setDefault)

return function(p1)
	-- upvalues: UseStyleModule (copy), UseTextSizeOffsetModule (copy), SetDefaultModule (copy), ReactModule (copy), NormalizeFontFaceFunction (copy)
	local UseStyleModuleResult = UseStyleModule()
	local Settings = UseStyleModuleResult.Settings
	local UseTextSizeOffsetModuleResult = UseTextSizeOffsetModule()
	local A: number = if Settings.ReducedMotion then 6 else 8
	local ContentTitle: string = p1.contentTitle
	local ContentFooter = p1.contentFooter
	local SetDefaultModuleResult: number = SetDefaultModule(p1.textLineCount, 2)
	local SetDefaultModuleResult1 = SetDefaultModule(p1.hasSidePadding, true)
	local Offset = nil
	local Offset1 = nil
	local Offset2 = nil
	local Offset3 = nil
	
	if p1.outerPadding == nil or type(p1.outerPadding) == "number" then
		local SetDefaultModuleResult2 = SetDefaultModule(p1.outerPadding, A)
		Offset1 = SetDefaultModuleResult2
		Offset = SetDefaultModuleResult2
		Offset2 = SetDefaultModuleResult2
		Offset3 = SetDefaultModuleResult2
	else
		Offset1 = SetDefaultModule(p1.outerPadding.Left, A)
		Offset = SetDefaultModule(p1.outerPadding.Right, A)
		Offset2 = SetDefaultModule(p1.outerPadding.Top, A)
		Offset3 = SetDefaultModule(p1.outerPadding.Bottom, A)
	end
	local SetDefaultModuleResult3 = SetDefaultModule(p1.titlePadding, A)
	local PanelHeight = p1.panelHeight
	local FooterHeight = p1.footerHeight
	local UseStyleModuleResultFont = UseStyleModuleResult.Font
	local SetDefaultModuleResult4 = SetDefaultModule(p1.titleFont, UseStyleModuleResultFont.Header2)
	local Theme = UseStyleModuleResult.Theme
	local ScaledBaseSize = (UseStyleModuleResultFont.BaseSize + UseTextSizeOffsetModuleResult) * SetDefaultModuleResult4.RelativeSize * SetDefaultModuleResult
	local TextEmphasis = Theme.TextEmphasis
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(UDim.new(1, 0), PanelHeight)
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, SetDefaultModuleResult3)
		}),
		Padding = ReactModule.createElement("UIPadding", {
			PaddingLeft = if SetDefaultModuleResult1 then UDim.new(0, Offset1) else nil,
			PaddingRight = if SetDefaultModuleResult1 then UDim.new(0, Offset) else nil,
			PaddingTop = UDim.new(0, Offset2),
			PaddingBottom = UDim.new(0, Offset3)
		}),
		TitleText = if SetDefaultModuleResult > 0 and ContentTitle and string.len(ContentTitle) > 0 then ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			TextWrapped = true,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Text = ContentTitle,
			FontFace = NormalizeFontFaceFunction(SetDefaultModuleResult4.Font),
			TextSize = UseStyleModuleResultFont.BaseSize * SetDefaultModuleResult4.RelativeSize,
			TextTransparency = TextEmphasis.Transparency,
			TextColor3 = TextEmphasis.Color,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top
		}, {
			UISizeConstraint = ReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(math.huge, ScaledBaseSize) })
		}) else nil,
		ContentFooter = if ContentFooter then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			Size = UDim2.new(UDim.new(1, 0), FooterHeight)
		}, { ContentFooter }) else nil
	})
end