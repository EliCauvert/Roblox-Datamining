-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local ReactUtilsModule = require(Songbird.Parent.ReactUtils)
local ReactModule = require(Songbird.Parent.React)
local _ = require(Songbird.types)
local GetAudioMetadataAsyncModule = require(Songbird.Requests.getAudioMetadataAsync)
local UseAsyncFunction = ReactUtilsModule.useAsync
local UseStateFunction = ReactModule.useState
local UseEffectFunction = ReactModule.useEffect
local UseCallbackFunction = ReactModule.useCallback

return function(p1)
	-- upvalues: UseStateFunction (copy), UseAsyncFunction (copy), GetAudioMetadataAsyncModule (copy), UseCallbackFunction (copy), UseEffectFunction (copy)
	local UseStateResult, UseStateResult2 = UseStateFunction({})
	local UseAsyncResult = UseAsyncFunction(function()
		-- upvalues: p1 (copy), GetAudioMetadataAsyncModule (upval)
		if #p1 > 0 then
			return GetAudioMetadataAsyncModule(p1)
		else
			return {}
		end
	end, { table.unpack(p1) })
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseStateResult (copy)
		return UseStateResult
	end, { UseStateResult })
	local UseCallbackResult1 = UseCallbackFunction(function(p2)
		-- upvalues: UseStateResult (copy)
		return UseStateResult[tostring(p2)]
	end, { UseStateResult })
	UseEffectFunction(function()
		-- upvalues: UseAsyncResult (copy), UseStateResult2 (copy)
		if UseAsyncResult.status == "ok" and #UseAsyncResult.value > 0 then
			UseStateResult2(function(Tbl)
				-- upvalues: UseAsyncResult (upval)
				local Copy = table.clone(Tbl)
				
				for _, Value in UseAsyncResult.value do
					Copy[Value.AssetId] = Value
				end
				return Copy
			end)
		end
	end, { UseAsyncResult })
	
	return {
		getAll = UseCallbackResult,
		getByAssetId = UseCallbackResult1
	}
end