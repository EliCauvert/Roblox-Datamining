-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.ServiceContractsProto)
local TryGetPathFromDataModule = require(SduiCoreSystem.ClientBinding.tryGetPathFromData)
local SplitDottedPathModule = require(SduiCoreSystem.ClientBinding.splitDottedPath)
local _ = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local ProtoVariableMapperModule = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local DefaultHydrationIdPathsModule = require(SduiCoreSystem.ClientBinding.defaultHydrationIdPaths)

return function(p1, List)
	-- upvalues: ProtoVariableMapperModule (copy), SplitDottedPathModule (copy), TryGetPathFromDataModule (copy), DefaultHydrationIdPathsModule (copy)
	local T = {}
	
	for _, Value in List do
		local MapHydrationContentTypeToLuaResult = ProtoVariableMapperModule.mapHydrationContentTypeToLua(Value.content_type)
		
		if not MapHydrationContentTypeToLuaResult then
			error(`Unsupported contentType {Value.content_type}`)
		end
		local Type = Value.id_binding and (Value.id_binding.kind and Value.id_binding.kind.type)
		local Value1 = Value.id_binding and (Value.id_binding.kind and Value.id_binding.kind.value)
		local Id = nil
		
		if Type == "literal" and Value1 then
			Id = Value1
		elseif Type == "input_path" and Value1 then
			local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(p1, (SplitDottedPathModule(Value1)))
			
			if TryGetPathFromDataModuleResult and TryGetPathFromDataModuleResult2 ~= nil then
				Id = TryGetPathFromDataModuleResult2
			else
				error(`Unable to resolve path from inputPath: {Value1} in data`)
			end
		else
			local DefaultHydrationIdPathsModuleEntry = DefaultHydrationIdPathsModule[MapHydrationContentTypeToLuaResult]
			
			if DefaultHydrationIdPathsModuleEntry then
				local TryGetPathFromDataModuleResult1, TryGetPathFromDataModuleResult2_1 = TryGetPathFromDataModule(p1, DefaultHydrationIdPathsModuleEntry)
				
				if TryGetPathFromDataModuleResult1 and TryGetPathFromDataModuleResult2_1 ~= nil then
					Id = TryGetPathFromDataModuleResult2_1
				else
					error(`Unable to resolve default path: {table.concat(DefaultHydrationIdPathsModuleEntry, ",")} in data for contentType {MapHydrationContentTypeToLuaResult}`)
				end
			else
				error(`Unable to find default for unknown contentType: {MapHydrationContentTypeToLuaResult}`)
			end
		end
		T[if Value.alias and Value.alias ~= "" then Value.alias else MapHydrationContentTypeToLuaResult] = {
			contentType = MapHydrationContentTypeToLuaResult,
			id = Id,
			fetchIfMissing = Value.client_fetch
		}
	end
	return T
end