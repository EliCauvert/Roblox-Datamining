-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local FFlagAXEnableInspectAndBuyBulkPurchase = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAXEnableInspectAndBuyBulkPurchase
local FIntBulkPurchaseRequestLimit = require(CorePackages.Workspace.Packages.SharedFlags).FIntBulkPurchaseRequestLimit
local FIntBulkPurchaseThrottleLimit = require(CorePackages.Workspace.Packages.SharedFlags).FIntBulkPurchaseThrottleLimit
local FFlagFilterOutShopOnlyItemsOnBulkPurchase = require(CorePackages.Workspace.Packages.SharedFlags).FFlagFilterOutShopOnlyItemsOnBulkPurchase
local FFlagAXEnableTimedOptionsServerScript = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAXEnableTimedOptionsServerScript

if FFlagAXEnableInspectAndBuyBulkPurchase then
	local ServerSideBulkPurchaseEvent = Instance.new("RemoteEvent")
	ServerSideBulkPurchaseEvent.Name = "ServerSideBulkPurchaseEvent"
	ServerSideBulkPurchaseEvent.Parent = RobloxReplicatedStorage
	local NewCurrentTimes = {}
	local Config = if FFlagFilterOutShopOnlyItemsOnBulkPurchase then { ShopOnly = "ShopOnly" } else nil
	local Data = {
		Bundle = Enum.MarketplaceProductType.AvatarBundle,
		Asset = Enum.MarketplaceProductType.AvatarAsset
	}
	
	local function getBatchItemDetailsServerSide(Items)
		-- upvalues: Url (copy), FFlagAXEnableTimedOptionsServerScript (copy), HttpService (copy), HttpRbxApiService (copy)
		local Success, Result = pcall(function()
			-- upvalues: Url (upval), FFlagAXEnableTimedOptionsServerScript (upval), Items (copy), HttpService (upval), HttpRbxApiService (upval)
			local Text = Url.CATALOG_URL .. "v1/catalog/items/details"
			local Json = nil
			
			if FFlagAXEnableTimedOptionsServerScript then
				local Items1 = {}
				
				for _, Value in Items do
					table.insert(Items1, { id = Value.id, itemType = Value.itemType })
				end
				Json = HttpService:JSONEncode({ items = Items1 })
			else
				Json = HttpService:JSONEncode({ items = Items })
			end
			return HttpService:JSONDecode((HttpRbxApiService:PostAsyncFullUrl(Text, Json, Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson)))
		end)
		
		return if Success then Result else nil
	end
	
	local function isLimited(p1): boolean
		local ItemRestrictions = p1.itemRestrictions
		local FoundIndex = ItemRestrictions and table.find(ItemRestrictions, "LimitedUnique")
		local FoundIndex1 = ItemRestrictions and table.find(ItemRestrictions, "Collectible")
		
		return (ItemRestrictions and table.find(ItemRestrictions, "Limited")) ~= nil or FoundIndex ~= nil or FoundIndex1 ~= nil
	end
	
	local function validatePlayer(Player: Player): boolean
		return Player.UserId and not (Player.UserId <= 0) or false
	end
	
	local function validateItem(p1): boolean
		return type(p1) == "table" and p1.id ~= nil and p1.itemType ~= nil and type(p1.itemType) == "number" and type(p1.id) == "number" and p1.id ~= 0 and (p1.itemType == Enum.AvatarItemType.Asset.Value or p1.itemType == Enum.AvatarItemType.Bundle.Value)
	end
	
	local function validateIncomingItems(List)
		-- upvalues: FIntBulkPurchaseRequestLimit (copy), validateItem (copy), FFlagAXEnableTimedOptionsServerScript (copy)
		local List1 = {}
		
		if not List then
			return nil
		end
		if type(List) ~= "table" then
			return nil
		end
		if FIntBulkPurchaseRequestLimit < #List then
			return nil
		end
		local Count = 0
		
		for _, Value in List do
			if FIntBulkPurchaseRequestLimit <= Count then break end
			if validateItem(Value) then
				table.insert(List1, {
					id = Value.id,
					itemType = Value.itemType,
					PurchaseOptions = if FFlagAXEnableTimedOptionsServerScript then Value.PurchaseOptions else nil
				})
				Count += 1
			end
		end
		return List1
	end
	
	local function isThrottled(Player): boolean --[[ Line: 195 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: NewCurrentTimes (copy), FIntBulkPurchaseThrottleLimit (copy)
		local NewCurrentTime = NewCurrentTimes[Player]
		
		if NewCurrentTime and tick() < NewCurrentTime then
			return true
		else
			NewCurrentTimes[Player] = tick() + FIntBulkPurchaseThrottleLimit
			
			return false
		end
	end
	
	Players.PlayerRemoving:Connect(function(Player)
		-- upvalues: NewCurrentTimes (copy)
		NewCurrentTimes[Player] = nil
	end)
	ServerSideBulkPurchaseEvent.OnServerEvent:Connect(function(Player: Player, p1)
		-- upvalues: NewCurrentTimes (copy), FIntBulkPurchaseThrottleLimit (copy), validateIncomingItems (copy), Url (copy), FFlagAXEnableTimedOptionsServerScript (copy), HttpService (copy), HttpRbxApiService (copy), isLimited (copy), FFlagFilterOutShopOnlyItemsOnBulkPurchase (copy), Config (copy), Data (copy), MarketplaceService (copy), isThrottled (copy)
		if (not Player.UserId or Player.UserId <= 0) and true then return end
		local IsThrottled: boolean = isThrottled(Player)
		if IsThrottled then return end
		local ValidateIncomingItemsResult = validateIncomingItems(p1)
		
		if ValidateIncomingItemsResult == nil or #ValidateIncomingItemsResult == 0 then return end
		local Success, Result = pcall(function()
			-- upvalues: Url (upval), FFlagAXEnableTimedOptionsServerScript (upval), ValidateIncomingItemsResult (copy), HttpService (upval), HttpRbxApiService (upval)
			local Text = Url.CATALOG_URL .. "v1/catalog/items/details"
			local Json = nil
			
			if FFlagAXEnableTimedOptionsServerScript then
				local Items1 = {}
				
				for _, Value in ValidateIncomingItemsResult do
					table.insert(Items1, { id = Value.id, itemType = Value.itemType })
				end
				Json = HttpService:JSONEncode({ items = Items1 })
			else
				Json = HttpService:JSONEncode({ items = ValidateIncomingItemsResult })
			end
			return HttpService:JSONDecode((HttpRbxApiService:PostAsyncFullUrl(Text, Json, Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson)))
		end)
		local Result1 = if Success then Result else nil
		local T = if FFlagAXEnableTimedOptionsServerScript then {} else nil
		
		if FFlagAXEnableTimedOptionsServerScript then
			for _, Value in ValidateIncomingItemsResult do
				if Value.PurchaseOptions and T then
					T[Value.id] = Value.PurchaseOptions
				end
			end
		end
		local List = {}
		
		if Result1 ~= nil then
			for _, Entry in Result1.data do
				if (Entry.saleLocationType ~= "MyExperiencesOnly" and Entry.saleLocationType ~= "ExperiencesById" and Entry.saleLocationType ~= "ExperiencesDevApiOnly" or Entry.unitsAvailableForConsumption == 0 and isLimited(Entry)) and (not FFlagFilterOutShopOnlyItemsOnBulkPurchase or not Config or Entry.saleLocationType ~= Config.ShopOnly or Entry.unitsAvailableForConsumption == 0 and isLimited(Entry)) then
					table.insert(List, {
						Id = tostring(Entry.id),
						Type = Data[Entry.itemType],
						PurchaseOptions = if FFlagAXEnableTimedOptionsServerScript and T and T[Entry.id] then T[Entry.id] else nil
					})
				end
			end
		end
		if #List > 0 then
			MarketplaceService:PromptBulkPurchase(Player, List, {})
		end
	end)
end