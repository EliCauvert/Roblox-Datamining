-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)
local LoaderContextModule = require(script.Parent.LoaderContext)

local function isLoadDescriptor(p1): boolean --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return typeof(p1) == "table" and p1["$load"] ~= nil
end

local function cacheKey(Load, Params): string
	if not Params then
		return Load .. "::{}"
	end
	local List = {}
	
	for Param in pairs(Params) do
		table.insert(List, Param)
	end
	table.sort(List)
	local List1 = {}
	
	for _, Value in ipairs(List) do
		table.insert(List1, Value .. "=" .. Params[Value])
	end
	return Load .. "::" .. table.concat(List1, ",")
end

local function useLoader(Data)
	-- upvalues: LoaderContextModule (copy), ReactModule (copy), cacheKey (copy), isLoadDescriptor (copy)
	local UseLoaderContextResult = LoaderContextModule.useLoaderContext()
	local RegistryRef = UseLoaderContextResult.registryRef
	local CacheRef = UseLoaderContextResult.cacheRef
	local IsLoadDescriptor: boolean = isLoadDescriptor(Data)
	local Load = if IsLoadDescriptor then Data["$load"] else nil
	local Params = if IsLoadDescriptor then Data.params else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(if IsLoadDescriptor then { data = nil, loading = true, error = nil } else { loading = false, error = nil, data = Data })
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	ReactModule.useEffect(function()
		-- upvalues: IsLoadDescriptor (copy), UseStateResult2 (copy), Data (copy), RegistryRef (copy), Load (copy), cacheKey (upval), Params (copy), CacheRef (copy)
		if not IsLoadDescriptor then
			UseStateResult2({ loading = false, error = nil, data = Data })
			
			return
		end
		local CurrentEntry = RegistryRef.current[Load]
		
		if not CurrentEntry then
			UseStateResult2({
				data = nil,
				loading = false,
				error = string.format("Loader \"%s\" not found in registry", Load)
			})
			
			return
		end
		local CacheKeyResult = cacheKey(Load, Params)
		local CurrentEntry1 = CacheRef.current[CacheKeyResult]
		
		if CurrentEntry1 then
			UseStateResult2({ loading = false, error = nil, data = CurrentEntry1 })
			
			return
		end
		local Flag = false
		UseStateResult2({ data = nil, loading = true, error = nil })
		CurrentEntry.fetch(Params or {}):andThen(function(Result)
			-- upvalues: Flag (ref), CacheRef (upval), CacheKeyResult (copy), UseStateResult2 (upval)
			if not Flag then
				CacheRef.current[CacheKeyResult] = Result
				UseStateResult2({ loading = false, error = nil, data = Result })
			end
		end):catch(function(Err)
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if not Flag then
				UseStateResult2({ data = nil, loading = false, error = tostring(Err) })
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { Params, Data, UseStateResult1, IsLoadDescriptor })
	
	return {
		data = UseStateResult.data,
		loading = UseStateResult.loading,
		error = UseStateResult.error,
		retry = ReactModule.useCallback(function()
			-- upvalues: IsLoadDescriptor (copy), CacheRef (copy), cacheKey (upval), Load (copy), Params (copy), UseStateResult2_1 (copy)
			if IsLoadDescriptor then
				CacheRef.current[cacheKey(Load, Params)] = nil
				UseStateResult2_1(function(A: number): number
					return A + 1
				end)
			end
		end, { Data, Params, IsLoadDescriptor })
	}
end

return {
	useLoader = useLoader,
	useListLoader = function(p1)
		-- upvalues: useLoader (copy)
		local UseLoaderResult = useLoader(p1)
		
		return {
			data = UseLoaderResult.data,
			loading = UseLoaderResult.loading,
			error = UseLoaderResult.error,
			retry = UseLoaderResult.retry
		}
	end,
	useGroupedListLoader = function(p1)
		-- upvalues: useLoader (copy)
		local UseLoaderResult = useLoader(p1)
		
		return {
			data = UseLoaderResult.data,
			loading = UseLoaderResult.loading,
			error = UseLoaderResult.error,
			retry = UseLoaderResult.retry
		}
	end
}