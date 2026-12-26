-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local _ = require(script.Parent.ReactInternalTypes)
local ReactCurrentFiberModule = require(script.Parent.ReactCurrentFiber)
local ResetCurrentFiberFunction = ReactCurrentFiberModule.resetCurrentFiber
local SetCurrentFiberFunction = ReactCurrentFiberModule.setCurrentFiber
local GetComponentNameFunction = require(Parent.Shared).getComponentName
local StrictMode = require(script.Parent.ReactTypeOfMode).StrictMode
local Module = {
	recordUnsafeLifecycleWarnings = function(_, _) end,
	flushPendingUnsafeLifecycleWarnings = function() end,
	recordLegacyContextWarning = function(_, _) end,
	flushLegacyContextWarning = function() end,
	discardPendingWarnings = function() end
}

if ReactGlobalsModule.__DEV__ then
	local function _(Return)
		-- upvalues: StrictMode (copy)
		local v1 = nil
		local Return1 = Return
		while Return1 ~= nil do
			if bit32.band(Return1.mode, StrictMode) ~= 0 then
				v1 = Return1
			end
			Return1 = Return1.return_
		end
		return v1
	end
	
	local function v7(List): string
		local List1 = {}
		
		for i, _ in List do
			table.insert(List1, i)
		end
		table.sort(List1)
		
		return table.concat(List1, ", ")
	end
	
	local Tbl = {}
	local Tbl1 = {}
	local Tbl2 = {}
	local Tbl3 = {}
	local Tbl4 = {}
	local Tbl5 = {}
	local T = {}
	
	function Module.recordUnsafeLifecycleWarnings(p1, p2)
		-- upvalues: T (copy), Tbl (copy), StrictMode (copy), Tbl1 (copy), Tbl2 (copy), Tbl3 (copy), Tbl4 (copy), Tbl5 (copy)
		if T[p1.type] then return end
		if typeof(p2.componentWillMount) == "function" then
			table.insert(Tbl, p1)
		end
		if bit32.band(p1.mode, StrictMode) ~= 0 and typeof(p2.UNSAFE_componentWillMount) == "function" then
			table.insert(Tbl1, p1)
		end
		if typeof(p2.componentWillReceiveProps) == "function" then
			table.insert(Tbl2, p1)
		end
		if bit32.band(p1.mode, StrictMode) ~= 0 and typeof(p2.UNSAFE_componentWillReceiveProps) == "function" then
			table.insert(Tbl3, p1)
		end
		if typeof(p2.componentWillUpdate) == "function" then
			table.insert(Tbl4, p1)
		end
		if bit32.band(p1.mode, StrictMode) ~= 0 and typeof(p2.UNSAFE_componentWillUpdate) == "function" then
			table.insert(Tbl5, p1)
		end
	end
	
	function Module.flushPendingUnsafeLifecycleWarnings()
		-- upvalues: Tbl (copy), GetComponentNameFunction (copy), T (copy), Tbl1 (copy), Tbl2 (copy), Tbl3 (copy), Tbl4 (copy), Tbl5 (copy), v7 (copy), Console (copy)
		local T1 = {}
		
		if #Tbl > 0 then
			for _, Value in Tbl do
				T1[GetComponentNameFunction(Value.type) or "Component"] = true
				T[Value.type] = true
			end
			table.clear(Tbl)
		end
		local T2 = {}
		
		if #Tbl1 > 0 then
			for _, Value1 in Tbl1 do
				T2[GetComponentNameFunction(Value1.type) or "Component"] = true
				T[Value1.type] = true
			end
			table.clear(Tbl1)
		end
		local T3 = {}
		
		if #Tbl2 > 0 then
			for _, Value2 in Tbl2 do
				T3[GetComponentNameFunction(Value2.type) or "Component"] = true
				T[Value2.type] = true
			end
			table.clear(Tbl2)
		end
		local T4 = {}
		
		if #Tbl3 > 0 then
			for _, Value3 in Tbl3 do
				T4[GetComponentNameFunction(Value3.type) or "Component"] = true
				T[Value3.type] = true
			end
			table.clear(Tbl3)
		end
		local T5 = {}
		
		if #Tbl4 > 0 then
			for _, Value4 in Tbl4 do
				T5[GetComponentNameFunction(Value4.type) or "Component"] = true
				T[Value4.type] = true
			end
			table.clear(Tbl4)
		end
		local T6 = {}
		
		if #Tbl5 > 0 then
			for _, Value5 in Tbl5 do
				T6[GetComponentNameFunction(Value5.type) or "Component"] = true
				T[Value5.type] = true
			end
			table.clear(Tbl5)
		end
		if next(T2) ~= nil then
			Console.error("Using UNSAFE_componentWillMount in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n\nPlease update the following components: %s", (v7(T2)))
		end
		if next(T4) ~= nil then
			Console.error("Using UNSAFE_componentWillReceiveProps in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n\nPlease update the following components: %s", (v7(T4)))
		end
		if next(T6) ~= nil then
			Console.error("Using UNSAFE_componentWillUpdate in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n\nPlease update the following components: %s", (v7(T6)))
		end
		if next(T1) ~= nil then
			Console.warn("componentWillMount has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n* Rename componentWillMount to UNSAFE_componentWillMount to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (v7(T1)))
		end
		if next(T3) ~= nil then
			Console.warn("componentWillReceiveProps has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n* Rename componentWillReceiveProps to UNSAFE_componentWillReceiveProps to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (v7(T3)))
		end
		if next(T5) ~= nil then
			Console.warn("componentWillUpdate has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* Rename componentWillUpdate to UNSAFE_componentWillUpdate to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (v7(T5)))
		end
	end
	
	local Tbl6 = {}
	local T1 = {}
	
	function Module.recordLegacyContextWarning(Return, p1)
		-- upvalues: StrictMode (copy), Console (copy), T1 (copy), Tbl6 (copy)
		local v2 = nil
		local Return1 = Return
		while Return1 ~= nil do
			if bit32.band(Return1.mode, StrictMode) ~= 0 then
				v2 = Return1
			end
			Return1 = Return1.return_
		end
		if v2 == nil then
			Console.error("Expected to find a StrictMode component in a strict mode tree. This error is likely caused by a bug in React. Please file an issue.")
			
			return
		end
		if T1[Return.type] then return end
		local Entry = Tbl6[v2]
		
		if typeof(Return.type) ~= "function" and (Return.type.contextTypes ~= nil or Return.type.childContextTypes ~= nil or p1 ~= nil and typeof(p1.getChildContext) == "function") then
			if Entry == nil then
				Entry = {}
				Tbl6[v2] = Entry
			end
			table.insert(Entry, Return)
		end
	end
	
	function Module.flushLegacyContextWarning()
		-- upvalues: Tbl6 (copy), GetComponentNameFunction (copy), T1 (copy), v7 (copy), SetCurrentFiberFunction (copy), Console (copy), ResetCurrentFiberFunction (copy)
		for _, Value in Tbl6 do
			if #Value == 0 then break end
			local Entry = Value[1]
			local T = {}
			
			for _, Value1 in Value do
				T[GetComponentNameFunction(Value1.type) or "Component"] = true
				T1[Value1.type] = true
			end
			local v3 = v7(T)
			local Success, Result = pcall(function()
				-- upvalues: SetCurrentFiberFunction (upval), Entry (copy), Console (upval), v3 (copy)
				SetCurrentFiberFunction(Entry)
				Console.error("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: %s\n\nLearn more about this warning here: https://reactjs.org/link/legacy-context", v3)
			end)
			ResetCurrentFiberFunction()
			
			if not Success then
				error(Result)
			end
		end
	end
	
	function Module.discardPendingWarnings()
		-- upvalues: Tbl (copy), Tbl1 (copy), Tbl2 (copy), Tbl3 (copy), Tbl4 (copy), Tbl5 (copy), Tbl6 (copy)
		table.clear(Tbl)
		table.clear(Tbl1)
		table.clear(Tbl2)
		table.clear(Tbl3)
		table.clear(Tbl4)
		table.clear(Tbl5)
		table.clear(Tbl6)
	end
end
return Module