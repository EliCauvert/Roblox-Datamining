-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent.Parent
local Object = require(Parent.LuauPolyfill).Object
local v1 = require(Parent.SafeFlags).createGetFFlag("MemoizeVirtualizedListContext")()
local ReactModule = require(Parent.React)
local UseMemoFunction = ReactModule.useMemo
local UseContextFunction = ReactModule.useContext
local Context = ReactModule.createContext(nil)
local Module = { VirtualizedListContext = Context }

if _G.__DEV__ then
	Context.displayName = "VirtualizedListContext"
end
function Module.VirtualizedListContextResetter(p1)
	-- upvalues: ReactModule (copy), Context (copy)
	return ReactModule.createElement(Context.Provider, { value = nil }, p1.children)
end

function Module.VirtualizedListContextProvider(p1)
	-- upvalues: UseMemoFunction (copy), ReactModule (copy), Context (copy)
	local Value = p1.value
	
	return ReactModule.createElement(Context.Provider, {
		value = UseMemoFunction(function()
			-- upvalues: Value (copy)
			return {
				cellKey = nil,
				getScrollMetrics = Value.getScrollMetrics,
				horizontal = Value.horizontal,
				getOutermostParentListRef = Value.getOutermostParentListRef,
				getNestedChildState = Value.getNestedChildState,
				registerAsNestedChild = Value.registerAsNestedChild,
				unregisterAsNestedChild = Value.unregisterAsNestedChild,
				debugInfo = {
					cellKey = Value.debugInfo.cellKey,
					horizontal = Value.debugInfo.horizontal,
					listKey = Value.debugInfo.listKey,
					parent = Value.debugInfo.parent
				}
			}
		end, {
			Value.getScrollMetrics, Value.horizontal, Value.getOutermostParentListRef,
			Value.getNestedChildState, Value.registerAsNestedChild,
			Value.unregisterAsNestedChild, Value.debugInfo.cellKey,
			Value.debugInfo.horizontal, Value.debugInfo.listKey, Value.debugInfo.parent
		})
	}, p1.children)
end

function Module.VirtualizedListCellContextProvider(p1)
	-- upvalues: UseContextFunction (copy), Context (copy), v1 (copy), UseMemoFunction (copy), Object (copy), ReactModule (copy)
	local CellKey = p1.cellKey
	local Children = p1.children
	local UseContextResult = UseContextFunction(Context)
	local UseMemoResult = if v1 then UseMemoFunction(function()
		-- upvalues: UseContextResult (copy), Object (upval), CellKey (copy)
		return if UseContextResult == nil then nil else Object.assign(table.clone(UseContextResult), { cellKey = CellKey })
	end, { UseContextResult, CellKey }) else nil
	
	return ReactModule.createElement(Context.Provider, {
		value = if v1 then UseMemoResult elseif UseContextResult == nil then nil else Object.assign(table.clone(UseContextResult), { cellKey = CellKey })
	}, Children)
end

return Module