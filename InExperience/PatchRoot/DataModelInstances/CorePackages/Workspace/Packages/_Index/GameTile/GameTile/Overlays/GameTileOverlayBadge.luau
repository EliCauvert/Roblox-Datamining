-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script:FindFirstAncestor("GameTile").Parent
local FoundationModule = require(Parent.Foundation)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local Icon = FoundationModule.Icon
local IconSize = FoundationModule.Enums.IconSize
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local ReactModule = require(Parent.React)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local T = {}

return ReactModule.memo(function(Frame)
	-- upvalues: T (copy), UseTokensFunction (copy), ReactModule (copy), GetTextSizeFunction (copy), Icon (copy), IconSize (copy), NormalizeFontFaceFunction (copy)
	local Icons = Frame.icons or T
	local Text = Frame.text or ""
	local Enabled = #Icons > 0
	local Enabled1 = #Text > 0
	local UseTokensResult = UseTokensFunction()
	local BackgroundColorStyle = Frame.styleOptions and Frame.styleOptions.backgroundColorStyle or UseTokensResult.Color.Extended.White.White_90
	local ContentColorStyle = Frame.styleOptions and Frame.styleOptions.contentColorStyle or UseTokensResult.LightMode.Content.Emphasis
	local CornerRadius = Frame.styleOptions and Frame.styleOptions.cornerRadius or UDim.new(1, 0)
	local Size200 = if Enabled1 or #Icons > 1 then UseTokensResult.Size.Size_200 else UseTokensResult.Size.Size_150
	local VerticalPadding = Frame.styleOptions and Frame.styleOptions.verticalPadding or UseTokensResult.Size.Size_150
	local XSmall = UseTokensResult.Padding.XSmall
	local TitleSmall = UseTokensResult.Typography.TitleSmall
	local Size400 = UseTokensResult.Size.Size_400
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Enabled1 (copy), GetTextSizeFunction (upval), Text (copy), TitleSmall (copy)
		return if Enabled1 then GetTextSizeFunction(Text, TitleSmall.FontSize, TitleSmall.Font, Vector2.new(math.huge, math.huge)) else Vector2.new(0, 0)
	end, { Text, Enabled1, TitleSmall.FontSize, TitleSmall.Font })
	
	if not Enabled1 and not Enabled then
		return nil
	end
	local Data = {
		Padding = ReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, VerticalPadding),
			PaddingLeft = UDim.new(0, Size200),
			PaddingBottom = UDim.new(0, VerticalPadding),
			PaddingRight = UDim.new(0, Size200)
		}),
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, XSmall)
		})
	}
	local NewSize = 0
	
	for LayoutOrder, Icon1 in Icons do
		Data[`Icon{LayoutOrder}`] = ReactModule.createElement(Icon, {
			LayoutOrder = LayoutOrder,
			name = Icon1,
			size = IconSize.Small,
			style = ContentColorStyle
		})
		NewSize += Size400 + XSmall
	end
	if Enabled1 then
		Data.BadgeText = ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			TextWrapped = false,
			LayoutOrder = #Icons + 1,
			Size = UDim2.fromOffset(UseMemoResult.X, UseMemoResult.Y),
			Text = Text,
			TextColor3 = ContentColorStyle.Color3,
			FontFace = NormalizeFontFaceFunction(TitleSmall.Font),
			TextSize = TitleSmall.FontSize,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd
		}, {
			UISizeConstraint = ReactModule.createElement("UISizeConstraint", {
				MaxSize = Frame.maxWidthBinding:map(function(p1)
					-- upvalues: Size200 (copy), NewSize (ref)
					local SizeDelta = p1 - 2 * Size200 - NewSize
					
					return if SizeDelta > 0 then Vector2.new(SizeDelta, math.huge) else nil
				end)
			})
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundColor3 = BackgroundColorStyle.Color3,
		BackgroundTransparency = BackgroundColorStyle.Transparency,
		Position = Frame.Position,
		AnchorPoint = Frame.AnchorPoint,
		AutomaticSize = Enum.AutomaticSize.XY
	}, {
		Corner = ReactModule.createElement("UICorner", { CornerRadius = CornerRadius }),
		BadgeContent = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY
		}, Data)
	})
end)