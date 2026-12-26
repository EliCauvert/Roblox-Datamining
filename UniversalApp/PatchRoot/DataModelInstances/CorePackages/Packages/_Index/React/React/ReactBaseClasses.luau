-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Object = require(Parent.LuauPolyfill).Object
local Console = require(Parent.Shared).console
local EnableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims
local ReactNoopUpdateQueueModule = require(script.Parent.ReactNoopUpdateQueue)
local T = {}
local Dev = ReactGlobalsModule.__DEV__
local CompatWarnings = ReactGlobalsModule.__COMPAT_WARNINGS__

if Dev then
	Object.freeze(T)
end
local UninitializedState = require(Parent.Shared).UninitializedState

local function trimPath(Text: string): string
	local Match: string? = string.match(Text, "%.%u[%.%w]-$")
	
	if Match then
		return string.gsub(Match, "^%.", "")
	else
		return Text
	end
end

local function warnAboutExistingLifecycle(ComponentName, p1, p2) --[[ Line: 66 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Console (copy)
	Console.warn("%s already defined '%s', but it also defining the deprecated Roact method '%s'. %s should only implement one of these methods, preferably using the non-deprecated name.", ComponentName, p2, p1, ComponentName)
end

local function warnAboutDeprecatedLifecycleName(ComponentName, p1, p2) --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Dev (copy), CompatWarnings (copy), Console (copy)
	if Dev and CompatWarnings then
		local DebugInfo, DebugInfo2 = debug.info(3, "sln")
		local WarnFunction: (any, any, any, any, any, any) -> () = Console.warn
		local Match: string? = string.match(DebugInfo, "%.%u[%.%w]-$")
		WarnFunction("%s is using method '%s', which is no longer supported and should be updated to '%s'\nFile: %s:%s", ComponentName, p1, p2, if Match then string.gsub(Match, "^%.", "") else DebugInfo, (tostring(DebugInfo2)))
	end
end

local Config = {
	didMount = "componentDidMount",
	shouldUpdate = "shouldComponentUpdate",
	willUpdate = "UNSAFE_componentWillUpdate",
	didUpdate = "componentDidUpdate",
	willUnmount = "componentWillUnmount"
}

local function handleNewLifecycle(p1, p2, p3)
	-- upvalues: Config (copy), Console (copy), Dev (copy), CompatWarnings (copy), warnAboutDeprecatedLifecycleName (copy), warnAboutExistingLifecycle (copy)
	if Config[p2] ~= nil then
		if p1[Config[p2]] == nil then
			if p2 == "willUpdate" and p1.componentWillUpdate then
				local ComponentName = p1.__componentName
				warnAboutExistingLifecycle(ComponentName, p2, "UNSAFE_componentWillUpdate")
			else
				local ComponentName = p1.__componentName
				local Setting = Config[p2]
				warnAboutDeprecatedLifecycleName(ComponentName, p2, Setting)
			end
		else
			local ComponentName = p1.__componentName
			warnAboutExistingLifecycle(ComponentName, p2, Config[p2])
		end
		p2 = Config[p2]
	end
	rawset(p1, p2, p3)
end

local Meta = setmetatable({ __componentName = "Component" }, {
	__newindex = handleNewLifecycle,
	__index = { isReactComponent = true },
	__tostring = function(p1)
		return p1.__componentName
	end
})
local A: number = if ReactGlobalsModule.__TESTEZ_RUNNING_TEST__ then 0 else 900
local Index = 1
local Buffer = table.create(A)

for _ = 1, A do
	table.insert(Buffer, {
		props = nil,
		context = nil,
		state = UninitializedState,
		__refs = T,
		__updater = ReactNoopUpdateQueueModule
	})
end
local function setStateInInit(p1, Callback, p2)
	-- upvalues: Dev (copy), Console (copy), EnableAllocationTrims (copy), Object (copy)
	if Dev and p2 ~= nil then
		Console.warn("Received a `callback` argument to `setState` during initialization of \"%s\". The callback behavior is not supported when using `setState` in `init`.\n\nConsider defining similar behavior in a `compontentDidMount` method instead.", p1.__componentName)
	end
	local ValueType = Callback and type(Callback)
	
	if Callback == nil or ValueType ~= "table" and ValueType ~= "function" then
		error("setState(...): takes an object of state variables to update or a function which returns an object of state variables.")
	end
	local State = p1.state
	local CallbackResult = if ValueType == "function" then Callback(State, p1.props) else Callback
	
	if EnableAllocationTrims then
		p1.state = if type(State) == "table" and getmetatable(State) == nil then Object.assign(table.clone(State), CallbackResult) else Object.assign({}, State, CallbackResult)
	else
		p1.state = Object.assign({}, State, CallbackResult)
	end
end

function Meta.extend(p1, p2: string)
	-- upvalues: CompatWarnings (copy), Console (copy), Index (ref), A (copy), Buffer (copy), UninitializedState (copy), T (copy), ReactNoopUpdateQueueModule (copy), setStateInInit (copy)
	if p2 == nil then
		if CompatWarnings then
			Console.warn("Component:extend() accepting no arguments is deprecated, and will not be supported in a future version of Roact. Please provide an explicit name.")
		end
		p2 = ""
	elseif type(p2) ~= "string" then
		error("Component class name must be a string")
	end
	local Metatable = {
		init = nil,
		__componentName = p2,
		setState = p1.setState,
		forceUpdate = p1.forceUpdate
	}
	Metatable.__index = Metatable
	
	function Metatable.__ctor(Props, Context, p3)
		-- upvalues: Index (upval), A (upval), Buffer (upval), UninitializedState (upval), T (upval), ReactNoopUpdateQueueModule (upval), Metatable (copy), setStateInInit (upval)
		local BufferEntry = nil
		if Index <= A then
			BufferEntry = Buffer[Index]
			BufferEntry.props = Props
			BufferEntry.context = Context
			Buffer[Index] = nil
			Index += 1
		else
			BufferEntry = {
				props = Props,
				context = Context,
				state = UninitializedState,
				__refs = T,
				__updater = p3 or ReactNoopUpdateQueueModule
			}
		end
		local Meta = setmetatable(BufferEntry, Metatable)
		
		if Metatable.init and type(Metatable.init) == "function" then
			Meta.setState = setStateInInit
			Metatable.init(Meta, Props, Context)
			Meta.setState = nil
		end
		return Meta
	end
	
	setmetatable(Metatable, (getmetatable(p1)))
	
	return Metatable
end

function Meta.setState(p1, Callback, p2)
	if Callback ~= nil and type(Callback) ~= "table" and type(Callback) ~= "function" then
		error("setState(...): takes an object of state variables to update or a function which returns an object of state variables.")
	end
	p1.__updater.enqueueSetState(p1, Callback, p2, "setState")
end

function Meta.forceUpdate(p1, p2)
	p1.__updater.enqueueForceUpdate(p1, p2, "forceUpdate")
end

if Dev then
	local Config1 = {
		isMounted = {
			"isMounted",
			"Instead, make sure to clean up subscriptions and pending requests in componentWillUnmount to prevent memory leaks."
		},
		replaceState = {
			"replaceState",
			"Refactor your code to use setState instead (see https://github.com/facebook/react/issues/3236)."
		}
	}
	
	local function _(Key, Entry)
		-- upvalues: Meta (copy), Console (copy)
		Meta[Key] = function()
			-- upvalues: Console (upval), Entry (copy)
			Console.warn("%s(...) is deprecated in plain JavaScript React classes. %s", Entry[1], Entry[2])
			
			return nil
		end
	end
	
	for i, _ in Config1 do
		if Config1[i] ~= nil then
			local Setting = Config1[i]
			
			Meta[i] = function()
				-- upvalues: Console (copy), Setting (copy)
				Console.warn("%s(...) is deprecated in plain JavaScript React classes. %s", Setting[1], Setting[2])
				
				return nil
			end
		end
	end
end
local PureComponent = Meta:extend("PureComponent")
PureComponent.extend = Meta.extend
setmetatable(PureComponent, {
	__newindex = handleNewLifecycle,
	__index = { isReactComponent = true, isPureReactComponent = true },
	__tostring = function(p1)
		return p1.__componentName
	end
})

return { Component = Meta, PureComponent = PureComponent }