local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)
local v1 = nil

local function _()
	-- upvalues: v1 (ref), ReactModule (copy)
	if v1 == nil then
		local config = {
			Context = ReactModule.createContext(nil),
			DataContext = ReactModule.createContext(nil)
		}
		v1 = config
		
		return config
	else
		return v1
	end
end

local function UnmountEnd(p1)
	-- upvalues: ReactModule (copy)
	local Store = p1.store
	ReactModule.useLayoutEffect(function()
		-- upvalues: Store (copy)
		return function()
			-- upvalues: Store (upval)
			Store.unmountingProviders -= 1
		end
	end, { Store })
	
	return nil
end

local _ = function(Text: string): string
	return (string.gsub(string.gsub(Text, "%%", "%%25"), "/", "%%2F"))
end

return (setmetatable({
	ROOT_NAME = "KeptItemStateRoot",
	Provider = function(p1)
		-- upvalues: ReactModule (copy), v1 (ref), UnmountEnd (copy)
		local Value = p1.value
		ReactModule.useLayoutEffect(function()
			-- upvalues: Value (copy)
			Value.tracksContentUnmount = true
			
			return function()
				-- upvalues: Value (upval)
				Value.unmountingProviders += 1
			end
		end, { Value })
		local CreateElementFunction = ReactModule.createElement
		local v2 = nil
		
		if v1 == nil then
			local config = {
				Context = ReactModule.createContext(nil),
				DataContext = ReactModule.createContext(nil)
			}
			v1 = config
			v2 = config
		else
			v2 = v1
		end
		return CreateElementFunction(v2.Context.Provider, { value = Value }, {
			ReactModule.createElement(ReactModule.Fragment, { key = "KeptContent" }, p1.children),
			ReactModule.createElement(UnmountEnd, { key = "KeptContentUnmountEnd", store = Value })
		})
	end,
	isRecycleUnmount = function(Store): boolean
		return not Store.disposed and (not Store.tracksContentUnmount or Store.unmountingProviders > 0)
	end,
	getItemPath = function(p1): string?
		local List = {}
		local v2 = p1
		while true do
			table.insert(List, (string.gsub(string.gsub(v2.Name, "%%", "%%25"), "/", "%%2F")))
			local Parent = v2.Parent
			if Parent == nil then
				return nil
			elseif Parent.Name ~= "KeptItemStateRoot" then
				v2 = Parent
			else
				local CountList = #List
				
				for i = 1, CountList // 2 do
					local NewCountList = CountList - i + 1
					local Entry = List[i]
					List[i] = List[CountList - i + 1]
					List[NewCountList] = Entry
				end
				return table.concat(List, "/")
			end
		end
	end,
	createStore = function()
		return {
			disposed = false,
			tracksContentUnmount = false,
			unmountingProviders = 0,
			slots = {},
			disposers = {}
		}
	end,
	dispose = function(Store)
		if Store.disposed then return end
		Store.disposed = true
		Store.disposers = {}
		
		for i, disposer in Store.disposers do
			xpcall(disposer, function(Err)
				-- upvalues: i (copy)
				warn(debug.traceback(`KeptItemState: disposing {i} failed: {Err}`, 2))
			end)
		end
		Store.slots = {}
	end,
	getSlot = function(Store, p2, Callback)
		local Slot = Store.slots[p2]
		
		if Slot == nil then
			Slot = { current = Callback() }
			
			if not Store.disposed then
				Store.slots[p2] = Slot
			end
		end
		return Slot
	end,
	setDisposer = function(Store, p2, p3): boolean
		if Store.disposed then
			return false
		else
			Store.disposers[p2] = p3
			
			return true
		end
	end,
	clearDisposer = function(p2, p3, Disposer)
		if p2.disposers[p3] == Disposer then
			p2.disposers[p3] = nil
		end
	end
}, {
	__index = function(_, p2)
		-- upvalues: v1 (ref), ReactModule (copy)
		if p2 == "Context" then
			local v3 = nil
			if v1 == nil then
				local config = {
					Context = ReactModule.createContext(nil),
					DataContext = ReactModule.createContext(nil)
				}
				v1 = config
				v3 = config
			else
				v3 = v1
			end
			return v3.Context
		else
			if p2 ~= "DataContext" then
				return nil
			end
			local v4 = nil
			if v1 == nil then
				local config = {
					Context = ReactModule.createContext(nil),
					DataContext = ReactModule.createContext(nil)
				}
				v1 = config
				v4 = config
			else
				v4 = v1
			end
			return v4.DataContext
		end
	end
}))