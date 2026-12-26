-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local _ = require(Foundation.Enums.InputPlatform)
local GetIconForKeyCodeModule = require(Foundation.Utility.getIconForKeyCode)
local T = {}

for _, EnumItem in Enum.KeyCode:GetEnumItems() do
	T[EnumItem.Name] = EnumItem
end
local RightConfig = {
	RightAlt = "LeftAlt",
	RightControl = "LeftControl",
	RightMeta = "LeftMeta",
	RightShift = "LeftShift",
	RightSuper = "LeftSuper"
}
local Config = {
	BackSlash = "\\",
	Backquote = "`",
	Comma = ",",
	Equals = "=",
	LeftBracket = "[",
	Minus = "-",
	PageDown = "Page Down",
	PageUp = "Page Up",
	Period = ".",
	Quote = "'",
	RightBracket = "]",
	Semicolon = ";",
	Slash = "/",
	QuotedDouble = "\"",
	Hash = "#",
	Dollar = "$",
	Percent = "%",
	Ampersand = "&",
	LeftParenthesis = "(",
	RightParenthesis = ")",
	Plus = "+",
	LessThan = "<",
	GreaterThan = ">",
	Question = "?",
	At = "@",
	Underscore = "_",
	Colon = ":",
	Pipe = "|",
	LeftCurly = "{",
	RightCurly = "}",
	Tilde = "~",
	Euro = "€",
	MouseLeftButton = "Left mouse button",
	MouseMiddleButton = "Middle mouse button",
	MouseRightButton = "Right mouse button",
	MouseWheel = "Mouse wheel",
	Thumbstick1Up = "Left stick up",
	Thumbstick1Down = "Left stick down",
	Thumbstick1Left = "Left stick left",
	Thumbstick1Right = "Left stick right",
	Thumbstick2Up = "Right stick up",
	Thumbstick2Down = "Right stick down",
	Thumbstick2Left = "Right stick left",
	Thumbstick2Right = "Right stick right"
}
local Set = {
	MouseDelta = true,
	MousePosition = true,
	None = true,
	TouchPosition = true,
	TrackpadPan = true,
	TrackpadPinch = true,
	Unknown = true
}

local function isGamepadKeyCode(KeyCode): boolean --[[ Line: 93 | Recovered 1 call inlined by the compiler ]]
	local Name = KeyCode.Name
	
	return Name:match("^Button") ~= nil or Name:match("^DPad") ~= nil or Name:match("^Thumbstick") ~= nil
end

local function normalizeModifier(p1) --[[ Line: 98 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RightConfig (copy), T (copy)
	local RightSetting = RightConfig[p1.Name]
	
	return if RightSetting == nil then p1 else T[RightSetting] or p1
end

local function getStringForKeyCode(p1)
	-- upvalues: UserInputService (copy)
	local Success, Result = pcall(function()
		-- upvalues: UserInputService (upval), p1 (copy)
		return UserInputService:GetStringForKeyCode(p1)
	end)
	
	return if Success and typeof(Result) == "string" and Result ~= "" then Result else nil
end

return {
	isNonDisplayable = function(p1): boolean
		-- upvalues: Set (copy)
		return Set[p1.Name] == true
	end,
	resolveKey = function(p1, p2)
		-- upvalues: Set (copy), RightConfig (copy), T (copy), GetIconForKeyCodeModule (copy), Config (copy), UserInputService (copy), normalizeModifier (copy), isGamepadKeyCode (copy)
		if Set[p1.Name] == true then
			return nil
		end
		local NormalizeModifierResult = normalizeModifier(p1)
		local IconForKeyCodeModule = GetIconForKeyCodeModule(NormalizeModifierResult, p2)
		
		if IconForKeyCodeModule then
			local IsGamepadKeyCode: boolean = isGamepadKeyCode(NormalizeModifierResult)
			
			return if IsGamepadKeyCode then { kind = "GamepadIcon", icon = IconForKeyCodeModule } else { kind = "Icon", icon = IconForKeyCodeModule }
		end
		local Setting = Config[NormalizeModifierResult.Name]
		
		if Setting then
			return { kind = "Text", text = Setting }
		else
			local Success, Result = pcall(function()
				-- upvalues: UserInputService (upval), NormalizeModifierResult (copy)
				return UserInputService:GetStringForKeyCode(NormalizeModifierResult)
			end)
			
			return {
				kind = "Text",
				text = (if Success and typeof(Result) == "string" and Result ~= "" then Result else nil) or NormalizeModifierResult.Name
			}
		end
	end
}