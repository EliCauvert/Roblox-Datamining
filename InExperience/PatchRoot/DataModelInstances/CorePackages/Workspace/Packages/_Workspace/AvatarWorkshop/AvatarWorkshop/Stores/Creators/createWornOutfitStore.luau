-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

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
	local p2 = p1 or {}
	local AvatarStateStore = p2.avatarStateStore or GetAvatarStateStoreModule(false)
	local AvatarsPageStore = p2.avatarsPageStore or GetInventoryPageStoreModule(InventoryPagesDataModule[ScreensModule.Inventory.Avatars])
	local InventoryStore = p2.inventoryStore or AvatarInventoryModule.getAvatarInventoryStore(false)
	local Computed = CreateComputedFunction(function(p3)
		-- upvalues: AvatarStateStore (copy), AvatarsPageStore (copy), InventoryStore (copy), IsWearingOutfitModule (upval), GetOutfitAvatarStateModule (upval), GetOutfitKindModule (upval)
		local AvatarState = AvatarStateStore.getAvatarState(p3)
		
		if AvatarState == nil then
			return nil
		end
		local DataResult = nil
		for _, Value in AvatarsPageStore.getEntries(p3) do
			DataResult = InventoryStore.getOutfit(Value.itemId).data(p3)
			
			if DataResult and DataResult.outfitDetail and IsWearingOutfitModule(GetOutfitAvatarStateModule(Value.itemId, DataResult.outfitDetail), GetOutfitKindModule(DataResult.itemCategory.itemSubType, DataResult.outfitDetail), AvatarState) then
				return DataResult
			end
		end
		return nil
	end)
	local Computed1 = CreateComputedFunction(function(p4)
		-- upvalues: AvatarStateStore (copy), AvatarsPageStore (copy), InventoryStore (copy), IsWearingOutfitModule (upval), GetOutfitAvatarStateModule (upval), GetOutfitKindModule (upval)
		local DataResults = {}
		local AvatarState = AvatarStateStore.getAvatarState(p4)
		
		if AvatarState == nil then
			return DataResults
		end
		for _, Value in AvatarsPageStore.getEntries(p4) do
			local DataResult = InventoryStore.getOutfit(Value.itemId).data(p4)
			
			if DataResult and DataResult.outfitDetail and IsWearingOutfitModule(GetOutfitAvatarStateModule(Value.itemId, DataResult.outfitDetail), GetOutfitKindModule(DataResult.itemCategory.itemSubType, DataResult.outfitDetail), AvatarState) then
				table.insert(DataResults, DataResult)
			end
		end
		return DataResults
	end)
	local Computed2 = CreateComputedFunction(function(p5)
		-- upvalues: FFlagAXAvatarWorkshopPinningModule (upval), AvatarStateStore (copy), AvatarsPageStore (copy)
		if FFlagAXAvatarWorkshopPinningModule then
			return AvatarStateStore.getAvatarState(p5) ~= nil and (AvatarsPageStore.getLastPageReached(p5) or AvatarsPageStore.getHasFetchError(p5))
		else
			return AvatarsPageStore.getLastPageReached(p5)
		end
	end)
	local v1 = nil
	
	local function stopFetchingRemainingPages() --[[ Line: 120 | Recovered 1 call inlined by the compiler ]]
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
			stopFetchingRemainingPages()
			local Config = { isFinished = false, dispose = nil }
			v1 = Config
			Config.dispose = CreateEffectFunction(function(p5)
				-- upvalues: Config (copy), AvatarStateStore (upval), Computed (upval), AvatarsPageStore (upval)
				if Config.isFinished then return end
				if AvatarStateStore.getAvatarState(p5) == nil then return end
				if Computed(p5) ~= nil or AvatarsPageStore.getLastPageReached(p5) then
					Config.isFinished = true
					
					return
				end
				if not AvatarsPageStore.getHasFetchError(p5) and not AvatarsPageStore.getIsFetching(p5) then
					AvatarsPageStore.fetchNextPage()
				end
			end)
			
			return stopFetchingRemainingPages
		end
	}
end