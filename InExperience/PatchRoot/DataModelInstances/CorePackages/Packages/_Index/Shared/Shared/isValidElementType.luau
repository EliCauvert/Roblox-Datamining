-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactSymbolsModule = require(script.Parent.ReactSymbols)
local ReactContextType = ReactSymbolsModule.REACT_CONTEXT_TYPE
local ReactForwardRefType = ReactSymbolsModule.REACT_FORWARD_REF_TYPE
local ReactFragmentType = ReactSymbolsModule.REACT_FRAGMENT_TYPE
local ReactProfilerType = ReactSymbolsModule.REACT_PROFILER_TYPE
local ReactProviderType = ReactSymbolsModule.REACT_PROVIDER_TYPE
local ReactDebugTracingModeType = ReactSymbolsModule.REACT_DEBUG_TRACING_MODE_TYPE
local ReactStrictModeType = ReactSymbolsModule.REACT_STRICT_MODE_TYPE
local ReactSuspenseType = ReactSymbolsModule.REACT_SUSPENSE_TYPE
local ReactMemoType = ReactSymbolsModule.REACT_MEMO_TYPE
local ReactLazyType = ReactSymbolsModule.REACT_LAZY_TYPE
local ReactFundamentalType = ReactSymbolsModule.REACT_FUNDAMENTAL_TYPE
local ReactBlockType = ReactSymbolsModule.REACT_BLOCK_TYPE
local ReactServerBlockType = ReactSymbolsModule.REACT_SERVER_BLOCK_TYPE
local ReactLegacyHiddenType = ReactSymbolsModule.REACT_LEGACY_HIDDEN_TYPE

return function(Entry): boolean
	-- upvalues: ReactFragmentType (copy), ReactProfilerType (copy), ReactDebugTracingModeType (copy), ReactStrictModeType (copy), ReactSuspenseType (copy), ReactLegacyHiddenType (copy), ReactLazyType (copy), ReactMemoType (copy), ReactProviderType (copy), ReactContextType (copy), ReactForwardRefType (copy), ReactFundamentalType (copy), ReactBlockType (copy), ReactServerBlockType (copy)
	local ValueType = typeof(Entry)
	
	if ValueType == "string" or ValueType == "function" then
		return true
	elseif Entry == ReactFragmentType or Entry == ReactProfilerType or Entry == ReactDebugTracingModeType or Entry == ReactStrictModeType or Entry == ReactSuspenseType or Entry == ReactLegacyHiddenType then
		return true
	elseif ValueType == "table" then
		if Entry.isReactComponent then
			return true
		elseif Entry["$$typeof"] == ReactLazyType or Entry["$$typeof"] == ReactMemoType or Entry["$$typeof"] == ReactProviderType or Entry["$$typeof"] == ReactContextType or Entry["$$typeof"] == ReactForwardRefType or Entry["$$typeof"] == ReactFundamentalType or Entry["$$typeof"] == ReactBlockType or Entry[1] == ReactServerBlockType then
			return true
		end
	end
	return false
end