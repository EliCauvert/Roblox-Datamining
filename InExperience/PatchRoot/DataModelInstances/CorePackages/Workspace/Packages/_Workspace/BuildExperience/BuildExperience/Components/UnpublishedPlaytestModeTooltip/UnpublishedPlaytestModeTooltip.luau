-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local BuildAppStorageModule = require(BuildExperience.Storage.BuildAppStorage)
local BuildModeLaunchModule = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local EducationalTooltip = FoundationModule.EducationalTooltip
local OverlayProvider = FoundationModule.OverlayProvider
local PopoverSide = FoundationModule.Enums.PopoverSide
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local FIntUnpublishedPlaytestModeTooltipDisplayLimit = SharedFlagsModule.FIntUnpublishedPlaytestModeTooltipDisplayLimit

local function getCanShow(AnchorRef): boolean --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FIntUnpublishedPlaytestModeTooltipDisplayLimit (copy), BuildModeLaunchModule (copy), BuildAppStorageModule (copy)
	return FIntUnpublishedPlaytestModeTooltipDisplayLimit > 0 and (BuildModeLaunchModule:hasBuildMode() and (BuildAppStorageModule.getUnpublishedPlaytestModeTooltipDisplayCount() < FIntUnpublishedPlaytestModeTooltipDisplayLimit and (AnchorRef ~= nil and AnchorRef.current ~= nil)))
end

return ReactModule.memo(function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), FIntUnpublishedPlaytestModeTooltipDisplayLimit (copy), BuildModeLaunchModule (copy), BuildAppStorageModule (copy), OverlayProvider (copy), EducationalTooltip (copy), PopoverSide (copy), PopoverAlign (copy), getCanShow (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		description = LocalizationStringsModule.UNPUBLISHED_PLAYTEST_MODE_TOOLTIP_DESCRIPTION,
		title = LocalizationStringsModule.UNPUBLISHED_PLAYTEST_MODE_TOOLTIP_TITLE
	})
	local AnchorRef = p1.anchorRef
	local UseStateResult, UseStateResult2 = ReactModule.useState(getCanShow(AnchorRef))
	local UseRefResult = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy), FIntUnpublishedPlaytestModeTooltipDisplayLimit (upval), BuildModeLaunchModule (upval), BuildAppStorageModule (upval), getCanShow (upval)
		local AnchorRef = p1.anchorRef
		UseStateResult2(getCanShow(AnchorRef))
	end, { p1.anchorRef })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseRefResult (copy), BuildAppStorageModule (upval)
		if UseStateResult and not UseRefResult.current then
			UseRefResult.current = true
			BuildAppStorageModule.incrementUnpublishedPlaytestModeTooltipDisplayCount()
		end
	end, { UseStateResult })
	
	if UseStateResult then
		return ReactModule.createElement(OverlayProvider, nil, {
			Tooltip = ReactModule.createElement(EducationalTooltip, {
				testId = "unpublished-playtest-mode-tooltip",
				anchorRef = p1.anchorRef,
				title = UseLocalizationResult.title,
				text = UseLocalizationResult.description,
				side = PopoverSide.Bottom,
				align = PopoverAlign.Start,
				isOpen = UseStateResult,
				onClose = UseResult,
				onPressedOutside = UseResult,
				Visible = p1.isVisible
			})
		})
	else
		return nil
	end
end)