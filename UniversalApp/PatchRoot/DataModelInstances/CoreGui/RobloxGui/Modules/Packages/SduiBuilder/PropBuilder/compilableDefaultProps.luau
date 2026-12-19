local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local BuildStringPropModule = require(SduiBuilder.PropBuilder.buildStringProp)
local BuildDefaultPropModule = require(SduiBuilder.PropBuilder.buildDefaultProp)
local ApplyParserModule = require(SduiBuilder.PropBuilder.applyParser)
local SduiClientBindingParsersModule = require(SduiBuilder.PropBuilder.SduiClientBindingParsers)
local SduiParsersModule = require(SduiBuilder.SduiParsers)
local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
local TokenValueParsersModule = require(SduiBuilder.PropBuilder.tokenValueParsers)
local config = {
	AutomaticSizeProp = { prefix = "AUTOMATIC_SIZE_", enum = Enum.AutomaticSize },
	TextTruncateProp = { prefix = "TEXT_TRUNCATE_", enum = Enum.TextTruncate },
	TextXAlignmentProp = { prefix = "TEXT_X_ALIGNMENT_", enum = Enum.TextXAlignment },
	TextYAlignmentProp = { prefix = "TEXT_Y_ALIGNMENT_", enum = Enum.TextYAlignment },
	UIFlexModeProp = { prefix = "UI_FLEX_MODE_", enum = Enum.UIFlexMode },
	ScaleTypeProp = { prefix = "SCALE_TYPE_", enum = Enum.ScaleType },
	ResamplerModeProp = { prefix = "RESAMPLER_MODE_", enum = Enum.ResamplerMode },
	SizeConstraintProp = { prefix = "SIZE_CONSTRAINT_", enum = Enum.SizeConstraint },
	SelectionBehaviorProp = {
		prefix = "SELECTION_BEHAVIOR_",
		enum = Enum.SelectionBehavior
	},
	KeyCodeProp = { prefix = "KEY_CODE_", enum = Enum.KeyCode }
}
local config1 = {
	PopoverSideProp = { "Top", "Bottom", "Left", "Right" },
	PopoverAlignProp = { "Start", "Center", "End" },
	ButtonVariantProp = {
		"Emphasis", "SubEmphasis", "SoftEmphasis", "Standard", "OverMedia", "Subtle",
		"Alert", "Text", "Link", "Utility"
	},
	IconSizeNameProp = {
		"XSmall", "Small", "Medium", "Large", "XLarge", "XXLarge"
	}
}
local config2 = {
	UDimProp = { shape = "udim", scaled = false },
	UDim2Prop = { shape = "udim2", scaled = false },
	UiScaledUDim2Prop = { shape = "udim2", scaled = true },
	UiScaledUDimProp = { shape = "udim", scaled = true },
	UiScaledFloatProp = { shape = "number", scaled = true }
}
local config3 = {
	UDimTokenValueProp = { base = "UDimProp", parser = TokenValueParsersModule.udim },
	UDim2TokenValueProp = {
		base = "UDim2Prop",
		parser = TokenValueParsersModule.udim2
	},
	Vector2TokenValueProp = {
		base = "Vector2Prop",
		parser = TokenValueParsersModule.vector2
	},
	UiScaledUDimTokenValueProp = {
		base = "UiScaledUDimProp",
		parser = TokenValueParsersModule.uiScaledUDim
	},
	UiScaledUDim2TokenValueProp = {
		base = "UiScaledUDim2Prop",
		parser = TokenValueParsersModule.uiScaledUDim2
	},
	ColorStyleFromColorProp = {
		base = "ColorProp",
		parser = TokenValueParsersModule.colorStyle
	}
}
local config4 = {
	BoolProp = false,
	FloatProp = false,
	DoubleProp = false,
	Int32Prop = false,
	Int64Prop = false,
	TypographyProp = false,
	TypographyFontProp = false,
	ColorStyleProp = false,
	FillBehaviorProp = false,
	InputSizeProp = false,
	AnalyticsDataField = false,
	StructProp = SduiClientBindingParsersModule.parseStruct,
	ColorProp = SduiClientBindingParsersModule.parseColorPropLegacy,
	Color3Prop = SduiClientBindingParsersModule.parseColor3,
	StringArrayProp = SduiClientBindingParsersModule.parseStringArray,
	Vector2Prop = SduiParsersModule.parseVector2Prop_,
	GradientProp = SduiClientBindingParsersModule.parseGradient,
	ArrayOfStructProp = SduiClientBindingParsersModule.parseArrayOfStruct,
	ArrayOfPymkItemDataProp = SduiClientBindingParsersModule.parsePymkItems,
	UDimProp = SduiClientBindingParsersModule.parseUDim,
	UDim2Prop = SduiClientBindingParsersModule.parseUDim2,
	UiScaledUDim2Prop = SduiClientBindingParsersModule.parseUiScaledUDim2,
	UiScaledUDimProp = SduiClientBindingParsersModule.parseUiScaledUDim,
	UiScaledFloatProp = SduiClientBindingParsersModule.parseUiScaledNumber
}

return (function()
	-- upvalues: BuildDefaultPropModule (copy), config4 (copy), config (copy), SduiParsersModule (copy), ProtoVariableMapperModule (copy), config1 (copy), ApplyParserModule (copy), config2 (copy), config3 (copy), BuildStringPropModule (copy), SduiClientBindingParsersModule (copy)
	local Tbl = {}
	local config5 = { [BuildDefaultPropModule] = false }
	local Tbl1 = {}
	local Copy = table.clone(config4)
	
	for i, value in config do
		Copy[i] = function(p1)
			-- upvalues: SduiParsersModule (upval), value (copy), ProtoVariableMapperModule (upval)
			return ProtoVariableMapperModule.mapProtoEngineEnumToLua(p1, value.prefix, (SduiParsersModule.getEngineEnumParser(value.enum)))
		end
	end
	for i1, value1 in config1 do
		local t = {}
		
		for _, value2 in value1 do
			t[value2] = true
		end
		Copy[i1] = function(p1)
			-- upvalues: t (copy)
			return if type(p1) == "string" and t[p1] then p1 else nil
		end
	end
	for i2, value3 in Copy do
		local ApplyParserModuleResult = if value3 then ApplyParserModule(BuildDefaultPropModule, value3) else BuildDefaultPropModule
		Tbl[i2] = ApplyParserModuleResult
		config5[ApplyParserModuleResult] = value3
		local Entry = config2[i2]
		
		if Entry then
			Tbl1[ApplyParserModuleResult] = Entry
		end
	end
	for i3, value4 in config3 do
		local ApplyParserModuleResult = ApplyParserModule(BuildDefaultPropModule, value4.parser)
		Tbl[i3] = ApplyParserModuleResult
		config5[ApplyParserModuleResult] = value4.parser
		local Entry = config2[value4.base]
		
		if Entry then
			Tbl1[ApplyParserModuleResult] = Entry
		end
	end
	Tbl.StringProp = BuildStringPropModule
	config5[BuildStringPropModule] = SduiClientBindingParsersModule.parseToString
	
	return table.freeze({
		builders = table.freeze(Tbl),
		parserOf = table.freeze(config5),
		tokenLiteralOf = table.freeze(Tbl1),
		stringBuilder = BuildStringPropModule
	})
end)()