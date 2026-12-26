-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependenciesModule = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependenciesModule.Roact
local Cryo = InGameMenuDependenciesModule.Cryo
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local FoundationModule = require(CorePackages.Packages.Foundation)
local T = InGameMenuDependenciesModule.t
local WithStyleFunction = UIBloxModule.Core.Style.withStyle
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local GlobalConfigModule = require(script.Parent.Parent.Parent.GlobalConfig)
local HeadingLargeInfo = {
	Title = "HeadingLarge",
	Header1 = "HeadingSmall",
	Header2 = "TitleLarge",
	SubHeader1 = "TitleLarge",
	Body = "BodyLarge",
	CaptionHeader = "CaptionMedium",
	CaptionSubHeader = "CaptionMedium",
	CaptionBody = "BodySmall",
	Footer = "CaptionSmall"
}
local StrictInterfaceResult = T.strictInterface({
	themeKey = T.optional(T.string),
	fontKey = T.optional(T.string),
	AnchorPoint = T.optional(T.Vector2),
	LayoutOrder = T.optional(T.integer),
	Position = T.optional(T.UDim2),
	Size = T.optional(T.UDim2),
	Text = T.string,
	TextColor3 = T.optional(T.Color3),
	TextTransparency = T.optional(T.numberConstrained(0, 1)),
	TextWrapped = T.optional(T.boolean),
	TextXAlignment = T.optional(T.enum(Enum.TextXAlignment)),
	TextYAlignment = T.optional(T.enum(Enum.TextYAlignment)),
	TextTruncate = T.optional(T.enum(Enum.TextTruncate)),
	Visible = T.optional(T.boolean),
	ZIndex = T.optional(T.integer),
	AutomaticSize = T.optional(T.enum(Enum.AutomaticSize)),
	[Roact.Children] = T.optional(T.table)
})

return function(p1)
	-- upvalues: GlobalConfigModule (copy), StrictInterfaceResult (copy), WithStyleFunction (copy), Cryo (copy), NormalizeFontFaceFunction (copy), HeadingLargeInfo (copy), Roact (copy)
	if GlobalConfigModule.propValidation then
		assert(StrictInterfaceResult(p1))
	end
	return WithStyleFunction(function(p2)
		-- upvalues: p1 (copy), Cryo (upval), NormalizeFontFaceFunction (upval), HeadingLargeInfo (upval), Roact (upval)
		local ThemeEntry = p2.Theme[p1.themeKey or "TextDefault"]
		local JoinResult = Cryo.Dictionary.join({
			TextColor3 = ThemeEntry.Color,
			TextTransparency = ThemeEntry.Transparency
		}, p1, {
			BackgroundTransparency = 1,
			fontKey = Cryo.None,
			themeKey = Cryo.None,
			Font = Cryo.None,
			FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography[HeadingLargeInfo[p1.fontKey or "Body"]].Font),
			TextSize = p2.Font[p1.fontKey or "Body"].RelativeSize * p2.Font.BaseSize
		})
		
		return Roact.createElement("TextLabel", JoinResult)
	end)
end