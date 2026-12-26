-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local CreateSignalFunction = require(Parent.Signals).createSignal
local AvatarInventoryModule = require(Parent.DataHydration.AvatarInventory)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)

local function getQuery(p1)
	if not p1.assetTypes then
		return if p1.outfitInventoryTypes then {
			outfitInventoryTypes = table.clone(p1.outfitInventoryTypes)
		} else nil
	end
	local Buffer = table.create(#p1.assetTypes)
	
	for _, AssetType in p1.assetTypes do
		table.insert(Buffer, AssetType.Value)
	end
	return { assetTypeIds = Buffer }
end

return function(p2, p3)
	-- upvalues: AvatarInventoryModule (copy), getQuery (copy), CreateSignalFunction (copy), FFlagAXAvatarWorkshopPinningModule (copy)
	local p4 = p3 or AvatarInventoryModule.getAvatarInventoryStore(false)
	local Query = getQuery(p2)
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction(false)
	local Signal3, Signal2_2 = CreateSignalFunction(false)
	local Signal4, Signal2_3 = CreateSignalFunction(false)
	local Signal5, Signal2_4 = CreateSignalFunction(false)
	local Signal6, Signal2_5 = CreateSignalFunction(false)
	local NextPageToken = nil
	local Count = 0
	local Flag = false
	local T = {}
	
	local function applyPage(p5)
		-- upvalues: NextPageToken (ref), Signal2_2 (copy), Signal2_3 (copy), Flag (ref), T (ref), Signal (copy), Signal2 (copy)
		NextPageToken = p5.nextPageToken
		Signal2_2(true)
		Signal2_3(p5.nextPageToken == nil)
		local Flag1: boolean = Flag
		Flag = false
		
		if Flag1 then
			T = {}
		end
		local T1 = if Flag1 then {} else table.clone(Signal(false))
		
		for _, Item in p5.items do
			local Text: string = `{Item.itemType}:{Item.itemId}`
			
			if not T[Text] then
				T[Text] = true
				table.insert(T1, Item)
			end
		end
		if Flag1 or #p5.items > 0 then
			Signal2(T1)
		end
	end
	
	local function fetchNextPage()
		-- upvalues: Signal5 (copy), Signal4 (copy), Query (copy), Signal2_4 (copy), Signal2_5 (copy), Count (ref), p4 (copy), NextPageToken (ref), applyPage (copy), Signal2_1 (copy)
		if Signal5(false) or Signal4(false) then return end
		if Query then
			Signal2_4(true)
			Signal2_5(false)
			local Count1 = Count
			p4.fetchPage(Query, NextPageToken):andThen(function(Result)
				-- upvalues: Count1 (copy), Count (upval), applyPage (upval)
				if Count1 == Count then
					applyPage(Result)
				end
			end):catch(function(Err)
				-- upvalues: Count1 (copy), Count (upval), Signal2_5 (upval)
				if Count1 == Count then
					warn("createInventoryPageStore: avatar-inventory fetch failed:", if typeof(Err) == "table" then Err.errorMessage else Err)
					Signal2_5(true)
				end
			end):finally(function()
				-- upvalues: Count1 (copy), Count (upval), Signal2_1 (upval), Signal2_4 (upval)
				if Count1 == Count then
					Signal2_1(true)
					Signal2_4(false)
				end
			end)
		else
			warn("createInventoryPageStore: pageData must specify assetTypes or outfitInventoryTypes")
		end
	end
	
	return {
		getEntries = Signal,
		getDidInitialFetch = Signal1,
		getHasLoadedPage = Signal3,
		getLastPageReached = Signal4,
		getIsFetching = Signal5,
		getHasFetchError = Signal6,
		fetchNextPage = fetchNextPage,
		refresh = function()
			-- upvalues: Count (ref), NextPageToken (ref), Flag (ref), Signal2_3 (copy), FFlagAXAvatarWorkshopPinningModule (upval), Signal2_4 (copy), Signal2_5 (copy), fetchNextPage (copy)
			Count += 1
			NextPageToken = nil
			Flag = true
			Signal2_3(false)
			
			if FFlagAXAvatarWorkshopPinningModule then
				Signal2_4(false)
				Signal2_5(false)
			else
				Signal2_5(false)
				Signal2_4(false)
			end
			fetchNextPage()
		end,
		getItem = function(p6)
			-- upvalues: p4 (copy)
			if p6.itemType == "Outfit" then
				return p4.getOutfit(p6.itemId).data(false)
			else
				return p4.getAsset(p6.itemId).data(false)
			end
		end
	}
end