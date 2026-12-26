-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseIsSpatialFunction = require(Parent.Responsive).useIsSpatial
local UseEarlyIsFocusedFunction = require(Parent.Navigation).useEarlyIsFocused
local SignalsReactModule = require(Parent.SignalsReact)
local AXTooltipStoreModule = require(AvatarExperienceCommon.Stores.AXTooltipStore)
local AXTooltipTimeToDismiss = game:DefineFastInt("AXTooltipTimeToDismiss", 5)
local FFlagAXTooltipAlignAndMaxWidth = require(Parent.AvatarExperienceFlags).FFlagAXTooltipAlignAndMaxWidth
local _ = require(Parent.AvatarExperienceUIKit)

return function(p1)
	-- upvalues: AXTooltipStoreModule (copy), FFlagAXTooltipAlignAndMaxWidth (copy), FoundationModule (copy), UseLocalizationFunction (copy), UseIsSpatialFunction (copy), UseEarlyIsFocusedFunction (copy), SignalsReactModule (copy), ReactModule (copy), AXTooltipTimeToDismiss (copy)
	local AXTooltipStoreModuleResult = AXTooltipStoreModule(false)
	local UseTokensResult = if FFlagAXTooltipAlignAndMaxWidth then FoundationModule.Hooks.useTokens() else nil
	local UseLocalizationResult = UseLocalizationFunction({ tooltipText = p1.tooltipLocalizationKey })
	local LocalizedText = p1.localizedText or UseLocalizationResult.tooltipText
	local UseIsSpatialResult = UseIsSpatialFunction()
	local UseEarlyIsFocusedResult = UseEarlyIsFocusedFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(AXTooltipStoreModuleResult.getIsTooltipAllowedToBeShown(p1.tooltipStorageKey))
	local NoUseIsSpatialResult: boolean = p1.showTooltip and (UseSignalStateResult and (UseEarlyIsFocusedResult and not UseIsSpatialResult))
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: AXTooltipStoreModuleResult (copy), p1 (copy)
		AXTooltipStoreModuleResult.dismissTooltip(p1.tooltipStorageKey)
	end, { p1.tooltipStorageKey })
	
	if p1.dismissTooltipRef and p1.showTooltip then
		p1.dismissTooltipRef.current = UseResult
	end
	ReactModule.useEffect(function()
		-- upvalues: NoUseIsSpatialResult (copy), AXTooltipTimeToDismiss (upval), AXTooltipStoreModuleResult (copy), p1 (copy)
		if NoUseIsSpatialResult then
			task.spawn(function()
				-- upvalues: AXTooltipTimeToDismiss (upval), AXTooltipStoreModuleResult (upval), p1 (upval)
				task.wait(AXTooltipTimeToDismiss)
				AXTooltipStoreModuleResult.dismissTooltip(p1.tooltipStorageKey, true)
			end)
		end
	end, { NoUseIsSpatialResult })
	local ScaledMaxWidth = if FFlagAXTooltipAlignAndMaxWidth and UseTokensResult and p1.maxWidth then p1.maxWidth * UseTokensResult.Config.UI.Scale else nil
	
	return {
		isOpen = NoUseIsSpatialResult,
		popoverSide = p1.popoverSide,
		tooltipText = LocalizedText,
		maxWidth = if FFlagAXTooltipAlignAndMaxWidth then ScaledMaxWidth else nil,
		align = if FFlagAXTooltipAlignAndMaxWidth then p1.align else nil,
		onTooltipActivated = UseResult
	}
end