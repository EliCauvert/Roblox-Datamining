-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Properties = { Transparency = 0, Color = Color3.fromRGB(0, 0, 0) }
local Properties1 = {
	Transparency = 0,
	Image = "",
	Color = Color3.fromRGB(0, 0, 0)
}
local Theme = {
	BackgroundDefault = Properties,
	BackgroundContrast = Properties,
	BackgroundMuted = Properties,
	BackgroundUIDefault = Properties,
	BackgroundUIContrast = Properties,
	BackgroundOnHover = Properties,
	BackgroundOnPress = Properties,
	UIDefault = Properties,
	UIMuted = Properties,
	UIEmphasis = Properties,
	ContextualPrimaryDefault = Properties,
	ContextualPrimaryOnHover = Properties,
	ContextualPrimaryContent = Properties,
	SystemPrimaryDefault = Properties,
	SystemPrimaryOnHover = Properties,
	SystemPrimaryContent = Properties,
	SecondaryDefault = Properties,
	SecondaryOnHover = Properties,
	SecondaryContent = Properties,
	IconDefault = Properties,
	IconEmphasis = Properties,
	IconOnHover = Properties,
	TextEmphasis = Properties,
	TextDefault = Properties,
	TextMuted = Properties,
	TextLink = Properties,
	Divider = Properties,
	Overlay = Properties,
	DropShadow = Properties,
	NavigationBar = Properties,
	PlaceHolder = Properties,
	OnlineStatus = Properties,
	OfflineStatus = Properties,
	Success = Properties,
	Alert = Properties,
	Badge = Properties,
	BadgeContent = Properties,
	SelectionCursor = {
		Transparency = 0,
		GradientRotationSpeed = 2,
		Color = Color3.new(0.086, 0.678, 0.847),
		AnimatedColor = Color3.new(1, 1, 1),
		GradientColorSequence = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.new(0.514, 0.82, 0.992)),
			ColorSequenceKeypoint.new(1, Color3.new(0.086, 0.678, 0.847))
		}),
		GradientTransparencySequence = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 0)
		})
	},
	PlayerBackgroundDefault = Properties1,
	ItemBackgroundDefault = Properties1
}
local Body = {
	RelativeSize = 1,
	RelativeMinSize = 1,
	Font = Enum.Font.GothamMedium
}

return {
	Theme = Theme,
	Font = {
		BaseSize = 10,
		Title = Body,
		Header1 = Body,
		Header2 = Body,
		SubHeader1 = Body,
		Body = Body,
		CaptionHeader = Body,
		CaptionSubHeader = Body,
		CaptionBody = Body,
		Footer = Body,
		HeadingLarge = Body,
		HeadingSmall = Body,
		TitleLarge = Body,
		BodyLarge = Body,
		CaptionLarge = Body,
		BodySmall = Body,
		CaptionSmall = Body
	},
	Settings = { PreferredTransparency = 0.56, ReducedMotion = true }
}