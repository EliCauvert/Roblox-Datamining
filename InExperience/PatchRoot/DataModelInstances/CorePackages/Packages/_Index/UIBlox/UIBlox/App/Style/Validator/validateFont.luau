-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local TModule = require(Parent.Parent.t)
local ValidateFontInfoModule = require(Parent.Core.Style.Validator.validateFontInfo)
local StrictInterfaceResult = TModule.strictInterface({
	BaseSize = TModule.numberMinExclusive(0),
	Title = ValidateFontInfoModule,
	Header1 = ValidateFontInfoModule,
	Header2 = ValidateFontInfoModule,
	SubHeader1 = ValidateFontInfoModule,
	Body = ValidateFontInfoModule,
	CaptionHeader = ValidateFontInfoModule,
	CaptionSubHeader = ValidateFontInfoModule,
	CaptionBody = ValidateFontInfoModule,
	Footer = ValidateFontInfoModule
})
local StrictInterfaceResult1 = TModule.strictInterface({
	BaseSize = TModule.numberMinExclusive(0),
	Title = ValidateFontInfoModule,
	Header1 = ValidateFontInfoModule,
	Header2 = ValidateFontInfoModule,
	SubHeader1 = ValidateFontInfoModule,
	Body = ValidateFontInfoModule,
	CaptionHeader = ValidateFontInfoModule,
	CaptionSubHeader = ValidateFontInfoModule,
	CaptionBody = ValidateFontInfoModule,
	Footer = ValidateFontInfoModule,
	HeadingLarge = ValidateFontInfoModule,
	HeadingSmall = ValidateFontInfoModule,
	TitleLarge = ValidateFontInfoModule,
	BodyLarge = ValidateFontInfoModule,
	CaptionLarge = ValidateFontInfoModule,
	BodySmall = ValidateFontInfoModule,
	CaptionSmall = ValidateFontInfoModule
})

return TModule.union(StrictInterfaceResult, StrictInterfaceResult1)