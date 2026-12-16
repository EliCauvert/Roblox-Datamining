local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.Foundation)
local FFlagBuildExperienceChatPerfOptModule = require(BuildExperience.Flags.FFlagBuildExperienceChatPerfOpt)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local GetMarkdownRendererProps = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.getMarkdownRendererProps else nil
local _Font = Font.new("rbxasset://fonts/families/BuilderMono.json", Enum.FontWeight.Regular)

local function _(p1): string
	return `#{p1.Color3:ToHex()}`
end

local function typographyToTextStyles(TitleMedium, Emphasis)
	local TitleMediumFont = TitleMedium.Font
	local config = {
		textSize = TitleMedium.FontSize,
		color = `#{Emphasis.Color3:ToHex()}`,
		transparency = Emphasis.Transparency
	}
	
	if typeof(TitleMediumFont) == "EnumItem" then
		config.font = TitleMediumFont
		
		return config
	end
	if typeof(TitleMediumFont) == "Font" then
		config.fontFace = TitleMediumFont
		
		return config
	end
	if typeof(TitleMediumFont) == "table" then
		config.fontFace = Font.new(TitleMediumFont.Family, TitleMediumFont.Weight, TitleMediumFont.Style)
	end
	return config
end

local _ = function(p1)
	return p1.FontSize
end

local _ = function(p1)
	return p1.LineHeight
end

local _ = function(p1)
	return p1.Color3
end

local _ = function(p1)
	return p1.Transparency
end

local _ = function(p1)
	return p1
end

local self = if FFlagBuildExperienceChatPerfOptModule then setmetatable({}, { __mode = "k" }) else nil

return function(Key, Key1)
	-- upvalues: FFlagBuildExperienceChatPerfOptModule (copy), self (copy), FFlagBuildExperienceUseBuildUIModule (copy), GetMarkdownRendererProps (copy), typographyToTextStyles (copy), _Font (copy)
	if FFlagBuildExperienceChatPerfOptModule and self ~= nil then
		local SelfEntry = self[Key]
		
		if SelfEntry ~= nil then
			local SelfEntry1 = SelfEntry[Key1]
			
			if SelfEntry1 ~= nil then
				return SelfEntry1
			end
		end
	end
	local config = nil
	if FFlagBuildExperienceUseBuildUIModule and GetMarkdownRendererProps ~= nil then
		config = GetMarkdownRendererProps(Key, Key1)
	else
		local Typography = Key.Typography
		local Content = Key.Color.Content
		local Surface = Key.DarkMode.Surface
		config = {
			textStyles = typographyToTextStyles(Typography.BodyMedium, Key1),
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
				color = `#{Content.Emphasis.Color3:ToHex()}`,
				transparency = Content.Emphasis.Transparency
			},
			codeBackgroundStyles = {
				backgroundColor3 = Surface.Surface_300.Color3,
				backgroundTransparency = Surface.Surface_300.Transparency
			},
			linkStyles = { linkColor = `#{Content.Link.Color3:ToHex()}` },
			imageStyles = {
				size = UDim2.fromOffset(Key.Size.Size_400, Key.Size.Size_400)
			}
		}
	end
	if FFlagBuildExperienceChatPerfOptModule and self ~= nil then
		local SelfEntry = self[Key]
		
		if SelfEntry == nil then
			SelfEntry = setmetatable({}, { __mode = "k" })
			self[Key] = SelfEntry
		end
		SelfEntry[Key1] = config
	end
	return config
end