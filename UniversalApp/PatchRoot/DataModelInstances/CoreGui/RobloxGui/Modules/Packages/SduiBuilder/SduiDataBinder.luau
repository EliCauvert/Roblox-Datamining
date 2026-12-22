local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local TryGetPathFromDataModule = require(SduiBuilder.Parent.Data.tryGetPathFromData)
local SduiDataBindingContentTypeModule = require(SduiBuilder.Generated.SduiDataBindingContentType)
local GetSduiClientPageScopeModule = require(SduiBuilder.getSduiClientPageScope)
local GetContentSourcesModule = require(SduiBuilder.getContentSources)
local config = {
	responsive = true,
	policy = true,
	clientPageScope = true,
	capability = true
}

local function _(p1)
	-- upvalues: GetContentSourcesModule (copy)
	return GetContentSourcesModule.getHydrationSource(p1)
end

local _ = function(p1, p2, p3, p4)
	return if p1.calculateDerivedField == nil then nil else p1.calculateDerivedField(p2, p3, p4)
end

local function getDataHydrationField(HydrationSource, p1, Entry, p2, p3, p4)
	-- upvalues: TryGetPathFromDataModule (copy)
	local ReadResult = HydrationSource.read(p2, p4)
	
	if not ReadResult then
		error(`No available data object for {p1} {table.concat(Entry, ".")} for id: {p2}`)
	end
	local DataResult = ReadResult.data(p3)
	local StatusResult = ReadResult.status(p3)
	
	if not DataResult then
		return nil, StatusResult
	end
	local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(DataResult, Entry, 2)
	
	if TryGetPathFromDataModuleResult then
		return TryGetPathFromDataModuleResult2, StatusResult
	elseif #Entry == 2 then
		local Entry1 = Entry[2]
		
		return if HydrationSource.calculateDerivedField == nil then nil else HydrationSource.calculateDerivedField(Entry1, DataResult, p3), StatusResult
	else
		return nil, StatusResult
	end
end

return {
	updateDataStores = function(p5, p6)
		-- upvalues: GetContentSourcesModule (copy)
		GetContentSourcesModule.forEachHydrationWriter(function(p7, Callback: (any, any) -> ())
			-- upvalues: p5 (copy), p6 (copy)
			local v1 = p5[p7]
			
			if v1 then
				Callback(v1, p6)
			end
		end)
	end,
	getDataObjectSignal = function(p5, _, p6, p7)
		-- upvalues: GetContentSourcesModule (copy)
		local HydrationSource = GetContentSourcesModule.getHydrationSource(p5)
		
		return if HydrationSource == nil then nil else HydrationSource.read(p6, p7)
	end,
	getFieldValue = function(p5, p6, p7, p8, p9)
		-- upvalues: GetContentSourcesModule (copy), getDataHydrationField (copy)
		if #p6 < 2 then
			return nil, nil
		end
		local HydrationSource = GetContentSourcesModule.getHydrationSource(p5)
		
		if HydrationSource == nil then
			return nil, nil
		else
			return if HydrationSource.resolveField then HydrationSource.resolveField(p6, p7, p8, p9) else getDataHydrationField(HydrationSource, p5, p6, p7, p8, p9)
		end
	end,
	isClientContentType = function(p5)
		-- upvalues: config (copy)
		return config[p5] or false
	end,
	getFieldValueForClientContentType = function(ClientPageScope, Entry, p5, p6)
		-- upvalues: SduiDataBindingContentTypeModule (copy), GetSduiClientPageScopeModule (copy), GetContentSourcesModule (copy)
		if ClientPageScope ~= SduiDataBindingContentTypeModule.clientPageScope then
			local ClientSource = GetContentSourcesModule.getClientSource(ClientPageScope)
			
			return if ClientSource == nil then nil else ClientSource.read(Entry, p5)
		end
		local ConfigKey = if p6 then p6.configKey else nil
		
		if ConfigKey and #Entry >= 2 then
			return GetSduiClientPageScopeModule(ConfigKey).getSignal(Entry[2])(p5), nil
		else
			return nil
		end
	end
}