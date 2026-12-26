-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("GameCollections").Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local FoundationModule = require(Parent.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local Images = UIBloxModule.App.ImageSet.Images
local UseCursorFunction = UIBloxModule.App.SelectionCursor.useCursor
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FFlagSduiComponentsUseFoundationTokens = require(Parent.SharedFlags).FFlagSduiComponentsUseFoundationTokens
local IconsNavigationPushRight = Images["icons/navigation/pushRight"]

function SeeAllTile(p1)
	-- upvalues: FFlagSduiComponentsUseFoundationTokens (copy), UseTokensFunction (copy), UseDesignTokensFunction (copy), UseLocalizationFunction (copy), UseCursorFunction (copy), IconsNavigationPushRight (copy), ReactModule (copy), ImageSetLabel (copy), NormalizeFontFaceFunction (copy)
	local Size = p1.size
	local LayoutOrder = p1.layoutOrder
	local UseTokensResult = if FFlagSduiComponentsUseFoundationTokens then UseTokensFunction() else UseDesignTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({ seeAll = "Feature.Home.ActionSeeAll" })
	local _UDim = UDim.new(0, UseTokensResult.Size.Size_200)
	local UseCursorResult = UseCursorFunction(_UDim)
	local TitleLarge = UseTokensResult.Typography.TitleLarge
	local Size900 = UseTokensResult.Size.Size_900
	
	return ReactModule.createElement("TextButton", {
		AutoButtonColor = false,
		Text = "",
		Size = Size,
		LayoutOrder = LayoutOrder,
		BackgroundTransparency = UseTokensResult.Color.Surface.Surface_300.Transparency,
		BackgroundColor3 = UseTokensResult.Color.Surface.Surface_300.Color3,
		[ReactModule.Event.Activated] = p1.onActivated,
		SelectionImageObject = UseCursorResult
	}, {
		UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim }),
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, UseTokensResult.Size.Size_100)
		}),
		Icon = ReactModule.createElement(ImageSetLabel, {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.fromOffset(Size900, Size900),
			Image = p1.icon or IconsNavigationPushRight,
			ImageColor3 = UseTokensResult.Color.Content.Emphasis.Color3,
			ImageTransparency = UseTokensResult.Color.Content.Emphasis.Transparency
		}),
		Title = ReactModule.createElement("TextLabel", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Text = p1.title or UseLocalizationResult.seeAll,
			Size = UDim2.new(1, 0, 0, TitleLarge.FontSize),
			TextXAlignment = Enum.TextXAlignment.Center,
			FontFace = NormalizeFontFaceFunction(TitleLarge.Font),
			TextSize = TitleLarge.FontSize,
			TextColor3 = UseTokensResult.Color.Content.Emphasis.Color3,
			TextTruncate = Enum.TextTruncate.AtEnd
		})
	})
end

return SeeAllTile