-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local TModule = require(Parent.Parent.t)
local ValidateColorInfoModule = require(Parent.Core.Style.Validator.validateColorInfo)
local ValidateSelectionCursorInfoModule = require(Parent.Core.Style.Validator.validateSelectionCursorInfo)
local ValidateThemedBackgroundImageInfoModule = require(Parent.Core.Style.Validator.validateThemedBackgroundImageInfo)

return (TModule.strictInterface({
	BackgroundDefault = ValidateColorInfoModule,
	BackgroundContrast = ValidateColorInfoModule,
	BackgroundMuted = ValidateColorInfoModule,
	BackgroundUIDefault = ValidateColorInfoModule,
	BackgroundUIContrast = ValidateColorInfoModule,
	BackgroundOnHover = ValidateColorInfoModule,
	BackgroundOnPress = ValidateColorInfoModule,
	UIDefault = ValidateColorInfoModule,
	UIMuted = ValidateColorInfoModule,
	UIEmphasis = ValidateColorInfoModule,
	ContextualPrimaryDefault = ValidateColorInfoModule,
	ContextualPrimaryOnHover = ValidateColorInfoModule,
	ContextualPrimaryContent = ValidateColorInfoModule,
	SystemPrimaryDefault = ValidateColorInfoModule,
	SystemPrimaryOnHover = ValidateColorInfoModule,
	SystemPrimaryContent = ValidateColorInfoModule,
	SecondaryDefault = ValidateColorInfoModule,
	SecondaryOnHover = ValidateColorInfoModule,
	SecondaryContent = ValidateColorInfoModule,
	IconDefault = ValidateColorInfoModule,
	IconEmphasis = ValidateColorInfoModule,
	IconOnHover = ValidateColorInfoModule,
	TextEmphasis = ValidateColorInfoModule,
	TextDefault = ValidateColorInfoModule,
	TextMuted = ValidateColorInfoModule,
	TextLink = ValidateColorInfoModule,
	Divider = ValidateColorInfoModule,
	Overlay = ValidateColorInfoModule,
	DropShadow = ValidateColorInfoModule,
	NavigationBar = ValidateColorInfoModule,
	PlaceHolder = ValidateColorInfoModule,
	OnlineStatus = ValidateColorInfoModule,
	OfflineStatus = ValidateColorInfoModule,
	Success = ValidateColorInfoModule,
	Alert = ValidateColorInfoModule,
	Badge = ValidateColorInfoModule,
	BadgeContent = ValidateColorInfoModule,
	SelectionCursor = ValidateSelectionCursorInfoModule,
	PlayerBackgroundDefault = ValidateThemedBackgroundImageInfoModule,
	ItemBackgroundDefault = ValidateThemedBackgroundImageInfoModule
}))