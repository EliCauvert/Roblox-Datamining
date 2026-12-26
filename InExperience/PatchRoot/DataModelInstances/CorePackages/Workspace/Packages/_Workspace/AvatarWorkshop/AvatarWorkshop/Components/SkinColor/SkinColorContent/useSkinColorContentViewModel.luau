-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local SkinColorSwatchesModule = require(AvatarWorkshop.Constants.SkinColorSwatches)
local SkinColorSliderUtilsModule = require(AvatarWorkshop.Components.SkinColor.SkinColorSliderUtils)
local BodyPartColorsModule = require(AvatarWorkshop.Utils.BodyPartColors)
local _ = require(script.Parent.SkinColorContentTypes)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseSignalStateFunction = SignalsReactModule.useSignalState
local DefaultRangeStructs = SkinColorSliderUtilsModule.getDefaultRangeStructs()
local FallbackSkinColorSelection, FallbackSkinColorSelection2 = SkinColorSliderUtilsModule.getFallbackSkinColorSelection(DefaultRangeStructs)

local function findSelection(Color)
	-- upvalues: FallbackSkinColorSelection (copy), FallbackSkinColorSelection2 (copy), SkinColorSliderUtilsModule (copy), DefaultRangeStructs (copy)
	if Color == nil then
		return {
			rangeId = FallbackSkinColorSelection,
			sliderValue = FallbackSkinColorSelection2
		}
	else
		local RangeAndSliderValueForColor3, RangeAndSliderValueForColor32 = SkinColorSliderUtilsModule.findRangeAndSliderValueForColor3(Color, DefaultRangeStructs)
		
		return {
			rangeId = RangeAndSliderValueForColor3,
			sliderValue = RangeAndSliderValueForColor32
		}
	end
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), GetUiStateStoreModule (copy), BodyPartColorsModule (copy), ReactModule (copy), findSelection (copy), SkinColorSliderUtilsModule (copy), DefaultRangeStructs (copy), SkinColorSwatchesModule (copy)
	local UseTokensResult = UseTokensFunction()
	local BodyParts = p1.bodyParts
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(UseSignalStateResult.getHumanoidDescription)
	local UseSignalStateResult2 = UseSignalStateFunction(GetUiStateStoreModule)
	local UseSignalStateResult3 = UseSignalStateFunction(UseSignalStateResult2.getLastMeasuredGridWidth)
	local Color = if UseSignalStateResult1 then BodyPartColorsModule.getColor(UseSignalStateResult1, BodyParts[1]) else nil
	local Hex = if Color then Color:ToHex() else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: findSelection (upval), Color (copy)
		return (findSelection(Color))
	end)
	local UseRefResult = ReactModule.useRef(Hex)
	local UseRefResult1 = ReactModule.useRef(Color)
	UseRefResult1.current = Color
	ReactModule.useEffect(function()
		-- upvalues: Hex (copy), UseRefResult (copy), UseStateResult2 (copy), findSelection (upval), UseRefResult1 (copy)
		if Hex ~= UseRefResult.current then
			UseRefResult.current = Hex
			UseStateResult2((findSelection(UseRefResult1.current)))
		end
	end, { Hex })
	local RangeId = UseStateResult.rangeId
	local UseResult = ReactModule.useCallback(function(p2, p3)
		-- upvalues: SkinColorSliderUtilsModule (upval), DefaultRangeStructs (upval), UseRefResult (copy), UseSignalStateResult (copy), BodyParts (copy)
		local RangeById = if p2 then SkinColorSliderUtilsModule.getRangeById(p2, DefaultRangeStructs) else nil
		
		if RangeById ~= nil then
			local ColorAtValueInRange = SkinColorSliderUtilsModule.getColorAtValueInRange(RangeById, p3)
			UseRefResult.current = ColorAtValueInRange:ToHex()
			UseSignalStateResult.setBodyPartColors(BodyParts, ColorAtValueInRange)
		end
	end, { UseSignalStateResult, BodyParts })
	
	return {
		fallbackNumColumns = 6,
		minColumns = 3,
		swatchItems = ReactModule.useMemo(function()
			-- upvalues: SkinColorSwatchesModule (upval), SkinColorSliderUtilsModule (upval), DefaultRangeStructs (upval), RangeId (copy), UseStateResult2 (copy), UseResult (copy)
			local Buffer = table.create(#SkinColorSwatchesModule)
			
			for _, Value in SkinColorSwatchesModule do
				local SwatchDisplayColorForRangeId = SkinColorSliderUtilsModule.getSwatchDisplayColorForRangeId(Value.rangeId, DefaultRangeStructs)
				
				if SwatchDisplayColorForRangeId ~= nil then
					table.insert(Buffer, {
						id = Value.id,
						color = SwatchDisplayColorForRangeId,
						isSelected = RangeId == Value.rangeId,
						onActivated = function()
							-- upvalues: UseStateResult2 (upval), Value (copy), UseResult (upval)
							UseStateResult2({ sliderValue = 0.5, rangeId = Value.rangeId })
							UseResult(Value.rangeId, 0.5)
						end
					})
				end
			end
			return Buffer
		end, { RangeId, UseResult }),
		minItemWidth = UseTokensResult.Size.Size_1600,
		lastMeasuredGridWidth = UseSignalStateResult3,
		onGridWidthChanged = UseSignalStateResult2.setLastMeasuredGridWidth,
		columnGap = UseTokensResult.Gap.Medium,
		rowGap = UseTokensResult.Gap.Medium,
		sliderValue = UseStateResult.sliderValue,
		colorSequence = ReactModule.useMemo(function()
			-- upvalues: RangeId (copy), SkinColorSliderUtilsModule (upval), DefaultRangeStructs (upval)
			if RangeId == nil then
				return nil
			end
			local RangeById = SkinColorSliderUtilsModule.getRangeById(RangeId, DefaultRangeStructs)
			
			if RangeById == nil then
				return nil
			else
				return SkinColorSliderUtilsModule.rangeToColorSequence(RangeById)
			end
		end, { RangeId }),
		onSliderValueChanged = ReactModule.useCallback(function(SliderValue)
			-- upvalues: UseStateResult2 (copy), RangeId (copy)
			UseStateResult2({ rangeId = RangeId, sliderValue = SliderValue })
		end, { RangeId }),
		onSliderDragEnded = ReactModule.useCallback(function(p2)
			-- upvalues: UseResult (copy), RangeId (copy)
			UseResult(RangeId, p2)
		end, { RangeId, UseResult })
	}
end