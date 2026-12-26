-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local UseInventoryGridViewModelModule = require(AvatarWorkshop.Components.Inventory.InventoryGrid.useInventoryGridViewModel)
local _ = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local UseShowToastModule = require(AvatarWorkshop.Hooks.useShowToast)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local _ = require(script.Parent.EmotesPageTypes)
local IconName = FoundationModule.Enums.IconName
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), ReactModule (copy), UseShowToastModule (copy), UseLocalizationFunction (copy), UseInventoryGridViewModelModule (copy), IconName (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(UseSignalStateResult.getEquippedEmotes)
	local UseStateResult, UseStateResult2 = ReactModule.useState(1)
	local UseShowToastModuleResult = UseShowToastModule()
	local AlreadyAssigned = UseLocalizationFunction({ alreadyAssigned = "Feature.Avatar.EmoteAlreadyAssigned" }).alreadyAssigned
	
	return {
		slots = ReactModule.useMemo(function()
			-- upvalues: UseSignalStateResult1 (copy), IconName (upval)
			local Buffer = table.create(8)
			
			for i = 1, 8 do
				table.insert(Buffer, {
					slotType = "Asset",
					id = i,
					text = tostring(i),
					content = {
						assetId = UseSignalStateResult1[i],
						placeholderIcon = IconName.SquareFaceWavingHand
					}
				})
			end
			return Buffer
		end, { UseSignalStateResult1 }),
		activeSlotIds = { [UseStateResult] = true },
		onSlotActivated = ReactModule.useCallback(function(p2)
			-- upvalues: UseStateResult2 (copy)
			if typeof(p2) == "number" then
				UseStateResult2(p2)
			end
		end, {}),
		grid = UseInventoryGridViewModelModule({
			pageData = p1.pageData,
			getAssetCardState = ReactModule.useCallback(function(p2)
				-- upvalues: UseSignalStateResult1 (copy), UseStateResult (copy), UseSignalStateResult (copy), UseShowToastModuleResult (copy), AlreadyAssigned (copy)
				local IsUseSignalStateResultEntryMatch = UseSignalStateResult1[UseStateResult] == p2
				
				return {
					isSelected = IsUseSignalStateResultEntryMatch,
					onActivated = function()
						-- upvalues: IsUseSignalStateResultEntryMatch (copy), UseSignalStateResult (upval), UseStateResult (upval), UseSignalStateResult1 (upval), p2 (copy), UseShowToastModuleResult (upval), AlreadyAssigned (upval)
						if IsUseSignalStateResultEntryMatch then
							UseSignalStateResult.unequipEmote(UseStateResult)
							
							return
						end
						for _, Value in UseSignalStateResult1 do
							if Value == p2 then
								UseShowToastModuleResult({
									testId = "avatar-workshop-emote-already-assigned-toast",
									title = AlreadyAssigned
								})
								
								return
							end
						end
						UseSignalStateResult.equipEmote(p2, UseStateResult)
					end
				}
			end, {
				UseSignalStateResult,
				UseSignalStateResult1,
				UseStateResult,
				UseShowToastModuleResult,
				AlreadyAssigned
			})
		})
	}
end