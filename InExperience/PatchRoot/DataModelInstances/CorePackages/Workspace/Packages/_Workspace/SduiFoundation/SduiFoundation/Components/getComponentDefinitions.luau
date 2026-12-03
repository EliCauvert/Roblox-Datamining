local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local Parent = SduiFoundation.Parent
local FoundationModule = require(Parent.Foundation)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystemModule.SduiComponentType
local SduiParsers = SduiCoreSystemModule.SduiParsers
local ParseBooleanProp = SduiParsers.parseBooleanProp_
local ParseCallbackProp = SduiParsers.parseCallbackProp_
local ParseColorTokenProp = SduiParsers.parseColorTokenProp_
local ParseIconProp = SduiParsers.parseIconProp_
local ParseIntegerProp = SduiParsers.parseIntegerProp_
local ParseNumberProp = SduiParsers.parseNumberProp_
local ParseStringProp = SduiParsers.parseStringProp_
local ParseUDimProp = SduiParsers.parseUDimProp_
local ParseUDim2Prop = SduiParsers.parseUDim2Prop_
local ParseVector2Prop = SduiParsers.parseVector2Prop_
local GetLuaTableEnumParserFunction = SduiParsers.getLuaTableEnumParser
local FFlagSduiFoundationFloatingBannerModule = require(SduiFoundation.Flags.FFlagSduiFoundationFloatingBanner)
local FFlagSduiFoundationRatingModule = require(SduiFoundation.Flags.FFlagSduiFoundationRating)
local FFlagSduiFoundationStatusBadgeModule = require(SduiFoundation.Flags.FFlagSduiFoundationStatusBadge)
local FFlagSduiFoundationStatusIndicatorModule = require(SduiFoundation.Flags.FFlagSduiFoundationStatusIndicator)
local FFlagMigrateSduiButton = require(Parent.SharedFlags).FFlagMigrateSduiButton
local FFlagMigrateSduiIcon = require(Parent.SharedFlags).FFlagMigrateSduiIcon
local FFlagMigrateSduiSkeleton = require(Parent.SharedFlags).FFlagMigrateSduiSkeleton

return function()
	-- upvalues: SduiComponentType (copy), FFlagMigrateSduiButton (copy), SduiFoundation (copy), ParseVector2Prop (copy), GetLuaTableEnumParserFunction (copy), FoundationModule (copy), ParseIconProp (copy), ParseNumberProp (copy), ParseBooleanProp (copy), ParseIntegerProp (copy), ParseCallbackProp (copy), ParseUDim2Prop (copy), ParseStringProp (copy), ParseUDimProp (copy), FFlagSduiFoundationFloatingBannerModule (copy), FFlagMigrateSduiIcon (copy), ParseColorTokenProp (copy), FFlagSduiFoundationRatingModule (copy), FFlagMigrateSduiSkeleton (copy), FFlagSduiFoundationStatusBadgeModule (copy), FFlagSduiFoundationStatusIndicatorModule (copy)
	return {
		[SduiComponentType.Button] = if FFlagMigrateSduiButton then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiButton)
			end,
			propParsers = {
				anchorPoint = ParseVector2Prop,
				cursorType = GetLuaTableEnumParserFunction(FoundationModule.Enums.CursorType, "string"),
				fillBehavior = GetLuaTableEnumParserFunction(FoundationModule.Enums.FillBehavior, "string"),
				icon = ParseIconProp,
				inputDelay = ParseNumberProp,
				isDisabled = ParseBooleanProp,
				isLoading = ParseBooleanProp,
				layoutOrder = ParseIntegerProp,
				onActivated = ParseCallbackProp,
				position = ParseUDim2Prop,
				selectable = ParseBooleanProp,
				size = GetLuaTableEnumParserFunction(FoundationModule.Enums.InputSize, "string"),
				tag = ParseStringProp,
				testId = ParseStringProp,
				text = ParseStringProp,
				variant = GetLuaTableEnumParserFunction(FoundationModule.Enums.ButtonVariant, "string"),
				visible = ParseBooleanProp,
				width = ParseUDimProp,
				zIndex = ParseNumberProp
			}
		} else nil,
		[SduiComponentType.FloatingBanner] = if FFlagSduiFoundationFloatingBannerModule then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiFloatingBanner)
			end
		} else nil,
		[SduiComponentType.Icon] = if FFlagMigrateSduiIcon then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiIcon)
			end,
			propParsers = {
				name = GetLuaTableEnumParserFunction(FoundationModule.Enums.IconName, "string"),
				style = ParseColorTokenProp,
				size = GetLuaTableEnumParserFunction(FoundationModule.Enums.IconSize, "string"),
				variant = GetLuaTableEnumParserFunction(FoundationModule.Enums.IconVariant, "string"),
				anchorPoint = ParseVector2Prop,
				layoutOrder = ParseIntegerProp,
				position = ParseUDim2Prop,
				visible = ParseBooleanProp,
				zIndex = ParseNumberProp,
				testId = ParseStringProp
			}
		} else nil,
		[SduiComponentType.Rating] = if FFlagSduiFoundationRatingModule then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiRating)
			end
		} else nil,
		[SduiComponentType.Skeleton] = if FFlagMigrateSduiSkeleton then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiSkeleton)
			end
		} else nil,
		[SduiComponentType.StatusBadge] = if FFlagSduiFoundationStatusBadgeModule then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiStatusBadge)
			end
		} else nil,
		[SduiComponentType.StatusIndicator] = if FFlagSduiFoundationStatusIndicatorModule then {
			getLazyComponent = function()
				-- upvalues: SduiFoundation (upval)
				return require(SduiFoundation.Components.SduiStatusIndicator)
			end
		} else nil
	}
end