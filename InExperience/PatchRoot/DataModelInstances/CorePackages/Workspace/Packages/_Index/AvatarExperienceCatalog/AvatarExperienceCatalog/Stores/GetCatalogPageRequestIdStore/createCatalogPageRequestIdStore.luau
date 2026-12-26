-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local HttpService = game:GetService("HttpService")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local SignalsModule = require(Parent.Signals)
local NormalizeScreenSizeForWireFunction = require(Parent.AvatarExperienceCommon).Utils.normalizeScreenSizeForWire
local SendAXCounterV2Function = require(Parent.AvatarExperienceAnalytics).sendAXCounterV2
local ConstantsModule = require(AvatarExperienceCatalog.Constants)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXSduiBracedPageRequestId = AvatarExperienceFlagsModule.FFlagAXSduiBracedPageRequestId
local FFlagAXSduiPageVariantRequestId = AvatarExperienceFlagsModule.FFlagAXSduiPageVariantRequestId
local FFlagAXSduiPublishRequestIdWithResponse = AvatarExperienceFlagsModule.FFlagAXSduiPublishRequestIdWithResponse

local function getVariantKey(Key, p1): string --[[ Line: 60 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: NormalizeScreenSizeForWireFunction (copy)
	return `{Key}|{NormalizeScreenSizeForWireFunction(p1)}`
end

return function()
	-- upvalues: SignalsModule (copy), FFlagAXSduiBracedPageRequestId (copy), HttpService (copy), SendAXCounterV2Function (copy), ConstantsModule (copy), NormalizeScreenSizeForWireFunction (copy), FFlagAXSduiPageVariantRequestId (copy), FFlagAXSduiPublishRequestIdWithResponse (copy), getVariantKey (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Guids = {}
	local Keys = {}
	local T = {}
	local Guids1 = {}
	
	local function generateRequestId()
		-- upvalues: FFlagAXSduiBracedPageRequestId (upval), HttpService (upval)
		if FFlagAXSduiBracedPageRequestId then
			return HttpService:GenerateGUID(true)
		else
			return HttpService:GenerateGUID(false)
		end
	end
	
	local function setIdentifierRequestId(Key, p1)
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		
		if SignalResult[Key] ~= p1 then
			local Copy = table.clone(SignalResult)
			Copy[Key] = p1
			Signal2(Copy)
		end
	end
	
	local function recordFetchedVariant(Key, Key1, p1)
		-- upvalues: T (copy), SendAXCounterV2Function (upval), ConstantsModule (upval), NormalizeScreenSizeForWireFunction (upval)
		local Entry = T[Key]
		
		if Entry == nil then
			Entry = {}
			T[Key] = Entry
		end
		if Entry[Key1] then return end
		if next(Entry) ~= nil then
			SendAXCounterV2Function(ConstantsModule.COUNTERS.CatalogPageSecondVariantFetched, {
				identifier = Key,
				screenSize = NormalizeScreenSizeForWireFunction(p1)
			})
		end
		Entry[Key1] = true
	end
	
	local function getOrCreateVariantRequestIdForKey(Key, Key1, p1)
		-- upvalues: Guids (copy), recordFetchedVariant (copy), Keys (copy), Signal (copy), FFlagAXSduiBracedPageRequestId (upval), HttpService (upval), Signal2 (copy)
		local Guid = Guids[Key1]
		
		if Guid ~= nil then
			return Guid
		end
		recordFetchedVariant(Key, Key1, p1)
		local SignalResultEntry = nil
		
		if Keys[Key] == nil then
			Keys[Key] = Key1
			SignalResultEntry = Signal(false)[Key] or (if FFlagAXSduiBracedPageRequestId then HttpService:GenerateGUID(true) else HttpService:GenerateGUID(false))
		else
			SignalResultEntry = if FFlagAXSduiBracedPageRequestId then HttpService:GenerateGUID(true) else HttpService:GenerateGUID(false)
		end
		Guids[Key1] = SignalResultEntry
		
		if Keys[Key] == Key1 then
			local SignalResult = Signal(false)
			
			if SignalResult[Key] == SignalResultEntry then
				return SignalResultEntry
			end
			local Copy = table.clone(SignalResult)
			Copy[Key] = SignalResultEntry
			Signal2(Copy)
		end
		return SignalResultEntry
	end
	
	local function resetPageRequestId(p1)
		-- upvalues: FFlagAXSduiPageVariantRequestId (upval), Keys (copy), Guids (copy), Signal (copy), Signal2 (copy)
		if FFlagAXSduiPageVariantRequestId then
			local Key = Keys[p1]
			
			if Key ~= nil then
				Guids[Key] = nil
			end
		end
		local SignalResult = Signal(false)
		
		if SignalResult[p1] == nil then return end
		local T = {}
		
		for i, Value in SignalResult do
			if i ~= p1 then
				T[i] = Value
			end
		end
		Signal2(T)
	end
	
	return {
		getPageRequestIdMap = Signal,
		getOrCreatePageRequestId = function(Key)
			-- upvalues: FFlagAXSduiPageVariantRequestId (upval), Keys (copy), Guids (copy), Signal (copy), FFlagAXSduiBracedPageRequestId (upval), HttpService (upval), Signal2 (copy)
			local v1 = nil
			
			if FFlagAXSduiPageVariantRequestId then
				v1 = Keys[Key]
				
				if v1 ~= nil then
					local Guid = Guids[v1]
					
					if Guid ~= nil then
						return Guid
					end
				end
			end
			local SignalResult = Signal(false)
			local SignalResultEntry = SignalResult[Key]
			
			if SignalResultEntry ~= nil then
				return SignalResultEntry
			end
			local Guid = if FFlagAXSduiBracedPageRequestId and FFlagAXSduiBracedPageRequestId then HttpService:GenerateGUID(true) else HttpService:GenerateGUID(false)
			
			if FFlagAXSduiPageVariantRequestId and v1 ~= nil then
				Guids[v1] = Guid
			end
			local Copy = table.clone(SignalResult)
			Copy[Key] = Guid
			Signal2(Copy)
			
			return Guid
		end,
		resetPageRequestId = resetPageRequestId,
		getOrCreatePageVariantRequestId = function(Key, p2)
			-- upvalues: getOrCreateVariantRequestIdForKey (copy), NormalizeScreenSizeForWireFunction (upval), getVariantKey (upval)
			return (getOrCreateVariantRequestIdForKey(Key, getVariantKey(Key, p2), p2))
		end,
		activatePageVariant = function(Key, p2)
			-- upvalues: NormalizeScreenSizeForWireFunction (upval), getOrCreateVariantRequestIdForKey (copy), Keys (copy), Signal (copy), Signal2 (copy), getVariantKey (upval)
			local VariantKey: string = getVariantKey(Key, p2)
			local OrCreateVariantRequestIdForKey = getOrCreateVariantRequestIdForKey(Key, VariantKey, p2)
			Keys[Key] = VariantKey
			local SignalResult = Signal(false)
			
			if SignalResult[Key] == OrCreateVariantRequestIdForKey then
				return OrCreateVariantRequestIdForKey
			else
				local Copy = table.clone(SignalResult)
				Copy[Key] = OrCreateVariantRequestIdForKey
				Signal2(Copy)
				
				return OrCreateVariantRequestIdForKey
			end
		end,
		resetPageVariantRequestId = function(p2, p3)
			-- upvalues: NormalizeScreenSizeForWireFunction (upval), Keys (copy), Guids (copy), FFlagAXSduiPublishRequestIdWithResponse (upval), Guids1 (copy), resetPageRequestId (copy), getVariantKey (upval)
			local VariantKey: string = getVariantKey(p2, p3)
			local Key = Keys[p2]
			Guids[VariantKey] = nil
			
			if FFlagAXSduiPublishRequestIdWithResponse then
				Guids1[VariantKey] = nil
			end
			if Key == nil or Key == VariantKey then
				resetPageRequestId(p2)
			end
		end,
		beginPageVariantRefresh = function(Key, p2)
			-- upvalues: NormalizeScreenSizeForWireFunction (upval), Guids (copy), getOrCreateVariantRequestIdForKey (copy), FFlagAXSduiBracedPageRequestId (upval), HttpService (upval), Guids1 (copy), getVariantKey (upval)
			local VariantKey: string = getVariantKey(Key, p2)
			
			if Guids[VariantKey] == nil then
				return (getOrCreateVariantRequestIdForKey(Key, VariantKey, p2))
			else
				local Guid = if FFlagAXSduiBracedPageRequestId then HttpService:GenerateGUID(true) else HttpService:GenerateGUID(false)
				Guids1[VariantKey] = Guid
				
				return Guid
			end
		end,
		getPageVariantRequestIdToSend = function(Key, p2)
			-- upvalues: NormalizeScreenSizeForWireFunction (upval), Guids1 (copy), getOrCreateVariantRequestIdForKey (copy), getVariantKey (upval)
			local VariantKey: string = getVariantKey(Key, p2)
			
			return Guids1[VariantKey] or getOrCreateVariantRequestIdForKey(Key, VariantKey, p2)
		end,
		commitPageVariantRequestId = function(Key, p2, p3)
			-- upvalues: NormalizeScreenSizeForWireFunction (upval), Guids1 (copy), Guids (copy), Keys (copy), Signal (copy), Signal2 (copy), getVariantKey (upval)
			local VariantKey: string = getVariantKey(Key, p2)
			
			if Guids1[VariantKey] ~= p3 then return end
			Guids1[VariantKey] = nil
			Guids[VariantKey] = p3
			
			if Keys[Key] == VariantKey then
				local SignalResult = Signal(false)
				
				if SignalResult[Key] == p3 then return end
				local Copy = table.clone(SignalResult)
				Copy[Key] = p3
				Signal2(Copy)
			end
		end,
		discardPageVariantRequestId = function(p2, p3, p4)
			-- upvalues: NormalizeScreenSizeForWireFunction (upval), Guids1 (copy), getVariantKey (upval)
			local VariantKey: string = getVariantKey(p2, p3)
			
			if Guids1[VariantKey] == p4 then
				Guids1[VariantKey] = nil
			end
		end,
		getPageVariantRequestId = function(p2, p3)
			-- upvalues: Guids (copy), NormalizeScreenSizeForWireFunction (upval), getVariantKey (upval)
			return Guids[getVariantKey(p2, p3)]
		end
	}
end