local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local PlayableLabelModule = require(Parent.playableLabel)
local TypedTutilsModule = require(Parent1.TypedTutils.TypedTutils)
local GetRuntimeHostFunction = require(Parent1.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent1.PlatformFlags.hostFlags)
local GamePlayButtonExperimentsModule = require(Parent.Generated.GamePlayButtonExperiments)
local Frozen = table.freeze({
	play = "Feature.ExperienceDetails.PlayButtonText.Play",
	join = "Feature.ExperienceDetails.PlayButtonText.ActionNeeded",
	compactPlay = "Common.VisitGame.Label.Play",
	playDemo = "Feature.ExperienceDetails.PlayButtonText.PlayDemo",
	playtest = "Feature.ExperienceDetails.PlayButtonText.Playtest",
	unlock = "Feature.ExperienceDetails.PlayButtonText.Unlock",
	joinWithParty = "Feature.Squads.Action.JoinWithParty",
	unavailable = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
	waitingForParty = "Feature.Squads.Action.WaitingForParty",
	earlyAccess = "Feature.VirtualEvents.Label.EarlyAccess",
	joinIn = "Feature.RobloxSubscription.Action.JoinIn"
})
local Frozen1 = table.freeze({ play = "play", playXLarge = "playXLarge" })

return function(p1, p2)
	-- upvalues: Parent1 (copy), GetRuntimeHostFunction (copy), HostFlagsModule (copy), GamePlayButtonExperimentsModule (copy), PlayableLabelModule (copy), Frozen (copy), Frozen1 (copy), TypedTutilsModule (copy)
	local GetLocalizationStoreFunction = require(Parent1.Localization.createLocalizationStore).getLocalizationStore
	local RuntimeHost = GetRuntimeHostFunction()
	local LocalizationStore = GetLocalizationStoreFunction()
	local HostFlagsModuleResult = HostFlagsModule()
	local IsCompactFunction = p2.isCompact
	local IsSmallScreenFunction = p2.isSmallScreen
	local ShownFunction = p2.shown
	local ProductInfoFunction = p2.productInfo
	local Access = p2.access
	
	local function _(p3): boolean
		-- upvalues: HostFlagsModuleResult (copy), RuntimeHost (copy), GamePlayButtonExperimentsModule (upval)
		return not HostFlagsModuleResult.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 or RuntimeHost.experiments.variant(GamePlayButtonExperimentsModule.PlayButtonUX.layer, p3) == true
	end
	
	local IsHasJoinTextButton: boolean = if HostFlagsModuleResult.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 then RuntimeHost.experiments.variant(GamePlayButtonExperimentsModule.PlayButtonUX.layer, "HasJoinTextButton") == true else false
	local NoFFlagLuaAppUnifyPlayButtonAllSurfacesIxp5: boolean = if HostFlagsModuleResult.FFlagLuaAppIconPlayButton then not HostFlagsModuleResult.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 or RuntimeHost.experiments.variant(GamePlayButtonExperimentsModule.PlayButtonUX.layer, "HasIconPlayButton") == true else false
	local IsHasPlayButtonLoadingSkeleton = RuntimeHost.experiments.variant(GamePlayButtonExperimentsModule.PlayButtonUX.layer, "HasPlayButtonLoadingSkeleton") == true
	
	local _ = function(p3)
		-- upvalues: IsCompactFunction (copy), HostFlagsModuleResult (copy), ShownFunction (copy), IsSmallScreenFunction (copy)
		if IsCompactFunction(p3) then
			return true
		end
		local Flag = nil
		if HostFlagsModuleResult.FFlagLuaAppHidePlayButtonOptionalTextForDualButtons then
			Flag = false
			
			if ShownFunction(p3).secondary ~= nil then
				return (IsSmallScreenFunction(p3))
			end
		else
			Flag = false
		end
		return Flag
	end
	
	local function display(p3, p4)
		-- upvalues: IsCompactFunction (copy), HostFlagsModuleResult (copy), ShownFunction (copy), IsSmallScreenFunction (copy), LocalizationStore (copy), IsHasPlayButtonLoadingSkeleton (copy), PlayableLabelModule (upval), IsHasJoinTextButton (copy), p1 (copy), Frozen (upval), Frozen1 (upval), ProductInfoFunction (copy), Access (copy)
		local IsCompact = IsCompactFunction(p3)
		local IsSmallScreen = if IsCompactFunction(p3) then true elseif HostFlagsModuleResult.FFlagLuaAppHidePlayButtonOptionalTextForDualButtons then ShownFunction(p3).secondary ~= nil and IsSmallScreenFunction(p3) else false
		
		local function _(p5)
			-- upvalues: LocalizationStore (upval), p3 (copy)
			return LocalizationStore.getText(p5)(p3)
		end
		
		if p4 == "Loading" then
			return {
				text = nil,
				icon = nil,
				buttonVariant = "Emphasis",
				isDisabled = IsHasPlayButtonLoadingSkeleton
			}
		elseif p4 == "Playable" then
			local PlayableLabelModuleResult = PlayableLabelModule(IsCompact, IsHasJoinTextButton, {
				playableText = p1.inputs(p3).playableText,
				hidePlayableIcon = p1.inputs(p3).hidePlayableIcon
			})
			
			return {
				buttonVariant = "Emphasis",
				isDisabled = false,
				text = if PlayableLabelModuleResult.textKey then LocalizationStore.getText(Frozen[PlayableLabelModuleResult.textKey])(p3) else PlayableLabelModuleResult.text,
				icon = if PlayableLabelModuleResult.icon then Frozen1[PlayableLabelModuleResult.icon] else nil
			}
		elseif p4 == "PlayableWithParty" or p4 == "WaitingForParty" then
			return {
				icon = "play",
				buttonVariant = "Emphasis",
				text = if IsSmallScreen then nil else LocalizationStore.getText(if p4 == "PlayableWithParty" then Frozen.joinWithParty else Frozen.waitingForParty)(p3),
				isDisabled = p4 == "WaitingForParty"
			}
		elseif p4 == "PaidAccess" then
			local ProductInfoResult = ProductInfoFunction(p3)
			local DataResult = if ProductInfoResult then ProductInfoResult.data(p3) else nil
			
			return {
				icon = "robux",
				buttonVariant = "Emphasis",
				isDisabled = false,
				text = tostring(if DataResult and DataResult.price then DataResult.price else 0)
			}
		elseif p4 == "FiatPaidAccess" then
			local ProductInfoResult = ProductInfoFunction(p3)
			local DataResult = if ProductInfoResult then ProductInfoResult.data(p3) else nil
			
			return {
				icon = nil,
				buttonVariant = "Emphasis",
				isDisabled = false,
				text = if DataResult and DataResult.localizedFiatPrice then DataResult.localizedFiatPrice else ""
			}
		elseif p4 == "DemoMode" then
			return {
				icon = nil,
				buttonVariant = "SubEmphasis",
				isDisabled = false,
				text = LocalizationStore.getText(Frozen.playDemo)(p3)
			}
		elseif p4 == "Playtest" then
			return {
				icon = nil,
				buttonVariant = "SubEmphasis",
				isDisabled = false,
				text = LocalizationStore.getText(Frozen.playtest)(p3)
			}
		elseif p4 == "ActionNeeded" then
			return {
				icon = nil,
				buttonVariant = "Emphasis",
				isDisabled = false,
				text = LocalizationStore.getText(Frozen.unlock)(p3)
			}
		elseif p4 == "EarlyAccessLocked" then
			local IsPendingUnlock = Access ~= nil and Access.isPendingUnlock(p3)
			local CountdownTextResult = if Access then Access.countdownText(p3) else ""
			local v1 = if CountdownTextResult == "" then nil else LocalizationStore.getText(Frozen.joinIn, { time = CountdownTextResult })(p3)
			
			return {
				icon = nil,
				buttonVariant = "Subtle",
				isDisabled = true,
				text = if IsPendingUnlock then nil else v1 or LocalizationStore.getText(Frozen.earlyAccess)(p3),
				isLoading = IsPendingUnlock
			}
		else
			return {
				icon = "unavailable",
				buttonVariant = "Subtle",
				isDisabled = true,
				text = if IsSmallScreen then nil else LocalizationStore.getText(Frozen.unavailable)(p3)
			}
		end
	end
	
	local function buttonDisplay(p3, Primary)
		-- upvalues: display (copy), NoFFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 (copy), IsHasPlayButtonLoadingSkeleton (copy), p1 (copy)
		local DisplayResult = display(p3, Primary)
		
		return {
			text = DisplayResult.text,
			icon = DisplayResult.icon,
			buttonVariant = DisplayResult.buttonVariant,
			isDisabled = DisplayResult.isDisabled,
			isLoading = DisplayResult.isLoading == true,
			isIconOnly = NoFFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 and (if DisplayResult.text == nil then DisplayResult.icon ~= nil else DisplayResult.text == "" and DisplayResult.icon ~= nil),
			shouldShowSkeleton = IsHasPlayButtonLoadingSkeleton and Primary == "Loading",
			isSquads = Primary == "PlayableWithParty" or Primary == "WaitingForParty",
			isSquadsMenuDisabled = Primary == "WaitingForParty",
			isHidden = Primary == "Loading" and p1.inputs(p3).hideIfLoading == true or Primary == "UnplayableOther" and p1.inputs(p3).hideIfUnplayable == true
		}
	end
	
	return {
		primary = TypedTutilsModule.shallowMemo(function(p3)
			-- upvalues: buttonDisplay (copy), ShownFunction (copy)
			return (buttonDisplay(p3, ShownFunction(p3).primary))
		end),
		secondary = TypedTutilsModule.shallowMemo(function(p3)
			-- upvalues: ShownFunction (copy), buttonDisplay (copy)
			local Secondary = ShownFunction(p3).secondary
			
			return if Secondary then buttonDisplay(p3, Secondary) else nil
		end)
	}
end