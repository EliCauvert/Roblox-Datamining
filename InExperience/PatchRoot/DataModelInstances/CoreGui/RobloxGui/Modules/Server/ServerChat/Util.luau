-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local StandardPriority = require(game:GetService("Chat"):WaitForChild("ClientChatModules"):WaitForChild("ChatConstants")).StandardPriority

if StandardPriority == nil then
	StandardPriority = 10
end
local Module = {}
Module.__index = Module
local Module1 = {}
Module1.__index = Module1

function Module1.RebuildProcessCommandsPriorities(p1)
	p1.RegisteredPriorites = {}
	local Flag = nil
	
	for i, Value in pairs(p1.FunctionMap) do
		Flag = true
		
		for _, _ in pairs(Value) do
			Flag = false
			break
		end
		if not Flag then
			table.insert(p1.RegisteredPriorites, i)
		end
	end
	table.sort(p1.RegisteredPriorites, function(A, B): boolean
		return B < A
	end)
end

function Module1.HasFunction(p2, p3): boolean
	return p2.RegisteredFunctions[p3] ~= nil
end

function Module1.RemoveFunction(p2, p3)
	local RegisteredFunction = p2.RegisteredFunctions[p3]
	p2.RegisteredFunctions[p3] = nil
	p2.FunctionMap[RegisteredFunction][p3] = nil
	p2:RebuildProcessCommandsPriorities()
end

function Module1.AddFunction(p2, Text, p3, StandardPriority1)
	-- upvalues: StandardPriority (ref)
	if StandardPriority1 == nil then
		StandardPriority1 = StandardPriority
	end
	if p2.RegisteredFunctions[Text] then
		error(Text .. " is already in use!")
	end
	p2.RegisteredFunctions[Text] = StandardPriority1
	
	if p2.FunctionMap[StandardPriority1] == nil then
		p2.FunctionMap[StandardPriority1] = {}
	end
	p2.FunctionMap[StandardPriority1][Text] = p3
	p2:RebuildProcessCommandsPriorities()
end

function Module1.GetIterator(p2)
	local Index = 1
	local v1 = nil
	local v2 = nil
	
	return function()
		-- upvalues: Index (ref), p2 (copy), v1 (ref), v2 (ref)
		local RegisteredPriorite = nil
		while true do
			if #p2.RegisteredPriorites < Index then return end
			RegisteredPriorite = p2.RegisteredPriorites[Index]
			v1, v7 = next(p2.FunctionMap[RegisteredPriorite], v1)
			
			if v1 ~= nil then
				return v1, v2, RegisteredPriorite
			end
			Index += 1
		end
	end
end

local Methods = {
	new = function()
		-- upvalues: Module1 (copy)
		local Meta = setmetatable({}, Module1)
		Meta.RegisteredFunctions = {}
		Meta.RegisteredPriorites = {}
		Meta.FunctionMap = {}
		
		return Meta
	end
}

function Module:NewSortedFunctionContainer()
	-- upvalues: Methods (copy)
	return Methods.new()
end

return Module