local t = {}
local List = {}
local Tbl = {}

local function _(p1): string
	return `"{p0}"`
end

local function declareEntry(Key, Callback, p1)
	-- upvalues: List (copy), t (copy), Tbl (copy)
	local IsDispose: boolean = p1 ~= nil and p1.dispose == true
	local v1 = nil
	local Flag = false
	local Flag1 = false
	local v2 = nil
	
	local function _(p2, p3)
		-- upvalues: v1 (ref), Flag (ref), Flag1 (ref), List (upval), v2 (ref)
		v1 = p2
		Flag = true
		Flag1 = p3
		table.insert(List, v2)
	end
	
	local function get()
		-- upvalues: Flag (ref), Callback (copy), v1 (ref), Flag1 (ref), List (upval), v2 (ref)
		if not Flag then
			v1 = Callback()
			Flag = true
			Flag1 = true
			table.insert(List, v2)
		end
		return v1
	end
	
	local function peek()
		-- upvalues: Flag (ref), v1 (ref)
		return if Flag then v1 else nil
	end
	
	local function provide(p2)
		-- upvalues: Flag (ref), Key (copy), v1 (ref), Flag1 (ref), List (upval), v2 (ref)
		if Flag then
			error(`HostScope: {`"{Key}"`} is already in use; provide its value before the first get()`, 2)
		end
		v1 = p2
		Flag = true
		Flag1 = false
		table.insert(List, v2)
	end
	
	v2 = {
		drop = function(Callback: (any, any) -> ())
			-- upvalues: v1 (ref), Flag (ref), Flag1 (ref), IsDispose (copy), Key (copy)
			local v3 = v1
			local IsDispose1 = Flag and (Flag1 and IsDispose)
			v1 = nil
			Flag = false
			Flag1 = false
			
			if IsDispose1 then
				local Success, Result = pcall(v3.dispose)
				
				if not Success then
					Callback(Result, Key)
				end
			end
		end,
		isKept = p1 ~= nil and p1.keepOnHostChange == true,
		provideStored = function(p2)
			-- upvalues: Flag (ref), Key (copy), v1 (ref), Flag1 (ref), List (upval), v2 (ref)
			if Flag then
				error(`HostScope: {`"{Key}"`} is already in use; provide its value before the first get()`, 2)
			end
			v1 = p2
			Flag = true
			Flag1 = false
			table.insert(List, v2)
		end
	}
	t[Key] = v2
	local Entry = Tbl[Key]
	
	if Entry ~= nil then
		Tbl[Key] = nil
		
		if Flag then
			error(`HostScope: {`"{Key}"`} is already in use; provide its value before the first get()`, 2)
		end
		v1 = Entry
		Flag = true
		Flag1 = false
		table.insert(List, v2)
	end
	return table.freeze({ name = Key, get = get, peek = peek, provide = provide })
end

return table.freeze({
	declare = function(Key, p1, p2)
		-- upvalues: t (copy), declareEntry (copy)
		if t[Key] ~= nil then
			error(`HostScope.declare: "{Key}" is already declared; each declaration needs its own name`, 2)
		end
		return declareEntry(Key, p1, p2)
	end,
	provideByName = function(Key, p1)
		-- upvalues: t (copy), Tbl (copy)
		local Entry = t[Key]
		
		if Entry ~= nil then
			Entry.provideStored(p1)
			
			return
		end
		if Tbl[Key] ~= nil then
			error(`HostScope: "{Key}" is already provided`, 2)
		end
		Tbl[Key] = p1
	end,
	disposeAll = function(p1, p2)
		-- upvalues: List (copy), Tbl (copy)
		local IsIncludeKept: boolean = p2 ~= nil and p2.includeKept == true
		local List1 = {}
		while #List > 0 do
			local Removed = table.remove(List)
			
			if Removed.isKept and not IsIncludeKept then
				table.insert(List1, 1, Removed)
			else
				Removed.drop(p1)
			end
		end
		for _, value in List1 do
			table.insert(List, value)
		end
		table.clear(Tbl)
	end
})