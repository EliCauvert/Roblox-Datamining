-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Parent.Foundation)
local _Font = Font.new("rbxasset://fonts/families/BuilderMono.json", Enum.FontWeight.Regular)

local function colorToHex(Emphasis): string --[[ Line: 44 | Recovered 3 calls inlined by the compiler ]]
	return `#{Emphasis.Color3:ToHex()}`
end

local function typographyToTextStyles(TitleMedium, Emphasis)
	-- upvalues: colorToHex (copy)
	local TitleMediumFont = TitleMedium.Font
	local Data = {
		textSize = TitleMedium.FontSize,
		color = colorToHex(Emphasis),
		transparency = Emphasis.Transparency
	}
	
	if typeof(TitleMediumFont) == "EnumItem" then
		Data.font = TitleMediumFont
		
		return Data
	end
	if typeof(TitleMediumFont) == "Font" then
		Data.fontFace = TitleMediumFont
		
		return Data
	end
	if typeof(TitleMediumFont) == "table" then
		Data.fontFace = Font.new(TitleMediumFont.Family, TitleMediumFont.Weight, TitleMediumFont.Style)
	end
	return Data
end

local function getTextSize(p1)
	return p1.FontSize
end

local function getLineHeight(p1)
	return p1.LineHeight
end

local function getColor3(p1)
	return p1.Color3
end

local function getTransparency(p1)
	return p1.Transparency
end

local function getSize(p1)
	return p1
end

return function(p1, p2)
	-- upvalues: typographyToTextStyles (copy), _Font (copy), colorToHex (copy)
	local Typography = p1.Typography
	local Content = p1.Color.Content
	local Surface = p1.DarkMode.Surface
	
	return {
		textStyles = typographyToTextStyles(Typography.BodyMedium, p2),
		headerStyles = {
			typographyToTextStyles(Typography.HeadingLarge, Content.Emphasis),
			typographyToTextStyles(Typography.HeadingMedium, Content.Emphasis),
			typographyToTextStyles(Typography.HeadingSmall, Content.Emphasis),
			typographyToTextStyles(Typography.TitleLarge, Content.Emphasis),
			typographyToTextStyles(Typography.TitleMedium, Content.Emphasis),
			(typographyToTextStyles(Typography.TitleMedium, Content.Emphasis))
		},
		codeStyles = {
			fontFace = _Font,
			textSize = Typography.BodyMedium.FontSize,
			lineHeight = Typography.BodyMedium.LineHeight,
			color = colorToHex(Content.Emphasis),
			transparency = Content.Emphasis.Transparency
		},
		codeBackgroundStyles = {
			backgroundColor3 = Surface.Surface_300.Color3,
			backgroundTransparency = Surface.Surface_300.Transparency
		},
		linkStyles = { linkColor = colorToHex(Content.Link) },
		imageStyles = {
			size = UDim2.fromOffset(p1.Size.Size_400, p1.Size.Size_400)
		}
	}
end