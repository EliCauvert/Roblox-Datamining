local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local BodyShapeMappingModule = require(script.Parent.BodyShapeMapping)
local _ = require(script.Parent.BodyShapePageView)
local FFlagAvatarWorkshopKeepAvatarTypeToggleEnabledModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopKeepAvatarTypeToggleEnabled)
local ApplyScalesModule = require(AvatarWorkshop.Utils.applyScales)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetEffectiveRigTypeModule = require(AvatarWorkshop.Utils.AvatarCompatibility.getEffectiveRigType)
local GetExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local GetInExperienceAvatarSettingsModule = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)
local GetAvatarSettingsStore = AvatarExperienceModelModule.Stores.getAvatarSettingsStore
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local _Vector2 = Vector2.new(0.5, 0)
local _Vector2_1 = Vector2.new(0.5, 0.5)

local function readInExperienceAvatarSettings()
	-- upvalues: GetInExperienceAvatarSettingsModule (copy)
	return GetInExperienceAvatarSettingsModule()
end

return function()
	-- upvalues: UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), GetAvatarSettingsStore (copy), ReactModule (copy), readInExperienceAvatarSettings (copy), GetExperienceAvatarSupportStoreModule (copy), GetEffectiveRigTypeModule (copy), UseLocalizationFunction (copy), BodyShapeMappingModule (copy), ApplyScalesModule (copy), _Vector2 (copy), _Vector2_1 (copy), FFlagAvatarWorkshopKeepAvatarTypeToggleEnabledModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(UseSignalStateResult.getHumanoidDescription)
	local UseSignalStateResult2 = UseSignalStateFunction(UseSignalStateResult.getRigType)
	local UseSignalStateResult3 = UseSignalStateFunction(UseSignalStateFunction(GetAvatarSettingsStore).getScalesRules)
	local UseStateResult = ReactModule.useState(readInExperienceAvatarSettings)
	local UseSignalStateResult4 = UseSignalStateFunction(GetExperienceAvatarSupportStoreModule)
	local UseSignalStateResult5 = UseSignalStateFunction(UseSignalStateResult4.getSupport().data)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult4 (copy)
		UseSignalStateResult4.fetch()
	end, { UseSignalStateResult4 })
	local EffectiveRigTypeModule = GetEffectiveRigTypeModule(if UseSignalStateResult5 then UseSignalStateResult5.forcedRigType else nil, UseStateResult)
	local UseLocalizationResult = UseLocalizationFunction({
		bodyType = "Feature.Avatar.Label.BodyType",
		bodySize = "Feature.Avatar.Label.BodySize",
		avatarType = "Feature.Avatar.Label.R6R15"
	})
	local UseStateResult1, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult11, UseStateResult2_1 = ReactModule.useState(nil)
	local ProportionScale = if UseSignalStateResult1 then UseSignalStateResult1.ProportionScale else nil
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseSignalStateResult3 (copy), UseStateResult2 (copy), BodyShapeMappingModule (upval), ProportionScale (copy), UseSignalStateResult (copy), ApplyScalesModule (upval)
		if UseSignalStateResult3 ~= nil then
			UseStateResult2(p1)
			local TriangleToScalesResult = BodyShapeMappingModule.triangleToScales(p1, UseSignalStateResult3.bodyType, UseSignalStateResult3.proportion, ProportionScale)
			UseSignalStateResult.previewEdit(function(p2)
				-- upvalues: ApplyScalesModule (upval), TriangleToScalesResult (copy)
				return ApplyScalesModule(p2, {
					bodyType = TriangleToScalesResult.bodyType,
					proportion = TriangleToScalesResult.proportion
				})
			end)
			
			return
		end
	end, {
		UseSignalStateResult,
		UseSignalStateResult3,
		ProportionScale
	})
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2 (copy), UseSignalStateResult3 (copy), BodyShapeMappingModule (upval), ProportionScale (copy), UseSignalStateResult (copy)
		UseStateResult2(nil)
		
		if UseSignalStateResult3 ~= nil then
			local TriangleToScalesResult = BodyShapeMappingModule.triangleToScales(p1, UseSignalStateResult3.bodyType, UseSignalStateResult3.proportion, ProportionScale)
			UseSignalStateResult.setScales({
				bodyType = BodyShapeMappingModule.roundToIncrement(TriangleToScalesResult.bodyType, UseSignalStateResult3.bodyType.increment),
				proportion = BodyShapeMappingModule.roundToIncrement(TriangleToScalesResult.proportion, UseSignalStateResult3.proportion.increment)
			})
			
			return
		end
	end, {
		UseSignalStateResult,
		UseSignalStateResult3,
		ProportionScale
	})
	local UseResult2 = ReactModule.useCallback(function(p1)
		-- upvalues: UseSignalStateResult3 (copy), UseStateResult2_1 (copy), BodyShapeMappingModule (upval), UseSignalStateResult (copy), ApplyScalesModule (upval)
		if UseSignalStateResult3 ~= nil then
			UseStateResult2_1(p1)
			local SquareToScalesResult = BodyShapeMappingModule.squareToScales(p1, UseSignalStateResult3.width, UseSignalStateResult3.height)
			UseSignalStateResult.previewEdit(function(p2)
				-- upvalues: ApplyScalesModule (upval), SquareToScalesResult (copy)
				return ApplyScalesModule(p2, {
					width = SquareToScalesResult.width,
					height = SquareToScalesResult.height
				})
			end)
			
			return
		end
	end, { UseSignalStateResult, UseSignalStateResult3 })
	local UseResult3 = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2_1 (copy), UseSignalStateResult3 (copy), BodyShapeMappingModule (upval), UseSignalStateResult (copy)
		UseStateResult2_1(nil)
		
		if UseSignalStateResult3 ~= nil then
			local SquareToScalesResult = BodyShapeMappingModule.squareToScales(p1, UseSignalStateResult3.width, UseSignalStateResult3.height)
			UseSignalStateResult.setScales({
				width = BodyShapeMappingModule.roundToIncrement(SquareToScalesResult.width, UseSignalStateResult3.width.increment),
				height = BodyShapeMappingModule.roundToIncrement(SquareToScalesResult.height, UseSignalStateResult3.height.increment)
			})
			
			return
		end
	end, { UseSignalStateResult, UseSignalStateResult3 })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		return function()
			-- upvalues: UseSignalStateResult (upval)
			UseSignalStateResult.previewEdit(nil)
		end
	end, { UseSignalStateResult })
	local UseResult4 = ReactModule.useCallback(function(p1)
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.setRigType(if p1 then Enum.HumanoidRigType.R15 else Enum.HumanoidRigType.R6)
	end, { UseSignalStateResult })
	local UseStateResult3 = UseStateResult1
	local UseStateResult4 = UseStateResult11
	
	if UseSignalStateResult1 and UseSignalStateResult3 then
		UseStateResult3 = UseStateResult3 or BodyShapeMappingModule.scalesToTriangle({
			bodyType = UseSignalStateResult1.BodyTypeScale,
			proportion = UseSignalStateResult1.ProportionScale
		}, UseSignalStateResult3.bodyType, UseSignalStateResult3.proportion)
		UseStateResult4 = UseStateResult4 or BodyShapeMappingModule.scalesToSquare({
			width = UseSignalStateResult1.WidthScale,
			height = UseSignalStateResult1.HeightScale
		}, UseSignalStateResult3.width, UseSignalStateResult3.height)
	end
	local IsRMatch = (EffectiveRigTypeModule or UseSignalStateResult2) == Enum.HumanoidRigType.R15
	local config = {
		bodyTypeLabel = UseLocalizationResult.bodyType,
		bodySizeLabel = UseLocalizationResult.bodySize,
		avatarTypeLabel = UseLocalizationResult.avatarType,
		bodyTypeValue = UseStateResult3 or _Vector2,
		bodySizeValue = UseStateResult4 or _Vector2_1,
		onBodyTypeChanged = UseResult,
		onBodyTypeDragEnded = UseResult1,
		onBodySizeChanged = UseResult2,
		onBodySizeDragEnded = UseResult3,
		arePadsDisabled = UseSignalStateResult1 == nil or (UseSignalStateResult3 == nil or not IsRMatch),
		isR15 = IsRMatch,
		isAvatarTypeDisabled = UseSignalStateResult2 == nil or EffectiveRigTypeModule ~= nil,
		onAvatarTypeToggled = UseResult4
	}
	
	if FFlagAvatarWorkshopKeepAvatarTypeToggleEnabledModule then
		config.isR15 = UseSignalStateResult2 == Enum.HumanoidRigType.R15
		config.isAvatarTypeDisabled = UseSignalStateResult2 == nil
	end
	return config
end