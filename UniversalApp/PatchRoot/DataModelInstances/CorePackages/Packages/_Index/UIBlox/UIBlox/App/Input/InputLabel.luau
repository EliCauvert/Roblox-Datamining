-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local TranslatorModule = require(Parent.Translations.Translator)
local ReactModule = require(Parent1.React)
local NormalizeFontFaceFunction = require(Parent1.Foundation).Utility.normalizeFontFace
local UseStyleModule = require(Parent.Core.Style.useStyle)

local function labelText(InputLabel, Required) --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ReactModule (copy), TranslatorModule (copy)
	return if Required == nil or Required == ReactModule.None then InputLabel elseif Required then InputLabel .. "*" else TranslatorModule:FormatByKey("CommonUI.Controls.Input.Optional", { inputLabel = InputLabel })
end

return function(Frame)
	-- upvalues: UseStyleModule (copy), ReactModule (copy), TranslatorModule (copy), NormalizeFontFaceFunction (copy), labelText (copy)
	local UseStyleModuleResult = UseStyleModule()
	local BodySmall = UseStyleModuleResult.Tokens.Typography.BodySmall
	local Default = UseStyleModuleResult.Tokens.Color.Content.Default
	local Text = Frame.text
	local Required = Frame.required
	
	return ReactModule.createElement("TextLabel", {
		TextWrapped = true,
		BackgroundTransparency = 1,
		Text = labelText(Text, Required),
		TextTransparency = Default.Transparency,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextColor3 = Default.Color3,
		FontFace = NormalizeFontFaceFunction(BodySmall.Font),
		TextSize = BodySmall.FontSize,
		LineHeight = BodySmall.LineHeight,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = Frame.LayoutOrder
	})
end