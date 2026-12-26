-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent.Parent
local ReactModule = require(Parent1.React)
local NormalizeFontFaceFunction = require(Parent1.Foundation).Utility.normalizeFontFace
local EmojiModule = require(Parent.Enum.Emoji)
local ConstantsModule = require(Parent.constants)

local function getEmojiString(Emoji) --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EmojiModule (copy), ConstantsModule (copy)
	return if EmojiModule.isEnumValue(Emoji) then ConstantsModule[Emoji.rawValue()] else ""
end

return function(p1)
	-- upvalues: ReactModule (copy), EmojiModule (copy), ConstantsModule (copy), NormalizeFontFaceFunction (copy), getEmojiString (copy)
	local Emoji = p1.emoji
	
	return ReactModule.createElement(if p1.onActivated then "TextButton" else "TextLabel", {
		Size = UDim2.fromScale(0, 1),
		Text = getEmojiString(Emoji),
		TextColor3 = Color3.fromHex("#fff"),
		AutomaticSize = Enum.AutomaticSize.X,
		FontFace = NormalizeFontFaceFunction(p1.textFont),
		TextSize = p1.textSize,
		Position = p1.Position,
		BackgroundTransparency = 1,
		[ReactModule.Event.Activated] = p1.onActivated
	})
end