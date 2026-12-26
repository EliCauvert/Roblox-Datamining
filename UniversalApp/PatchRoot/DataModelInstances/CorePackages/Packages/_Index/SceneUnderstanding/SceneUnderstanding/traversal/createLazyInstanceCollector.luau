-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local DataModelTraversalOptionsModule = require(script:FindFirstAncestor("SceneUnderstanding").options.DataModelTraversalOptions)

return function(p1, Callback, p2)
	-- upvalues: DataModelTraversalOptionsModule (copy)
	local NewDataModelTraversalOptions = DataModelTraversalOptionsModule.new(p2)
	local Flag = false
	local List = {}
	local Total = 0
	local List1 = {}
	local SpawnedThread = nil
	local List2 = {}
	local T = {}
	
	local function getBatchCount(): number --[[ Line: 24 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: List2 (copy), NewDataModelTraversalOptions (copy)
		return (math.min(#List2, NewDataModelTraversalOptions.instanceProcessingLimit))
	end
	
	local function onAncestryChanged(Value)
		-- upvalues: List (copy)
		if Value.Parent == nil then
			local FoundIndex: number? = table.find(List, Value)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	end
	
	local function processStack(): boolean
		-- upvalues: List2 (copy), NewDataModelTraversalOptions (copy), Callback (copy), List (copy), List1 (copy), onAncestryChanged (copy), Total (ref), T (ref), Flag (ref), getBatchCount (copy)
		local BatchCount: number = getBatchCount()
		
		for _ = 1, BatchCount do
			local Removed = table.remove(List2, #List2)
			
			if Removed then
				if not Callback or Callback(Removed) then
					table.insert(List, Removed)
					table.insert(List1, Removed.AncestryChanged:Connect(onAncestryChanged))
				end
				for _, Child in Removed:GetChildren() do
					table.insert(List2, Child)
				end
			end
		end
		Total += BatchCount
		
		for i in T do
			task.spawn(function()
				-- upvalues: i (copy), List (upval)
				i(List)
			end)
		end
		if #List2 == 0 then
			Flag = false
			
			return false
		elseif NewDataModelTraversalOptions.instanceProcessingLimit <= Total then
			Total = 0
			
			return true
		else
			return false
		end
	end
	
	local function startProcessingLoop()
		-- upvalues: Flag (ref), List2 (copy), NewDataModelTraversalOptions (copy), processStack (copy), SpawnedThread (ref), getBatchCount (copy)
		if not Flag and getBatchCount() ~= 0 then
			Flag = true
			processStack()
			SpawnedThread = task.spawn(function()
				-- upvalues: Flag (upval), processStack (upval)
				task.wait()
				while Flag do
					local v1 = processStack()
					
					if Flag and v1 then
						task.wait()
					end
				end
			end)
		end
	end
	
	local function onDescendantAdded(Descendant)
		-- upvalues: List2 (copy), Flag (ref), NewDataModelTraversalOptions (copy), processStack (copy), SpawnedThread (ref), getBatchCount (copy)
		table.insert(List2, Descendant)
		
		if not Flag and not Flag then
			if getBatchCount() == 0 then return end
			Flag = true
			processStack()
			SpawnedThread = task.spawn(function()
				-- upvalues: Flag (upval), processStack (upval)
				task.wait()
				while Flag do
					local v1 = processStack()
					
					if Flag and v1 then
						task.wait()
					end
				end
			end)
		end
	end
	
	return {
		setInstancesProcessedPerFrame = function(Value: number)
			-- upvalues: NewDataModelTraversalOptions (copy), Flag (ref), List2 (copy), processStack (copy), SpawnedThread (ref), getBatchCount (copy)
			NewDataModelTraversalOptions.instanceProcessingLimit = math.clamp(Value, 0, math.huge)
			
			if not Flag then
				if getBatchCount() == 0 then return end
				Flag = true
				processStack()
				SpawnedThread = task.spawn(function()
					-- upvalues: Flag (upval), processStack (upval)
					task.wait()
					while Flag do
						local v1 = processStack()
						
						if Flag and v1 then
							task.wait()
						end
					end
				end)
			end
		end,
		listen = function()
			-- upvalues: p1 (copy), List1 (copy), onDescendantAdded (copy), List2 (copy), Flag (ref), NewDataModelTraversalOptions (copy), processStack (copy), SpawnedThread (ref), getBatchCount (copy)
			for _, Value in p1 do
				table.insert(List1, Value.DescendantAdded:Connect(onDescendantAdded))
				
				for _, Child in Value:GetChildren() do
					table.insert(List2, Child)
				end
			end
			if not Flag then
				if getBatchCount() == 0 then return end
				Flag = true
				processStack()
				SpawnedThread = task.spawn(function()
					-- upvalues: Flag (upval), processStack (upval)
					task.wait()
					while Flag do
						local v1 = processStack()
						
						if Flag and v1 then
							task.wait()
						end
					end
				end)
			end
		end,
		get = function()
			-- upvalues: List (copy)
			return List
		end,
		destroy = function()
			-- upvalues: Flag (ref), List1 (copy), T (ref), SpawnedThread (ref)
			Flag = false
			
			for _, Connection in List1 do
				Connection:Disconnect()
			end
			T = {}
			
			if SpawnedThread then
				task.cancel(SpawnedThread)
			end
		end,
		onStepped = function(Key)
			-- upvalues: T (ref)
			T[Key] = true
			
			return function()
				-- upvalues: T (upval), Key (copy)
				T[Key] = nil
			end
		end
	}
end