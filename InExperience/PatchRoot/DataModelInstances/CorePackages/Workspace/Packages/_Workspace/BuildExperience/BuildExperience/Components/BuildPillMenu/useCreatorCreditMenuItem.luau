-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local FoundationModule = require(Parent.Foundation)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local GetCreatorCreditStoreFunction = require(Parent.DataHydration.CreatorCredit).getCreatorCreditStore
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local IconName = FoundationModule.Enums.IconName

local function formatNumber(Value: number)
	-- upvalues: NumberLocalization (copy), LocalizationService (copy)
	return NumberLocalization.localize(string.format("%.0f", (math.floor(Value))), LocalizationService.RobloxLocaleId)
end

return {
	ITEM_ID = "creator-credit-ai-usage",
	useCreatorCreditMenuItem = function(p1)
		-- upvalues: ReactModule (copy), GetCreatorCreditStoreFunction (copy), SignalsReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), NumberLocalization (copy), LocalizationService (copy), IconName (copy)
		local OnOpenCreatorCreditPage = if p1 == nil then nil else p1.onOpenCreatorCreditPage
		local UseResult = ReactModule.useCallback(function()
			-- upvalues: OnOpenCreatorCreditPage (copy)
			if OnOpenCreatorCreditPage then
				OnOpenCreatorCreditPage()
			end
		end, { OnOpenCreatorCreditPage })
		local CreatorCreditStore = GetCreatorCreditStoreFunction(false)
		local UseSignalStateResult = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
			-- upvalues: CreatorCreditStore (copy)
			return CreatorCreditStore.getQuotaSummary()
		end, { CreatorCreditStore }).data)
		local UseLocalizationResult = UseLocalizationFunction({
			menuItem = LocalizationStringsModule.CREATOR_CREDIT_MENU_ITEM,
			usage = if UseSignalStateResult == nil then nil elseif UseSignalStateResult.freeTrialPctUsed < 100 or not UseSignalStateResult.limitSettings.additionalUsageEnabled then {
				LocalizationStringsModule.CREATOR_CREDIT_PERCENT_USED,
				PERCENT = math.clamp(math.floor(UseSignalStateResult.freeTrialPctUsed + 0.5), 0, 100)
			} elseif UseSignalStateResult.limitSettings.dailyLimitSet then {
				LocalizationStringsModule.CREATOR_CREDIT_ROBUX_USAGE,
				USED = NumberLocalization.localize(string.format("%.0f", (math.floor(UseSignalStateResult.robuxSpentToday))), LocalizationService.RobloxLocaleId),
				LIMIT = NumberLocalization.localize(string.format("%.0f", (math.floor(UseSignalStateResult.limitSettings.dailyLimit))), LocalizationService.RobloxLocaleId)
			} else {
				LocalizationStringsModule.CREATOR_CREDIT_USAGE_USED,
				USED = NumberLocalization.localize(string.format("%.0f", (math.floor(UseSignalStateResult.robuxSpentToday))), LocalizationService.RobloxLocaleId)
			}
		})
		local MenuItem = UseLocalizationResult.menuItem
		
		return {
			item = ReactModule.useMemo(function()
				-- upvalues: UseSignalStateResult (copy), IconName (upval), UseLocalizationResult (copy), MenuItem (copy)
				local BadgeInfo = nil
				
				if UseSignalStateResult ~= nil then
					local AdditionalUsageEnabled = UseSignalStateResult.freeTrialPctUsed >= 100 and UseSignalStateResult.limitSettings.additionalUsageEnabled
					BadgeInfo = {
						type = "Badge",
						icon = if AdditionalUsageEnabled then IconName.Robux else nil,
						text = UseLocalizationResult.usage or ""
					}
				end
				return {
					id = "creator-credit-ai-usage",
					text = MenuItem,
					trailing = BadgeInfo
				}
			end, { UseSignalStateResult, UseLocalizationResult, MenuItem }),
			activate = UseResult
		}
	end
}