-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local PlatformModule = require(script.Parent.Platform)
local IconModule = require(script.Parent.Parent.Icon)

local function merge(ButtonInfo, List) --[[ Line: 4 | Recovered 2 calls inlined by the compiler ]]
	for i, Value in List do
		ButtonInfo[i] = Value
	end
	return ButtonInfo
end

local ButtonInfo = {
	ButtonA = IconModule.PsX,
	ButtonB = IconModule.PsCircle,
	ButtonX = IconModule.PsSquare,
	ButtonY = IconModule.PsTriagle,
	ButtonL1 = IconModule.PsL1,
	ButtonL2 = IconModule.PsL2,
	ButtonL3 = IconModule.PsL3,
	ButtonR1 = IconModule.PsR1,
	ButtonR2 = IconModule.PsR2,
	ButtonR3 = IconModule.PsR3,
	Thumbstick1 = IconModule.PsStickLeft,
	Thumbstick2 = IconModule.PsStickRight,
	DPadDown = IconModule.PsDpadDown,
	DPadUp = IconModule.PsDpadUp,
	DPadLeft = IconModule.PsDpadLeft,
	DPadRight = IconModule.PsDpadRight
}
local Module = {}
local Ps4 = PlatformModule.PS4
Module[Ps4] = merge(ButtonInfo, {
	ButtonStart = IconModule.Ps4Options,
	ButtonSelect = IconModule.Ps4Share
})
local Ps5 = PlatformModule.PS5
Module[Ps5] = merge(ButtonInfo, {
	ButtonStart = IconModule.Ps5Options,
	ButtonSelect = IconModule.Ps5Share
})
Module[PlatformModule.Xbox] = {
	ButtonA = IconModule.XboxA,
	ButtonB = IconModule.XboxB,
	ButtonX = IconModule.XboxX,
	ButtonY = IconModule.XboxY,
	ButtonL1 = IconModule.XboxLb,
	ButtonL2 = IconModule.XboxLt,
	ButtonL3 = IconModule.XboxStickLeft,
	ButtonR1 = IconModule.XboxRb,
	ButtonR2 = IconModule.XboxRt,
	ButtonR3 = IconModule.XboxStickRight,
	ButtonStart = IconModule.XboxMenu,
	ButtonSelect = IconModule.XboxView,
	Thumbstick1 = IconModule.XboxStickLeftDirectional,
	Thumbstick2 = IconModule.XboxStickRightDirectional,
	DPadDown = IconModule.XboxDpadDown,
	DPadUp = IconModule.XboxDpadUp,
	DPadLeft = IconModule.XboxDpadLeft,
	DPadRight = IconModule.XboxDpadRight
}
Module[PlatformModule.Default] = {
	LeftAlt = IconModule.KeyAlt,
	RightAlt = IconModule.KeyAlt,
	Down = IconModule.KeyArrowDown,
	Up = IconModule.KeyArrowUp,
	Left = IconModule.KeyArrowLeft,
	Right = IconModule.KeyArrowRight,
	Asterisk = IconModule.KeyAsterisk,
	Backspace = IconModule.KeyBackspace,
	CapsLock = IconModule.KeyCapsLock,
	Caret = IconModule.KeyCaret,
	Comma = IconModule.KeyComma,
	LeftControl = IconModule.KeyControl,
	RightControl = IconModule.KeyControl,
	Backquote = IconModule.KeyGraveAccent,
	Period = IconModule.KeyPeriod,
	Return = IconModule.KeyReturn,
	LeftShift = IconModule.KeyShift,
	RightShift = IconModule.KeyShift,
	Space = IconModule.KeySpace,
	Tab = IconModule.KeyTab,
	Thumbstick1Down = IconModule.GenericStickLDown,
	Thumbstick1Left = IconModule.GenericStickLLeft,
	Thumbstick1Right = IconModule.GenericStickLRight,
	Thumbstick1Up = IconModule.GenericStickLUp,
	Thumbstick2Down = IconModule.GenericStickRDown,
	Thumbstick2Left = IconModule.GenericStickRLeft,
	Thumbstick2Right = IconModule.GenericStickRRight,
	Thumbstick2Up = IconModule.GenericStickRUp
}

return Module