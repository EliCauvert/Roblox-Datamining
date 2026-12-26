-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent.Parent.Parent
local CryoModule = require(Parent1.Cryo)
local NormalizeFontFaceFunction = require(Parent1.Foundation).Utility.normalizeFontFace
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.StyleTypes)

local function getOverrideFontFace(Cartoon, p1)
	-- upvalues: ConstantsModule (copy)
	if typeof(Cartoon) == "Font" then
		return Cartoon
	elseif Cartoon == Enum.Font.Cartoon then
		return Font.new(ConstantsModule.ComicNeueFontFamily, p1.Weight, p1.Style)
	else
		return Font.fromEnum(Cartoon)
	end
end

local Module = {}
Module.__index = Module

function Module.new(_tokens)
	-- upvalues: Module (copy)
	local Data = { _tokens = _tokens }
	setmetatable(Data, Module)
	
	return Data
end

function Module:loadFont(Cartoon)
	-- upvalues: NormalizeFontFaceFunction (copy), ConstantsModule (copy), CryoModule (copy)
	local Tokens = self._tokens
	local Data = {
		BaseSize = 20.16,
		HeadingLarge = {
			Font = Enum.Font.BuilderSansBold,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.HeadingLarge.Font),
			RelativeSize = Tokens.Size.Size_700 / 16,
			RelativeMinSize = Tokens.Size.Size_600 / 16
		},
		HeadingSmall = {
			Font = Enum.Font.BuilderSansBold,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.HeadingSmall.Font),
			RelativeSize = Tokens.Size.Size_500 / 16,
			RelativeMinSize = Tokens.Size.Size_400 / 16
		},
		TitleLarge = {
			Font = Enum.Font.BuilderSansBold,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.TitleLarge.Font),
			RelativeSize = Tokens.Size.Size_400 / 16,
			RelativeMinSize = Tokens.Size.Size_300 / 16
		},
		BodyLarge = {
			Font = Enum.Font.BuilderSans,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.BodyLarge.Font),
			RelativeSize = Tokens.Size.Size_400 / 16,
			RelativeMinSize = Tokens.Size.Size_300 / 16
		},
		CaptionLarge = {
			Font = Enum.Font.BuilderSansMedium,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.CaptionLarge.Font),
			RelativeSize = Tokens.Size.Size_300 / 16,
			RelativeMinSize = Tokens.Size.Size_200 / 16
		},
		BodySmall = {
			Font = Enum.Font.BuilderSans,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.BodySmall.Font),
			RelativeSize = Tokens.Size.Size_300 / 16,
			RelativeMinSize = Tokens.Size.Size_200 / 16
		},
		CaptionSmall = {
			Font = Enum.Font.BuilderSansMedium,
			FontFace = NormalizeFontFaceFunction(Tokens.Typography.CaptionSmall.Font),
			RelativeSize = Tokens.Size.Size_250 / 16,
			RelativeMinSize = Tokens.Size.Size_200 / 16
		}
	}
	
	if Cartoon ~= nil then
		for _, Entry in Data do
			if type(Entry) == "table" and Entry.Font ~= nil then
				Entry.Font = Cartoon
				local FontFace = Entry.FontFace
				Entry.FontFace = if typeof(Cartoon) == "Font" then Cartoon elseif Cartoon == Enum.Font.Cartoon then Font.new(ConstantsModule.ComicNeueFontFamily, FontFace.Weight, FontFace.Style) else Font.fromEnum(Cartoon)
			end
		end
	end
	return CryoModule.Dictionary.join(self:mapLegacyFont(Data, 16), Data)
end

function Module:mapLegacyFont(Labels, _)
	return {
		Title = Labels.HeadingLarge,
		Header1 = Labels.HeadingSmall,
		Header2 = Labels.TitleLarge,
		SubHeader1 = Labels.TitleLarge,
		Body = Labels.BodyLarge,
		CaptionHeader = Labels.CaptionLarge,
		CaptionSubHeader = Labels.CaptionLarge,
		CaptionBody = Labels.BodySmall,
		Footer = Labels.CaptionSmall
	}
end

return Module