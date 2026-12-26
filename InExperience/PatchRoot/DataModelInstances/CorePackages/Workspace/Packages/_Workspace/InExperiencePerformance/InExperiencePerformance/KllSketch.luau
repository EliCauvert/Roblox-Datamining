-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Module = {}
Module.__index = Module

function Module.new(A: number)
	-- upvalues: Module (copy)
	return (setmetatable({
		levels = { table.create(A) },
		weightedSketch = { totalWeight = 0, cached = false, weightTuples = {} },
		maxSize = if A % 2 == 0 then A else A - 1
	}, Module))
end

function Module:insert(p1)
	self.weightedSketch.cached = false
	local Levels = self.levels
	table.insert(Levels[1], p1)
	
	for i, Level in Levels do
		if self.maxSize <= #Level then
			compressWeightedKll(Levels, i)
		end
	end
end

function compressWeightedKll(List1, A: number)
	local List = List1[A]
	table.sort(List)
	local Buffer = table.create(#List // 2)
	
	for i = 1, #List, 2 do
		table.insert(Buffer, List[math.random(2) - 1 + i])
	end
	if A == #List1 then
		table.insert(List1, Buffer)
	else
		table.move(Buffer, 1, #Buffer, #List1[A + 1] + 1, List1[A + 1])
	end
	table.clear(List1[A])
end

function Module:generateWeightedSketch()
	local List = {}
	local Weight = 1
	local TotalWeight = 0
	
	for _, Level in self.levels do
		for _, Value in Level do
			table.insert(List, { value = Value, weight = Weight })
			TotalWeight += Weight
		end
		Weight *= 2
	end
	table.sort(List, function(A, B): boolean
		return A.value < B.value
	end)
	self.weightedSketch = {
		cached = true,
		weightTuples = List,
		totalWeight = TotalWeight
	}
end

function Module:getPercentile(p2: number)
	if not self.weightedSketch.cached then
		self:generateWeightedSketch()
	end
	if #self.weightedSketch.weightTuples > 0 then
		local FlooredTotalWeight = math.floor(p2 / 100 * self.weightedSketch.totalWeight)
		local NewWeight = 0
		
		for _, WeightTuple in self.weightedSketch.weightTuples do
			NewWeight += WeightTuple.weight
			
			if FlooredTotalWeight <= NewWeight then
				return WeightTuple.value
			end
		end
	end
	return 0
end

return Module