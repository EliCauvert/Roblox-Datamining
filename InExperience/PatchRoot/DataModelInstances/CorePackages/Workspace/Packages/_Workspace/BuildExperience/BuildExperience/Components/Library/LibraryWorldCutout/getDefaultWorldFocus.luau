-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local FIntBuildExperienceLibraryWorldFocusRadiusModule = require(script:FindFirstAncestor("BuildExperience").Flags.FIntBuildExperienceLibraryWorldFocusRadius)
local GetModelBoxModule = require(script.Parent.getModelBox)

local function median(List) --[[ Line: 17 | Recovered 3 calls inlined by the compiler ]]
	table.sort(List)
	local A = #List // 2
	
	return if #List % 2 == 1 then List[A + 1] else (List[A] + List[A + 1]) / 2
end

local function getSpawnPosition(Object) --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	local SpawnLocation = if Object == nil then nil else Object:FindFirstChildWhichIsA("SpawnLocation", true)
	
	return if SpawnLocation == nil then nil else SpawnLocation.Position
end

local function getMiddleModelCenter(Entry)
	-- upvalues: median (copy)
	local List = {}
	local List1 = {}
	local List2 = {}
	
	for _, Value in Entry do
		table.insert(List, Value.center.X)
		table.insert(List1, Value.center.Y)
		table.insert(List2, Value.center.Z)
	end
	local X = median(List)
	local Y = median(List1)
	local _Vector3 = Vector3.new(X, Y, median(List2))
	local Center = Entry[1].center
	
	for i = 2, #Entry do
		if (Entry[i].center - _Vector3).Magnitude < (Center - _Vector3).Magnitude then
			Center = Entry[i].center
		end
	end
	return Center
end

return function(List, p1)
	-- upvalues: GetModelBoxModule (copy), getMiddleModelCenter (copy), FIntBuildExperienceLibraryWorldFocusRadiusModule (copy), getSpawnPosition (copy)
	local List1 = {}
	
	for _, Value in List do
		local ModelBoxModule = GetModelBoxModule(Value)
		
		if ModelBoxModule ~= nil then
			table.insert(List1, ModelBoxModule)
		end
	end
	if #List1 == 0 then
		return nil
	end
	local SpawnPosition = getSpawnPosition(p1) or getMiddleModelCenter(List1)
	local Distances = {}
	
	for _, Value1 in List1 do
		Distances[Value1] = (Value1.center - SpawnPosition).Magnitude
	end
	table.sort(List1, function(A, B): boolean
		-- upvalues: Distances (copy)
		return Distances[A] < Distances[B]
	end)
	local Minimum = List1[1].minimum
	local Maximum = List1[1].maximum
	
	for i = 2, math.max(1, (math.ceil(#List1 * 0.8))) do
		Minimum = Minimum:Min(List1[i].minimum)
		Maximum = Maximum:Max(List1[i].maximum)
	end
	local MagnitudeRatio = (Maximum - Minimum).Magnitude / 2
	local Largest = math.max(1, FIntBuildExperienceLibraryWorldFocusRadiusModule)
	
	return if Largest < MagnitudeRatio then { position = SpawnPosition, radius = Largest } else {
		position = (Minimum + Maximum) / 2,
		radius = MagnitudeRatio
	}
end