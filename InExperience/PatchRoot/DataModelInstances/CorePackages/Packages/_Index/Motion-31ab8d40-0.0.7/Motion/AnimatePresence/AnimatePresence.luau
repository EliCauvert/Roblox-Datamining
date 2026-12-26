-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local PresenceChildModule = require(script.Parent.PresenceChild)
local PresenceStateModule = require(Parent.Enums.PresenceState)

local function getCompositeKey(p1, p2)
	if typeof(p2) == "table" and p2.props and p2.props.presenceId then
		return string.format("%s:%s", p1, (tostring(p2.props.presenceId)))
	else
		return p1
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), PresenceStateModule (copy), PresenceChildModule (copy)
	local Children = p1.children
	local ChildData = if p1.childData == nil then nil else p1.childData
	local OnExitComplete = if p1.onExitComplete == nil then nil else p1.onExitComplete
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseRefResult = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: Children (copy), PresenceStateModule (upval), UseStateResult (copy), UseStateResult2 (copy), UseRefResult (copy)
		local T = {}
		
		if Children ~= nil and typeof(Children) == "table" then
			for DictionaryKey, Child in pairs(Children) do
				if typeof(Child) == "table" and Child.type ~= nil then
					T[if typeof(Child) == "table" and Child.props and Child.props.presenceId then string.format("%s:%s", DictionaryKey, (tostring(Child.props.presenceId))) else DictionaryKey] = {
						type = PresenceStateModule.Entering,
						component = Child,
						dictionaryKey = DictionaryKey
					}
				end
			end
		end
		local Flag = nil
		for i, Value in pairs(UseStateResult) do
			Flag = false
			
			if Children ~= nil and typeof(Children) == "table" then
				for i1, Child in pairs(Children) do
					if typeof(Child) == "table" and Child.type ~= nil and (if typeof(Child) == "table" and Child.props and Child.props.presenceId then string.format("%s:%s", i1, (tostring(Child.props.presenceId))) else i1) == i then
						Flag = true
						break
					end
				end
			end
			if not Flag and Value.isPresent then
				T[i] = {
					type = PresenceStateModule.Exiting,
					component = Value.component,
					dictionaryKey = Value.dictionaryKey
				}
			end
		end
		if next(T) ~= nil then
			UseStateResult2(function(Tbl)
				-- upvalues: T (copy), PresenceStateModule (upval), UseRefResult (upval)
				local Copy = table.clone(Tbl)
				
				for i, Value in pairs(T) do
					if Value.type == PresenceStateModule.Entering then
						Copy[i] = {
							isPresent = true,
							safeToRemove = false,
							component = Value.component,
							dictionaryKey = Value.dictionaryKey
						}
					elseif Value.type == PresenceStateModule.Exiting and Copy[i] and Copy[i].isPresent then
						Copy[i] = {
							isPresent = false,
							safeToRemove = false,
							component = Value.component,
							dictionaryKey = Value.dictionaryKey
						}
						UseRefResult.current[i] = true
					end
				end
				return Copy
			end)
		end
	end, { Children })
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		if UseRefResult.current[p2] then
			UseRefResult.current[p2] = nil
			UseStateResult2(function(Tbl)
				-- upvalues: p2 (copy)
				local Copy = table.clone(Tbl)
				
				if Copy[p2] then
					Copy[p2] = {
						isPresent = false,
						safeToRemove = true,
						component = Copy[p2].component,
						dictionaryKey = Copy[p2].dictionaryKey
					}
				end
				return Copy
			end)
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseStateResult2 (copy), OnExitComplete (copy)
		local T = {}
		local Flag = false
		
		for i, Value in pairs(UseStateResult) do
			if Value.safeToRemove then
				Flag = true
				T[i] = true
			end
		end
		if Flag then
			UseStateResult2(function(List)
				-- upvalues: T (copy), OnExitComplete (upval)
				local T1 = {}
				
				for i, Value in pairs(List) do
					if not T[i] then
						T1[i] = Value
					elseif OnExitComplete then
						OnExitComplete(i)
					end
				end
				return T1
			end)
		end
	end, { UseStateResult })
	local Elements = {}
	
	for Key, Value in pairs(UseStateResult) do
		if not Value.safeToRemove then
			table.insert(Elements, ReactModule.createElement(PresenceChildModule, {
				key = Key,
				presenceId = Key,
				isPresent = Value.isPresent,
				onExitComplete = function()
					-- upvalues: UseResult (copy), Key (copy)
					UseResult(Key)
				end,
				childData = ChildData,
				children = Value.component
			}, Value.component))
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, {}, Elements)
end