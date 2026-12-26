-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.1ms ]]

local Players = game:GetService("Players")
local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local _ = require(InGameAssetReporting.Analysis.Types)
local GetFIntIGARRaycastTargetCountModule = require(InGameAssetReporting.Flags.GetFIntIGARRaycastTargetCount)
local GetFIntIGARSubtreeDivergenceThresholdPerMilleModule = require(InGameAssetReporting.Flags.GetFIntIGARSubtreeDivergenceThresholdPerMille)
local ExtractAssetIdsFromInstanceModule = require(InGameAssetReporting.Analysis.extractAssetIdsFromInstance)
local _Random = Random.new()

function getRandomSampleUniformDisk(Vector, Scale, Vector1)
	-- upvalues: _Random (ref)
	local Count = 0
	local NewX = nil
	local NewY = nil
	repeat
		local ScaledNextNumberResult = _Random:NextNumber() * 2 * math.pi
		local ScaledSquareRoot = math.sqrt((_Random:NextNumber())) * Scale
		NewX = Vector.X + math.cos(ScaledNextNumberResult) * ScaledSquareRoot
		NewY = Vector.Y + math.sin(ScaledNextNumberResult) * ScaledSquareRoot
		Count += 1
		if Count > 6 then
			return Vector
		end
	until NewX >= 0 and NewX <= Vector1.X and NewY >= 0 and NewY <= Vector1.Y
	return Vector2.new(NewX, NewY)
end

function interpretAnnotation(Vector, A: number, Callback)
	-- upvalues: GetFIntIGARRaycastTargetCountModule (copy), Players (copy)
	local Flag = false
	local Data = {
		errorReason = nil,
		hitCountMap = {},
		stats = {
			completedCount = 0,
			hitCount = 0,
			resumptionCount = 0,
			wallTime = 0,
			computeTime = 0,
			targetCount = GetFIntIGARRaycastTargetCountModule()
		},
		highlights = {},
		topLevelObjects = {},
		cancel = function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	}
	Data.raycastComputation = coroutine.create(function()
		-- upvalues: Callback (copy), Data (copy)
		Callback(Data)
	end)
	local CurrentCamera = workspace.CurrentCamera
	
	if CurrentCamera == nil then
		Data.errorReason = "No camera"
		
		return Data
	end
	local ViewportSize = CurrentCamera.ViewportSize
	
	if Vector.X < 0 or ViewportSize.X < Vector.X or Vector.Y < 0 or ViewportSize.Y < Vector.Y then
		Data.errorReason = "Coordinates out of bounds"
		
		return Data
	elseif A <= 0 or math.max(ViewportSize.X, ViewportSize.Y) < A then
		Data.errorReason = "Invalid radius"
		
		return Data
	else
		local LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer == nil then
			Data.errorReason = "No local player"
			
			return Data
		else
			local FilterDescendantsInstances = { LocalPlayer.Character }
			Data.raycastComputation = coroutine.create(function()
				-- upvalues: FilterDescendantsInstances (copy), Data (copy), Flag (ref), Vector (copy), A (copy), ViewportSize (copy), CurrentCamera (copy), Callback (copy)
				local RaycastParams1 = RaycastParams.new()
				RaycastParams1.FilterType = Enum.RaycastFilterType.Exclude
				RaycastParams1.FilterDescendantsInstances = FilterDescendantsInstances
				RaycastParams1.IgnoreWater = true
				local ClockTime = os.clock()
				local ClockTime1 = os.clock()
				
				for _ = 1, Data.stats.targetCount do
					if Flag then break end
					if ClockTime1 + 0.011111111111111112 < os.clock() then
						local Stats = Data.stats
						Stats.computeTime += os.clock() - ClockTime1
						task.wait()
						ClockTime1 = os.clock()
						local Stats1 = Data.stats
						Stats1.resumptionCount += 1
						
						if Flag then break end
					end
					local RandomSampleUniformDisk = getRandomSampleUniformDisk(Vector, A, ViewportSize)
					local v1 = CurrentCamera:ViewportPointToRay(RandomSampleUniformDisk.X, RandomSampleUniformDisk.Y)
					local RaycastResult = nil
					
					for _ = 1, 5 do
						RaycastResult = workspace:Raycast(v1.Origin, v1.Direction * 5000, RaycastParams1)
						
						if RaycastResult == nil then break end
						local Hit = RaycastResult.Instance
						
						if (1 - Hit.Transparency) * (1 - Hit.LocalTransparencyModifier) > 0.05 then break end
						table.insert(FilterDescendantsInstances, Hit)
						RaycastParams1.FilterDescendantsInstances = FilterDescendantsInstances
						RaycastResult = nil
					end
					if RaycastResult then
						local Hit = RaycastResult.Instance
						
						if Hit ~= nil then
							local Stats = Data.stats
							Stats.hitCount += 1
						end
						local v2 = nil
						while Hit ~= nil and (Hit:IsA("PVInstance") or Hit:IsA("Accessory")) and Hit ~= workspace do
							if not Data.hitCountMap[Hit] then
								Data.hitCountMap[Hit] = { raycastHits = 0, children = {} }
							end
							local HitCount = Data.hitCountMap[Hit]
							HitCount.raycastHits += 1
							
							if v2 then
								Data.hitCountMap[Hit].children[v2] = true
							end
							v2 = Hit
							Hit = Hit.Parent
						end
						if v2 then
							Data.topLevelObjects[v2] = (Data.topLevelObjects[v2] or 0) + 1
						end
					end
					local Stats = Data.stats
					Stats.completedCount += 1
				end
				Data.stats.wallTime = os.clock() - ClockTime
				local Stats = Data.stats
				Stats.computeTime += os.clock() - ClockTime1
				Callback(Data)
			end)
			
			return Data
		end
	end
end

function createPlayerCharacterReferenceToPlayerMap(List)
	local Players = {}
	
	for _, Player in ipairs(List) do
		local Character = Player.Character
		
		if Character then
			Players[Character] = Player
		end
	end
	return Players
end

function descendingOrderBySecondElement(Entry1, Entry): boolean
	return Entry[2] < Entry1[2]
end

function createTraversalTaskList(p1, List)
	-- upvalues: Players (copy), GetFIntIGARSubtreeDivergenceThresholdPerMilleModule (copy)
	local List1 = {}
	local List2 = {}
	local PlayerCharacterReferenceToPlayerMap = createPlayerCharacterReferenceToPlayerMap(Players:GetPlayers())
	local List3 = {}
	
	for i, Value in pairs(List) do
		table.insert(List3, { i, Value })
	end
	table.sort(List3, descendingOrderBySecondElement)
	local FIntIGARSubtreeDivergenceThresholdPerMilleModuleRatio = GetFIntIGARSubtreeDivergenceThresholdPerMilleModule() / 1000
	
	for _, Value1 in ipairs(List3) do
		local v1 = Value1[1]
		local Count = Value1[2]
		
		if PlayerCharacterReferenceToPlayerMap[v1] ~= nil then
			table.insert(List2, {
				player = PlayerCharacterReferenceToPlayerMap[v1],
				count = Count
			})
			continue
		end
		local Count1 = 0
		local v2 = v1
		while p1[v2] do
			local v3 = p1[v2]
			local RaycastHits = v3.raycastHits
			local Children = v3.children
			local Count2 = 0
			
			for i1, _ in pairs(Children) do
				if p1[i1] then
					Count2 += 1
				end
			end
			if Count2 == 0 then break end
			local Largest = 0
			
			for i2, _ in pairs(Children) do
				if p1[i2] then
					Largest = math.max(Largest, p1[i2].raycastHits)
				end
			end
			if Largest / RaycastHits < FIntIGARSubtreeDivergenceThresholdPerMilleModuleRatio then break end
			local v4 = nil
			local RaycastHits1 = 0
			
			for i3, _ in pairs(Children) do
				if p1[i3] and RaycastHits1 < p1[i3].raycastHits then
					v4 = i3
					RaycastHits1 = p1[i3].raycastHits
				end
			end
			v2 = v4
			Count1 += 1
		end
		table.insert(List1, { instance = v2, count = Count })
		
		if v2 ~= v1 then
			table.insert(List1, { instance = v1, count = Count })
		end
	end
	return List1, List2
end

function mutateMergeExtractedAssets(p2, p3, p4)
	for _, Value in ipairs(p4.Image) do
		if not p2[Value] then
			p2[Value] = true
			table.insert(p3.Image, Value)
		end
	end
	for _, Value in ipairs(p4.Mesh) do
		if not p2[Value] then
			p2[Value] = true
			table.insert(p3.Mesh, Value)
		end
	end
	for _, Value in ipairs(p4.Video) do
		if not p2[Value] then
			p2[Value] = true
			table.insert(p3.Video, Value)
		end
	end
	for _, Value in ipairs(p4.Model) do
		if not p2[Value] then
			p2[Value] = true
			table.insert(p3.Model, Value)
		end
	end
	for _, Value in ipairs(p4.Package) do
		if not p2[Value.id] then
			p2[Value.id] = true
			table.insert(p3.Package, Value)
		end
	end
	if game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
		for _, Value in ipairs(p4.Text) do
			if not p2[Value] then
				p2[Value] = true
				table.insert(p3.Text, Value)
			end
		end
	end
end

function interpretInstanceListForGUIObjects(List)
	local Data = {
		errorReason = nil,
		hitCountMap = {},
		stats = {
			targetCount = 0,
			completedCount = 0,
			hitCount = 0,
			resumptionCount = 0,
			wallTime = 0,
			computeTime = 0
		},
		highlights = {},
		topLevelObjects = {},
		cancel = function() end
	}
	
	for _, Value in ipairs(List) do
		local v5 = nil
		while Value ~= nil and Value:IsA("GuiObject") do
			if not Data.hitCountMap[Value] then
				Data.hitCountMap[Value] = { raycastHits = 0, children = {} }
			end
			local HitCount = Data.hitCountMap[Value]
			HitCount.raycastHits += 1
			
			if v5 then
				Data.hitCountMap[Value].children[v5] = true
			end
			v5 = Value
			Value = Value.Parent
		end
		if v5 then
			Data.topLevelObjects[v5] = (Data.topLevelObjects[v5] or 0) + 1
		end
	end
	return Data
end

function interpretAndExtractItemsFromInstanceForPreciseSelection(Object)
	-- upvalues: ExtractAssetIdsFromInstanceModule (copy), Players (copy)
	local Data = {
		extractedAssets = {
			Package = {},
			Model = {},
			Image = {},
			Mesh = {},
			Text = {},
			Video = {}
		},
		extractedPlayers = {},
		cancel = function() end,
		stats = {
			hitCountMapSize = 0,
			topLevelObjectsSize = 0,
			instancesTraversed = 0,
			traversalTaskListSize = 0,
			traversalTasksCompleted = 0,
			playersCount = 0,
			resumptionCount = 0,
			wallTime = 0,
			computeTime = 0,
			raycastTargetCount = 0,
			raycastCompletedCount = 0,
			raycastResumptionCount = 0,
			raycastComputeTime = 0
		},
		computation = coroutine.create(function() end)
	}
	
	if not Object then
		return Data
	end
	local T = {}
	
	local function v56(p5) --[[ Line: 476 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ExtractAssetIdsFromInstanceModule (upval), T (copy), Data (copy)
		local ExtractAssetIdsFromInstanceModuleResult = ExtractAssetIdsFromInstanceModule(p5)
		
		if ExtractAssetIdsFromInstanceModuleResult then
			mutateMergeExtractedAssets(T, Data.extractedAssets, ExtractAssetIdsFromInstanceModuleResult)
		end
		local Stats = Data.stats
		Stats.instancesTraversed += 1
	end
	
	local PlayerCharacterReferenceToPlayerMap = createPlayerCharacterReferenceToPlayerMap(Players:GetPlayers())
	local Object1 = Object
	while Object1 ~= nil and (Object1:IsA("PVInstance") or Object1:IsA("Accessory") or Object1:IsA("GuiObject") or Object1:IsA("FaceInstance")) and Object1 ~= workspace do
		if PlayerCharacterReferenceToPlayerMap[Object1] ~= nil then
			table.insert(Data.extractedPlayers, {
				count = 1,
				player = PlayerCharacterReferenceToPlayerMap[Object1]
			})
			
			return Data
		end
		v56(Object1)
		Object1 = Object1.Parent
	end
	for _, Child in ipairs((Object:GetChildren())) do
		v56(Child)
	end
	return Data
end

function extractItemsFromInterpretations(List, Callback)
	-- upvalues: ExtractAssetIdsFromInstanceModule (copy)
	local Flag = false
	local Data = {
		extractedAssets = {
			Package = {},
			Model = {},
			Image = {},
			Mesh = {},
			Text = {},
			Video = {}
		},
		extractedPlayers = {},
		cancel = function()
			-- upvalues: Flag (ref)
			Flag = true
		end,
		stats = {
			hitCountMapSize = 0,
			topLevelObjectsSize = 0,
			instancesTraversed = 0,
			traversalTaskListSize = 0,
			traversalTasksCompleted = 0,
			playersCount = 0,
			resumptionCount = 0,
			wallTime = 0,
			computeTime = 0,
			raycastTargetCount = 0,
			raycastCompletedCount = 0,
			raycastResumptionCount = 0,
			raycastComputeTime = 0
		}
	}
	Data.computation = coroutine.create(function()
		-- upvalues: Callback (copy), Data (copy)
		Callback(Data)
	end)
	
	for _, Value in ipairs(List) do
		Value.cancel()
		local Stats = Data.stats
		Stats.raycastTargetCount += Value.stats.targetCount
		local Stats1 = Data.stats
		Stats1.raycastCompletedCount += Value.stats.completedCount
		local Stats2 = Data.stats
		Stats2.raycastResumptionCount += Value.stats.resumptionCount
		local Stats3 = Data.stats
		Stats3.raycastComputeTime += Value.stats.computeTime
	end
	local ClockTime = os.clock()
	local T = {}
	local T1 = {}
	
	for _, Value1 in ipairs(List) do
		for i, Value2 in pairs(Value1.hitCountMap) do
			if not T[i] then
				T[i] = { raycastHits = 0, children = {} }
				local Stats = Data.stats
				Stats.hitCountMapSize += 1
			end
			local Entry = T[i]
			Entry.raycastHits += Value2.raycastHits
			
			for i1, _ in pairs(Value2.children) do
				T[i].children[i1] = true
			end
		end
		for i1, TopLevelObject in pairs(Value1.topLevelObjects) do
			local Entry = T1[i1]
			
			if not Entry then
				local Stats = Data.stats
				Stats.topLevelObjectsSize += 1
			end
			T1[i1] = (Entry or 0) + TopLevelObject
		end
	end
	local TraversalTaskList, TraversalTaskList2 = createTraversalTaskList(T, T1)
	Data.extractedPlayers = TraversalTaskList2
	Data.stats.playersCount = #TraversalTaskList2
	Data.stats.wallTime = os.clock() - ClockTime
	Data.stats.traversalTaskListSize = #TraversalTaskList
	Data.computation = coroutine.create(function()
		-- upvalues: Data (copy), TraversalTaskList (copy), Flag (ref), Callback (copy), T (copy), ExtractAssetIdsFromInstanceModule (upval)
		local ClockTime = os.clock()
		local ClockTime1 = os.clock()
		
		local function v78(): boolean --[[ Line: 602 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: ClockTime1 (ref)
			return ClockTime1 + 0.011111111111111112 < os.clock()
		end
		
		local function _()
			-- upvalues: Data (upval), ClockTime1 (ref)
			local Stats = Data.stats
			Stats.computeTime += os.clock() - ClockTime1
			task.wait()
			ClockTime1 = os.clock()
			local Stats1 = Data.stats
			Stats1.resumptionCount += 1
		end
		
		local T1 = {}
		local T2 = {}
		
		for _, Value in ipairs(TraversalTaskList) do
			local List = {}
			local List1 = {}
			table.insert(List, Value.instance)
			while #List > 0 do
				if v78() then
					local Stats = Data.stats
					Stats.computeTime += os.clock() - ClockTime1
					task.wait()
					ClockTime1 = os.clock()
					local Stats1 = Data.stats
					Stats1.resumptionCount += 1
					
					if Flag then
						local Stats2 = Data.stats
						Stats2.wallTime += os.clock() - ClockTime
						Callback(Data)
						
						return
					end
				end
				local Removed = table.remove(List)
				
				if T2[Removed] then continue end
				table.insert(List1, Removed)
				local List2 = {}
				
				for _, Child in pairs((Removed:GetChildren())) do
					table.insert(List2, { Child, if T[Child] then T[Child].raycastHits else 0 })
				end
				table.sort(List2, descendingOrderBySecondElement)
				
				for _, Value1 in ipairs(List2) do
					table.insert(List, Value1[1])
				end
				T2[Removed] = true
			end
			while #List1 > 0 do
				if v78() then
					local Stats = Data.stats
					Stats.computeTime += os.clock() - ClockTime1
					task.wait()
					ClockTime1 = os.clock()
					local Stats3 = Data.stats
					Stats3.resumptionCount += 1
					
					if Flag then
						local Stats4 = Data.stats
						Stats4.wallTime += os.clock() - ClockTime
						Callback(Data)
						
						return
					end
				end
				local ExtractAssetIdsFromInstanceModuleResult = ExtractAssetIdsFromInstanceModule((table.remove(List1)))
				
				if ExtractAssetIdsFromInstanceModuleResult then
					mutateMergeExtractedAssets(T1, Data.extractedAssets, ExtractAssetIdsFromInstanceModuleResult)
				end
				local Stats = Data.stats
				Stats.instancesTraversed += 1
			end
			local Stats = Data.stats
			Stats.traversalTasksCompleted += 1
		end
		local Stats = Data.stats
		Stats.wallTime += os.clock() - ClockTime
		local Stats5 = Data.stats
		Stats5.computeTime += os.clock() - ClockTime1
		Callback(Data)
	end)
	
	return Data
end

return {
	interpretAnnotation = interpretAnnotation,
	extractItemsFromInterpretations = extractItemsFromInterpretations,
	interpretInstanceListForGUIObjects = interpretInstanceListForGUIObjects,
	interpretAndExtractItemsFromInstanceForPreciseSelection = interpretAndExtractItemsFromInstanceForPreciseSelection,
	__setRandomGenerator = function(p5)
		-- upvalues: _Random (ref)
		_Random = p5
	end
}