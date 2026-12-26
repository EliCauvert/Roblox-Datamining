-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local ReactSymbols = require(Parent.Shared).ReactSymbols
local ReactContextType = ReactSymbols.REACT_CONTEXT_TYPE
local ReactElementType = ReactSymbols.REACT_ELEMENT_TYPE
local ReactForwardRefType = ReactSymbols.REACT_FORWARD_REF_TYPE
local ReactFragmentType = ReactSymbols.REACT_FRAGMENT_TYPE
local ReactLazyType = ReactSymbols.REACT_LAZY_TYPE
local ReactMemoType = ReactSymbols.REACT_MEMO_TYPE
local ReactPortalType = ReactSymbols.REACT_PORTAL_TYPE
local ReactProfilerType = ReactSymbols.REACT_PROFILER_TYPE
local ReactProviderType = ReactSymbols.REACT_PROVIDER_TYPE
local ReactStrictModeType = ReactSymbols.REACT_STRICT_MODE_TYPE
local ReactSuspenseType = ReactSymbols.REACT_SUSPENSE_TYPE
local ReactSuspenseListType = ReactSymbols.REACT_SUSPENSE_LIST_TYPE
local IsValidElementType = require(Parent.Shared).isValidElementType
local ReactBindingType = ReactSymbols.REACT_BINDING_TYPE
local v1 = require(Parent.SafeFlags).createGetFFlag("ReactIsProtectedTypeOf", false)()

local function typeOf(p1)
	-- upvalues: v1 (copy), ReactElementType (copy), ReactFragmentType (copy), ReactProfilerType (copy), ReactStrictModeType (copy), ReactSuspenseType (copy), ReactSuspenseListType (copy), ReactContextType (copy), ReactForwardRefType (copy), ReactLazyType (copy), ReactMemoType (copy), ReactProviderType (copy), ReactPortalType (copy), ReactBindingType (copy)
	if typeof(p1) == "table" and p1 ~= nil then
		local Result = nil
		if v1 then
			local Success
			Success, Result = pcall(function()
				-- upvalues: p1 (copy)
				return p1["$$typeof"]
			end)
			
			if not Success then
				return nil
			end
		else
			Result = p1["$$typeof"]
		end
		if Result == ReactElementType then
			local Type = p1.type
			
			if Type == ReactFragmentType or Type == ReactProfilerType or Type == ReactStrictModeType or Type == ReactSuspenseType or Type == ReactSuspenseListType then
				return Type
			else
				local Typeof1 = Type and (typeof(Type) == "table" and Type["$$typeof"])
				
				return if Typeof1 == ReactContextType or Typeof1 == ReactForwardRefType or Typeof1 == ReactLazyType or Typeof1 == ReactMemoType or Typeof1 == ReactProviderType then Typeof1 else Result
			end
		elseif Result == ReactPortalType or Result == ReactBindingType then
			return Result
		end
	end
	return nil
end

local Flag = false
local Flag1 = false

return {
	typeOf = typeOf,
	ContextConsumer = ReactContextType,
	ContextProvider = ReactProviderType,
	Element = ReactElementType,
	ForwardRef = ReactForwardRefType,
	Fragment = ReactFragmentType,
	Lazy = ReactLazyType,
	Memo = ReactMemoType,
	Portal = ReactPortalType,
	Profiler = ReactProfilerType,
	StrictMode = ReactStrictModeType,
	Suspense = ReactSuspenseType,
	Binding = ReactSymbols.REACT_BINDING_TYPE,
	isValidElementType = IsValidElementType,
	isAsyncMode = function(_): boolean
		-- upvalues: ReactGlobalsModule (copy), Flag (ref), Console (copy)
		if ReactGlobalsModule.__DEV__ and not Flag then
			Flag = true
			Console.warn("The ReactIs.isAsyncMode() alias has been deprecated, and will be removed in React 18+.")
		end
		return false
	end,
	isConcurrentMode = function(_): boolean
		-- upvalues: ReactGlobalsModule (copy), Flag1 (ref), Console (copy)
		if ReactGlobalsModule.__DEV__ and not Flag1 then
			Flag1 = true
			Console.warn("The ReactIs.isConcurrentMode() alias has been deprecated, and will be removed in React 18+.")
		end
		return false
	end,
	isContextConsumer = function(p1): boolean
		-- upvalues: typeOf (copy), ReactContextType (copy)
		return typeOf(p1) == ReactContextType
	end,
	isContextProvider = function(p1): boolean
		-- upvalues: typeOf (copy), ReactProviderType (copy)
		return typeOf(p1) == ReactProviderType
	end,
	isElement = function(p1): boolean
		-- upvalues: ReactElementType (copy)
		return typeof(p1) == "table" and (p1 ~= nil and p1["$$typeof"] == ReactElementType)
	end,
	isForwardRef = function(p1): boolean
		-- upvalues: typeOf (copy), ReactForwardRefType (copy)
		return typeOf(p1) == ReactForwardRefType
	end,
	isFragment = function(p1): boolean
		-- upvalues: typeOf (copy), ReactFragmentType (copy)
		return typeOf(p1) == ReactFragmentType
	end,
	isLazy = function(p1): boolean
		-- upvalues: typeOf (copy), ReactLazyType (copy)
		return typeOf(p1) == ReactLazyType
	end,
	isMemo = function(p1): boolean
		-- upvalues: typeOf (copy), ReactMemoType (copy)
		return typeOf(p1) == ReactMemoType
	end,
	isPortal = function(p1): boolean
		-- upvalues: typeOf (copy), ReactPortalType (copy)
		return typeOf(p1) == ReactPortalType
	end,
	isProfiler = function(p1): boolean
		-- upvalues: typeOf (copy), ReactProfilerType (copy)
		return typeOf(p1) == ReactProfilerType
	end,
	isStrictMode = function(p1): boolean
		-- upvalues: typeOf (copy), ReactStrictModeType (copy)
		return typeOf(p1) == ReactStrictModeType
	end,
	isSuspense = function(p1): boolean
		-- upvalues: typeOf (copy), ReactSuspenseType (copy)
		return typeOf(p1) == ReactSuspenseType
	end,
	isBinding = function(p1): boolean
		-- upvalues: typeOf (copy), ReactBindingType (copy)
		return typeOf(p1) == ReactBindingType
	end
}