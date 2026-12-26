-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Properties = { Transparency = 0, Color = Color3.fromRGB(255, 0, 255) }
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
	BadgeContent = Properties
}
local Body = {
	RelativeSize = 1,
	RelativeMinSize = 1,
	Font = Enum.Font.GothamSemibold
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
		Footer = Body
	}
}