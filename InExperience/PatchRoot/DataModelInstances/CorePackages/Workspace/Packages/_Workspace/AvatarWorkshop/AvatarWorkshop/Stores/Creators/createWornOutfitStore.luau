local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarInventoryModule = require(Parent.DataHydration.AvatarInventory)
local SignalsModule = require(Parent.Signals)
local CreateComputedFunction = SignalsModule.createComputed
local CreateEffectFunction = SignalsModule.createEffect
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local InventoryPagesDataModule = require(AvatarWorkshop.Constants.InventoryPagesData)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local _ = require(AvatarWorkshop.Stores.Creators.createAvatarStateStore)
local _ = require(AvatarWorkshop.Stores.Creators.createInventoryPageStore)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetInventoryPageStoreModule = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local GetOutfitAvatarStateModule = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local GetOutfitKindModule = require(AvatarWorkshop.Utils.getOutfitKind)
local IsWearingOutfitModule = require(AvatarWorkshop.Utils.isWearingOutfit)

return function(p1)
	-- upvalues: GetAvatarStateStoreModule (copy), GetInventoryPageStoreModule (copy), InventoryPagesDataModule (copy), ScreensModule (copy), AvatarInventoryModule (copy), CreateComputedFunction (copy), IsWearingOutfitModule (copy), GetOutfitAvatarStateModule (copy), GetOutfitKindModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), CreateEffectFunction (copy)
	local P0 = p1 or {}
	local AvatarStateStore = P0.avatarStateStore or GetAvatarStateStoreModule(false)
	local AvatarsPageStore = P0.avatarsPageStore or GetInventoryPageStoreModule(InventoryPagesDataModule[ScreensModule.Inventory.Avatars])
	local InventoryStore = P0.inventoryStore or AvatarInventoryModule.getAvatarInventoryStore(false)
	local Computed = CreateComputedFunction(function(p2)
		-- upvalues: AvatarStateStore (copy), AvatarsPageStore (copy), InventoryStore (copy), IsWearingOutfitModule (upval), GetOutfitAvatarStateModule (upval), GetOutfitKindModule (upval)
		local AvatarState = AvatarStateStore.getAvatarState(p2)
		
		if AvatarState == nil then
			return nil
		end
		local DataResult = nil
		for _, value in AvatarsPageStore.getEntries(p2) do
			DataResult = InventoryStore.getOutfit(value.itemId).data(p2)
			
			if DataResult and DataResult.outfitDetail and IsWearingOutfitModule(GetOutfitAvatarStateModule(value.itemId, DataResult.outfitDetail), GetOutfitKindModule(DataResult.itemCategory.itemSubType, DataResult.outfitDetail), AvatarState) then
				return DataResult
			end
		end
		return nil
	end)
	local Computed1 = CreateComputedFunction(function(p3)
		-- upvalues: AvatarStateStore (copy), AvatarsPageStore (copy), InventoryStore (copy), IsWearingOutfitModule (upval), GetOutfitAvatarStateModule (upval), GetOutfitKindModule (upval)
		local DataResults = {}
		local AvatarState = AvatarStateStore.getAvatarState(p3)
		
		if AvatarState == nil then
			return DataResults
		end
		for _, value in AvatarsPageStore.getEntries(p3) do
			local DataResult = InventoryStore.getOutfit(value.itemId).data(p3)
			
			if DataResult and DataResult.outfitDetail and IsWearingOutfitModule(GetOutfitAvatarStateModule(value.itemId, DataResult.outfitDetail), GetOutfitKindModule(DataResult.itemCategory.itemSubType, DataResult.outfitDetail), AvatarState) then
				table.insert(DataResults, DataResult)
			end
		end
		return DataResults
	end)
	local Computed2 = CreateComputedFunction(function(p4)
		-- upvalues: FFlagAXAvatarWorkshopPinningModule (upval), AvatarStateStore (copy), AvatarsPageStore (copy)
		return if FFlagAXAvatarWorkshopPinningModule then AvatarStateStore.getAvatarState(p4) ~= nil and (AvatarsPageStore.getLastPageReached(p4) or AvatarsPageStore.getHasFetchError(p4)) else AvatarsPageStore.getLastPageReached(p4)
	end)
	local v1 = nil
	
	local function stopFetchingRemainingPages()
		-- upvalues: v1 (ref)
		if v1 then
			v1.isFinished = true
			
			if v1.dispose then
				v1.dispose()
			end
			v1 = nil
		end
	end
	
	return {
		getWornOutfits = Computed1,
		getWornOutfit = Computed,
		getIsSearchComplete = Computed2,
		fetchRemainingPages = function()
			-- upvalues: v1 (ref), stopFetchingRemainingPages (copy), CreateEffectFunction (upval), AvatarStateStore (copy), Computed (copy), AvatarsPageStore (copy)
			if v1 and not v1.isFinished then
				return stopFetchingRemainingPages
			end
			if v1 then
				v1.isFinished = true
				
				if v1.dispose then
					v1.dispose()
				end
				v1 = nil
			end
			local config = { isFinished = false, dispose = nil }
			v1 = config
			config.dispose = CreateEffectFunction(function(p4)
				-- upvalues: config (copy), AvatarStateStore (upval), Computed (upval), AvatarsPageStore (upval)
				if config.isFinished then return end
				if AvatarStateStore.getAvatarState(p4) == nil then return end
				if Computed(p4) ~= nil or AvatarsPageStore.getLastPageReached(p4) then
					config.isFinished = true
					
					return
				end
				if not AvatarsPageStore.getHasFetchError(p4) and not AvatarsPageStore.getIsFetching(p4) then
					AvatarsPageStore.fetchNextPage()
				end
			end)
			
			return stopFetchingRemainingPages
		end
	}
end