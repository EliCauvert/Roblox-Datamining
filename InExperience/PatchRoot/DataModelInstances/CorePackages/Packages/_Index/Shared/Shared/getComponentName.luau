-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local ReactGlobalsModule = require(script.Parent.Parent.ReactGlobals)
local ConsoleModule = require(script.Parent.console)
local ReactSymbolsModule = require(script.Parent.ReactSymbols)
local ReactContextType = ReactSymbolsModule.REACT_CONTEXT_TYPE
local ReactForwardRefType = ReactSymbolsModule.REACT_FORWARD_REF_TYPE
local ReactFragmentType = ReactSymbolsModule.REACT_FRAGMENT_TYPE
local ReactPortalType = ReactSymbolsModule.REACT_PORTAL_TYPE
local ReactMemoType = ReactSymbolsModule.REACT_MEMO_TYPE
local ReactProfilerType = ReactSymbolsModule.REACT_PROFILER_TYPE
local ReactProviderType = ReactSymbolsModule.REACT_PROVIDER_TYPE
local ReactStrictModeType = ReactSymbolsModule.REACT_STRICT_MODE_TYPE
local ReactSuspenseType = ReactSymbolsModule.REACT_SUSPENSE_TYPE
local ReactSuspenseListType = ReactSymbolsModule.REACT_SUSPENSE_LIST_TYPE
local ReactLazyType = ReactSymbolsModule.REACT_LAZY_TYPE
local ReactBlockType = ReactSymbolsModule.REACT_BLOCK_TYPE
local _ = require(script.Parent.ReactTypes)
local DescribeError = require(script.Parent["ErrorHandling.roblox"]).describeError

local function getWrappedName(ReactFragmentType, Render, Str) --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
	local DisplayName = if typeof(Render) == "table" then Render.displayName or (Render.name or "") else "<function>"
	
	return ReactFragmentType.displayName or (if DisplayName == "" then Str else string.format("%s(%s)", Str, DisplayName) or Str)
end

local function getContextName(Context) --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
	return Context.displayName or "Context"
end

local function getComponentName(Render)
	-- upvalues: ReactGlobalsModule (copy), ConsoleModule (copy), ReactFragmentType (copy), ReactPortalType (copy), ReactProfilerType (copy), ReactStrictModeType (copy), ReactSuspenseType (copy), ReactSuspenseListType (copy), ReactContextType (copy), ReactProviderType (copy), ReactForwardRefType (copy), ReactMemoType (copy), getComponentName (copy), ReactBlockType (copy), ReactLazyType (copy), DescribeError (copy), getWrappedName (copy), getContextName (copy)
	if Render == nil then
		return nil
	end
	local ValueType = typeof(Render)
	
	if ReactGlobalsModule.__DEV__ and ValueType == "table" and typeof(Render.tag) == "number" then
		ConsoleModule.warn("Received an unexpected object in getComponentName(). This is likely a bug in React. Please file an issue.")
	end
	if ValueType == "function" then
		local DebugInfo: string = debug.info(Render, "n")
		
		if DebugInfo and string.len(DebugInfo) > 0 then
			return DebugInfo
		else
			local DebugInfo1, DebugInfo2 = debug.info(Render, "sl")
			
			return string.format("%s:%d", DebugInfo1, DebugInfo2)
		end
	else
		if ValueType == "string" then
			return Render
		end
		if Render == ReactFragmentType then
			return "Fragment"
		end
		if Render == ReactPortalType then
			return "Portal"
		end
		if Render == ReactProfilerType then
			return "Profiler"
		end
		if Render == ReactStrictModeType then
			return "StrictMode"
		end
		if Render == ReactSuspenseType then
			return "Suspense"
		end
		if Render == ReactSuspenseListType then
			return "SuspenseList"
		end
		if ValueType == "table" then
			local Typeof1 = Render["$$typeof"]
			
			if Typeof1 == ReactContextType then
				return getContextName(Render) .. ".Consumer"
			end
			if Typeof1 == ReactProviderType then
				return getContextName(Render._context) .. ".Provider"
			end
			if Typeof1 == ReactForwardRefType then
				local Render1 = Render.render
				
				return getWrappedName(Render, Render1, "ForwardRef")
			end
			if Typeof1 == ReactMemoType then
				return getComponentName(Render.type)
			end
			if Typeof1 == ReactBlockType then
				return getComponentName(Render._render)
			end
			if Typeof1 == ReactLazyType then
				local Success, Result = xpcall(Render._init, DescribeError, Render._payload)
				
				if Success then
					return getComponentName(Result)
				else
					return nil
				end
			else
				if Render.displayName then
					return Render.displayName
				end
				if Render.name then
					return Render.name
				end
				local Meta = getmetatable(Render)
				
				if Meta and rawget(Meta, "__tostring") then
					return (tostring(Render))
				end
			end
		end
		return nil
	end
end

return getComponentName