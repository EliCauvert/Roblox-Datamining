-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local FloatVectorModule = require(script.Parent.Parent.util.FloatVector)
local Module = {}
Module.__index = Module

function Module.new(Entry, ObjectFunction, TerminateFunction)
	-- upvalues: Module (copy), FloatVectorModule (copy)
	local Meta = setmetatable({}, Module)
	
	if Entry and #Entry > 0 then
		local Entry1 = Entry[1]
		
		for _, Value in Entry do
			if not Entry1:checkCompatible(Value) then
				error("initial simplex has vectors that are not compatible")
			end
		end
	else
		error("must provide an initial simplex")
	end
	Meta.simplex = {}
	
	for _, Value1 in Entry do
		table.insert(Meta.simplex, FloatVectorModule.new(Value1))
	end
	Meta.objectFunction = ObjectFunction
	Meta.terminateFunction = TerminateFunction
	
	return Meta
end

function Module:evaluate()
	-- upvalues: FloatVectorModule (copy)
	local Simplex = self.simplex
	local ObjectResults = {}
	
	local function v5(Key) --[[ Line: 55 | Recovered 8 calls inlined by the compiler ]]
		-- upvalues: ObjectResults (ref), self (copy)
		local ObjectResult = ObjectResults[Key]
		
		if not ObjectResult then
			ObjectResult = self.objectFunction(Key)
			ObjectResults[Key] = ObjectResult
		end
		return ObjectResult
	end
	
	local Count = 0
	while not self.terminateFunction(Simplex, Count) do
		ObjectResults = {}
		table.sort(Simplex, function(A, B): boolean
			-- upvalues: ObjectResults (ref), self (copy), v5 (copy)
			return v5(A) < v5(B)
		end)
		local SimplexEntry = Simplex[#Simplex]
		local List = {}
		
		for _ = 1, Simplex[1]:getSize() do
			table.insert(List, 0)
		end
		local NewFloatVector = FloatVectorModule.new(List)
		
		for i = 1, #Simplex - 1 do
			NewFloatVector += Simplex[i]
		end
		local NewFloatVectorDelta = NewFloatVector / (#Simplex - 1) - SimplexEntry
		local NewSimplexEntry = SimplexEntry + NewFloatVectorDelta * 2
		local ObjectResult = ObjectResults[NewSimplexEntry]
		
		if not ObjectResult then
			ObjectResult = self.objectFunction(NewSimplexEntry)
			ObjectResults[NewSimplexEntry] = ObjectResult
		end
		local SimplexEntry1 = Simplex[1]
		local ObjectResult1 = ObjectResults[SimplexEntry1]
		
		if not ObjectResult1 then
			ObjectResult1 = self.objectFunction(SimplexEntry1)
			ObjectResults[SimplexEntry1] = ObjectResult1
		end
		local Flag = false
		
		if ObjectResult1 < ObjectResult then
			local SimplexEntry2 = Simplex[#Simplex - 1]
			if ObjectResult < v5(SimplexEntry2) then
				Simplex[#Simplex] = NewSimplexEntry
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			local SimplexEntry3 = Simplex[1]
			if ObjectResult < v5(SimplexEntry3) then
				local NewNewSimplexEntry = NewSimplexEntry + NewFloatVectorDelta
				if v5(NewNewSimplexEntry) < ObjectResult then
					Simplex[#Simplex] = NewNewSimplexEntry
				else
					Simplex[#Simplex] = NewSimplexEntry
				end
			else
				local NewSimplexEntry1 = SimplexEntry + NewFloatVectorDelta * 0.5
				local NewSimplexEntry2 = SimplexEntry + NewFloatVectorDelta * 1.5
				local NewSimplexEntry3 = if v5(NewSimplexEntry1) < v5(NewSimplexEntry2) then NewSimplexEntry1 else NewSimplexEntry2
				local ObjectResult2 = ObjectResults[NewSimplexEntry3]
				
				if not ObjectResult2 then
					ObjectResult2 = self.objectFunction(NewSimplexEntry3)
					ObjectResults[NewSimplexEntry3] = ObjectResult2
				end
				local SimplexEntry4 = Simplex[#Simplex - 1]
				if ObjectResult2 < v5(SimplexEntry4) then
					Simplex[#Simplex] = NewSimplexEntry3
				else
					for i = 1, #Simplex do
						Simplex[i] = (Simplex[i] - Simplex[1]) * 0.8 + Simplex[1]
					end
				end
			end
		end
		Count += 1
	end
end

function Module:calculateMaxLengthBetweenVertices(): number
	local Largest = 0
	
	for i = 1, #self - 1 do
		for i1 = i + 1, #self do
			Largest = math.max(Largest, ((self[i1] - self[i]):magnitude()))
		end
	end
	return Largest
end

return Module