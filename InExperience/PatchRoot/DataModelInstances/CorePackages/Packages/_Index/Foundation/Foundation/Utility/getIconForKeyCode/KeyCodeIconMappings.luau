-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local BuilderIconsModule = require(Foundation.Parent.BuilderIcons)
local InputPlatformModule = require(Foundation.Enums.InputPlatform)
local ButtonConfig = {
	ButtonA = "PsX",
	ButtonB = "PsCircle",
	ButtonX = "PsSquare",
	ButtonY = "PsTriagle",
	ButtonL1 = "PsL1",
	ButtonL2 = "PsL2",
	ButtonL3 = "PsL3",
	ButtonR1 = "PsR1",
	ButtonR2 = "PsR2",
	ButtonR3 = "PsR3",
	Thumbstick1 = "PsStickLeft",
	Thumbstick2 = "PsStickRight",
	DPadDown = "PsDpadDown",
	DPadUp = "PsDpadUp",
	DPadLeft = "PsDpadLeft",
	DPadRight = "PsDpadRight",
	ButtonDown = "PsDpadDown",
	ButtonUp = "PsDpadUp",
	ButtonLeft = "PsDpadLeft",
	ButtonRight = "PsDpadRight"
}

local function merge(Tbl, ButtonConfig) --[[ Line: 47 | Recovered 2 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	
	for i, Value in ButtonConfig do
		Copy[i] = Value
	end
	return Copy
end

local IconKeysByPlatform = {}
local Ps4 = InputPlatformModule.PS4
IconKeysByPlatform[Ps4] = merge(ButtonConfig, {
	ButtonStart = "Ps4Options",
	ButtonSelect = "Ps4Share",
	ButtonBack = "Ps4Share"
})
local Ps5 = InputPlatformModule.PS5
IconKeysByPlatform[Ps5] = merge(ButtonConfig, {
	ButtonStart = "Ps5Options",
	ButtonSelect = "Ps5Share",
	ButtonBack = "Ps5Share"
})
IconKeysByPlatform[InputPlatformModule.Xbox] = {
	ButtonA = "XboxA",
	ButtonB = "XboxB",
	ButtonX = "XboxX",
	ButtonY = "XboxY",
	ButtonL1 = "XboxLb",
	ButtonL2 = "XboxLt",
	ButtonL3 = "XboxStickLeft",
	ButtonR1 = "XboxRb",
	ButtonR2 = "XboxRt",
	ButtonR3 = "XboxStickRight",
	ButtonStart = "XboxMenu",
	ButtonSelect = "XboxView",
	ButtonBack = "XboxView",
	Thumbstick1 = "XboxStickLeftDirectional",
	Thumbstick2 = "XboxStickRightDirectional",
	DPadDown = "XboxDpadDown",
	DPadUp = "XboxDpadUp",
	DPadLeft = "XboxDpadLeft",
	DPadRight = "XboxDpadRight",
	ButtonDown = "XboxDpadDown",
	ButtonUp = "XboxDpadUp",
	ButtonLeft = "XboxDpadLeft",
	ButtonRight = "XboxDpadRight"
}
IconKeysByPlatform[InputPlatformModule.Default] = {
	Backspace = "KeyBackspace",
	CapsLock = "KeyCapsLock",
	Escape = "SquareTextEsc",
	Return = "KeyReturn",
	KeypadEnter = "KeyReturn",
	Space = "KeySpace",
	Tab = "KeyTab",
	Down = "KeyArrowDown",
	Left = "KeyArrowLeft",
	Right = "KeyArrowRight",
	Up = "KeyArrowUp",
	LeftAlt = "KeyAlt",
	RightAlt = "KeyAlt",
	LeftControl = "KeyControl",
	RightControl = "KeyControl",
	LeftMeta = "KeyCommand",
	RightMeta = "KeyCommand",
	LeftSuper = "KeyCommand",
	RightSuper = "KeyCommand",
	LeftShift = "KeyShift",
	RightShift = "KeyShift",
	Asterisk = "KeyAsterisk",
	KeypadMultiply = "KeyAsterisk",
	Backquote = "KeyGraveAccent",
	Caret = "KeyCaret",
	Comma = "KeyComma",
	Period = "KeyPeriod",
	KeypadPeriod = "KeyPeriod",
	Quote = "KeyApostrophe",
	MouseLeftButton = "MouseButtonLeft",
	MouseMiddleButton = "MouseButtonCenter",
	MouseRightButton = "MouseButtonRight",
	MouseWheel = "MouseScrollwheel"
}

local function resolveIconAsset(p1) --[[ Line: 132 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: BuilderIconsModule (copy)
	local IconEntry = BuilderIconsModule.Icon[p1]
	
	return if typeof(IconEntry) == "string" and IconEntry ~= "" then IconEntry else nil
end

local T = {}

for i, Value in IconKeysByPlatform do
	local T1 = {}
	
	for i1, Value1 in Value do
		local ResolveIconAssetResult = resolveIconAsset(Value1)
		
		if ResolveIconAssetResult then
			T1[i1] = ResolveIconAssetResult
		end
	end
	T[i] = T1
end
local function getFallbackPlatform(Default) --[[ Line: 153 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: InputPlatformModule (copy)
	return if Default == InputPlatformModule.Default then InputPlatformModule.Xbox else InputPlatformModule.Default
end

return {
	getIconForKeyName = function(p1, p2)
		-- upvalues: T (copy), InputPlatformModule (copy), getFallbackPlatform (copy)
		local Entry = T[p2][p1]
		
		return if Entry then Entry else T[getFallbackPlatform(p2)][p1]
	end,
	iconKeysByPlatform = IconKeysByPlatform
}