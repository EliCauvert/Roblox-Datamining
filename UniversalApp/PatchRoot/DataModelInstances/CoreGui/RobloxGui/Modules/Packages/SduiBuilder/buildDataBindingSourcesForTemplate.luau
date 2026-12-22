local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local TryGetPathFromDataModule = require(SduiBuilder.Parent.Data.tryGetPathFromData)
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
local GetContentSourcesModule = require(SduiBuilder.getContentSources)

return function(p1, List, Callback: (any) -> ())
	-- upvalues: ProtoVariableMapperModule (copy), SplitDottedPathModule (copy), TryGetPathFromDataModule (copy), GetContentSourcesModule (copy)
	local t = {}
	local v1 = nil
	
	for _, value in List do
		local MapHydrationContentTypeToLuaResult = ProtoVariableMapperModule.mapHydrationContentTypeToLua(value.content_type)
		
		if not MapHydrationContentTypeToLuaResult then
			error(`Unsupported contentType {value.content_type}`)
		end
		local Type = value.id_binding and (value.id_binding.kind and value.id_binding.kind.type)
		local Value = value.id_binding and (value.id_binding.kind and value.id_binding.kind.value)
		local Id = nil
		
		if Type == "literal" and Value then
			Id = Value
		elseif Type == "input_path" and Value then
			local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(p1, (SplitDottedPathModule(Value)))
			
			if TryGetPathFromDataModuleResult and TryGetPathFromDataModuleResult2 ~= nil then
				Id = TryGetPathFromDataModuleResult2
			else
				error(`Unable to resolve path from inputPath: {Value} in data`)
			end
		else
			local HydrationSource = GetContentSourcesModule.getHydrationSource(MapHydrationContentTypeToLuaResult)
			
			if HydrationSource == nil then
				local NoCallback = Callback == nil
				
				if not NoCallback then
					v1 = v1 or {}
					NoCallback = v1[MapHydrationContentTypeToLuaResult]
				end
				if not NoCallback then
					v1[MapHydrationContentTypeToLuaResult] = true
					Callback(MapHydrationContentTypeToLuaResult)
				end
				t[if value.alias and value.alias ~= "" then value.alias else MapHydrationContentTypeToLuaResult] = {
					id = "",
					skipped = true,
					contentType = MapHydrationContentTypeToLuaResult
				}
				continue
			else
				local IdPath = HydrationSource.idPath
				
				if IdPath == nil then
					error(`Unable to find default for unknown contentType: {MapHydrationContentTypeToLuaResult}`)
				end
				local TryGetPathFromDataModuleResult1, TryGetPathFromDataModuleResult2_1 = TryGetPathFromDataModule(p1, IdPath)
				
				if TryGetPathFromDataModuleResult1 and TryGetPathFromDataModuleResult2_1 ~= nil then
					Id = TryGetPathFromDataModuleResult2_1
				else
					error(`Unable to resolve default path: {table.concat(IdPath, ",")} in data for contentType {MapHydrationContentTypeToLuaResult}`)
				end
			end
		end
		t[if value.alias and value.alias ~= "" then value.alias else MapHydrationContentTypeToLuaResult] = {
			contentType = MapHydrationContentTypeToLuaResult,
			id = Id,
			fetchIfMissing = value.client_fetch
		}
	end
	return t
end