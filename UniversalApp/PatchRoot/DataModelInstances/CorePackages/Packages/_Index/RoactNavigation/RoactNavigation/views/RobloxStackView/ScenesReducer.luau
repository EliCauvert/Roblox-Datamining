-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.5ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local TableUtilitiesModule = require(Parent.utils.TableUtilities)
local InvariantModule = require(Parent.utils.invariant)

local function compareScenes(A, B): boolean
	if A.index == B.index then
		local C = #A.key - #B.key
		
		return if C == 0 then A.key < B.key else C < 0
	else
		return A.index < B.index
	end
end

local function routesAreShallowEqual(p1, p2)
	-- upvalues: TableUtilitiesModule (copy)
	if not p1 or not p2 then
		return p1 == p2
	elseif p1.key == p2.key then
		return TableUtilitiesModule.ShallowEqual(p1, p2)
	else
		return false
	end
end

local function scenesAreShallowEqual(p1, p2)
	-- upvalues: TableUtilitiesModule (copy)
	local Flag = false
	
	if p1.key == p2.key then
		Flag = false
		
		if p1.index == p2.index then
			Flag = false
			
			if p1.isStale == p2.isStale then
				Flag = false
				
				if p1.isActive == p2.isActive then
					if not p1 or not p2 then
						return p1 == p2
					end
					if p1.key ~= p2.key then
						return false
					end
					Flag = TableUtilitiesModule.ShallowEqual(p1, p2)
				end
			end
		end
	end
	return Flag
end

return function(List, p1, p2, p3)
	-- upvalues: Array (copy), InvariantModule (copy), TableUtilitiesModule (copy), compareScenes (copy), Object (copy)
	for _, Value in List do
		local Route = Value.route
		
		if p3 and p3[Route.key] then
			Value.descriptor = p3[Route.key]
		end
	end
	if p2 == p1 then
		return List
	end
	local T = {}
	local T1 = {}
	local T2 = {}
	
	for _, Value in List do
		local Key = Value.key
		
		if Value.isStale then
			T2[Key] = Value
		end
		T[Key] = Value
	end
	local T3 = {}
	local Routes = p1.routes
	
	if p1.index < #Routes then
		print("Warning: StackRouter provided invalid state. Index should always be the top route")
		Routes = Array.slice(Routes, 1, p1.index)
	end
	for Index, Route in Routes do
		local Text = "scene_" .. Route.key
		local Data = {
			isActive = false,
			isStale = false,
			index = Index,
			key = Text,
			route = Route,
			descriptor = if p3 then p3[Route.key] else nil
		}
		InvariantModule(not T3[Text], "navigation.state.routes[%d].key '%s' conflicts with another route!", Index, Text)
		T3[Text] = true
		
		if T2[Text] then
			T2[Text] = nil
		end
		T1[Text] = Data
	end
	if p2 then
		local Routes1 = p2.routes
		
		if p2.index < #Routes1 then
			print("StackRouter provided invalid state. Index should always be the top route.")
			Routes1 = Array.slice(Routes1, 1, p2.index)
		end
		local v1 = nil
		for Index1, Route1 in Routes1 do
			local Text = "scene_" .. Route1.key
			
			if not T1[Text] then
				v1 = nil
				
				for _, Value in List do
					if Value.route.key == Route1.key then
						v1 = Value
						break
					end
				end
				local Descriptor = if v1 then v1.descriptor else p3[Route1.key]
				
				if Descriptor then
					T2[Text] = {
						isActive = false,
						isStale = true,
						index = Index1,
						key = Text,
						route = Route1,
						descriptor = Descriptor
					}
				end
			end
		end
	end
	local List1 = {}
	
	local function mergeScene(p4) --[[ Line: 155 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (copy), TableUtilitiesModule (upval), List1 (copy)
		local Entry = T[p4.key] or nil
		
		if Entry and (Entry.key == p4.key and (Entry.index == p4.index and (Entry.isStale == p4.isStale and (Entry.isActive == p4.isActive and (if Entry and p4 then Entry.key == p4.key and TableUtilitiesModule.ShallowEqual(Entry, p4) else Entry == p4))))) then
			table.insert(List1, Entry)
		else
			table.insert(List1, p4)
		end
	end
	
	for _, Value in T2 do
		mergeScene(Value)
	end
	for _, Value2 in T1 do
		mergeScene(Value2)
	end
	table.sort(List1, compareScenes)
	local A = 0
	
	for i, Value1 in List1 do
		local IsIndexMatch: boolean = not Value1.isStale and Value1.index == p1.index
		
		if IsIndexMatch ~= Value1.isActive then
			List1[i] = Object.assign(table.clone(Value1), { isActive = IsIndexMatch })
		end
		if IsIndexMatch then
			A += 1
		end
	end
	InvariantModule(A == 1, "There should only be one active scene, not %d", A)
	
	if #List1 ~= #List then
		return List1
	end
	for i, Value3 in List1 do
		local Item = List[i]
		
		if Item.key ~= Value3.key or (Item.index ~= Value3.index or (Item.isStale ~= Value3.isStale or (Item.isActive ~= Value3.isActive or not (if Item and Value3 then Item.key == Value3.key and TableUtilitiesModule.ShallowEqual(Item, Value3) else Item == Value3)))) then
			return List1
		end
	end
	return List
end