local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)
local list = {
	"useRef", "useEffect", "useLayoutEffect", "useCallback", "useMemo", "useState",
	"useReducer", "useImperativeHandle", "useBinding", "useSyncExternalStore",
	"useTransition", "useDeferredValue", "useId"
}
local Count = 0
local self = setmetatable({}, { __mode = "k" })
local Tbl = {}

return function()
	-- upvalues: TypedReactModule (copy), Count (ref), Tbl (copy), list (copy), self (copy)
	local Calls = {}
	local Effects = {}
	local v1 = nil
	local Flag = false
	
	if Count == 0 then
		table.clear(Tbl)
		
		for _, value in list do
			local TypedReactModuleEntry = TypedReactModule[value]
			
			if TypedReactModuleEntry ~= nil then
				Tbl[value] = TypedReactModuleEntry
			end
		end
	end
	Count += 1
	
	for _, value1 in list do
		local TypedReactModuleEntry = TypedReactModule[value1]
		
		if TypedReactModuleEntry ~= nil then
			local function v11(...)
				-- upvalues: v1 (ref), Flag (ref), Calls (copy), value1 (copy), Effects (copy), TypedReactModuleEntry (copy)
				if v1 ~= nil and not Flag then
					Calls[v1] = (Calls[v1] or 0) + 1
					
					if value1 == "useEffect" then
						Effects[v1] = (Effects[v1] or 0) + 1
					end
				end
				return TypedReactModuleEntry(...)
			end
			
			self[v11] = true
			TypedReactModule[value1] = v11
		end
	end
	return {
		calls = Calls,
		effects = Effects,
		enter = function(p1)
			-- upvalues: v1 (ref)
			local v2 = v1
			v1 = p1
			
			return v2
		end,
		leave = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end,
		stop = function()
			-- upvalues: Flag (ref), Count (upval), Tbl (upval), self (upval), TypedReactModule (copy)
			if Flag then return end
			Flag = true
			Count -= 1
			
			if Count == 0 then
				for i, value in Tbl do
					if self[TypedReactModule[i]] then
						TypedReactModule[i] = value
					end
				end
			end
		end
	}
end