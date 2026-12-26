-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local SignalsModule = require(MomentsCreation.Parent.Signals)
local CreateMusicSourceModule = require(MomentsCreation.Stores.createMusicSource)
local GetFFlagMomentsCreationMusicSearchStateFixModule = require(MomentsCreation.Flags.GetFFlagMomentsCreationMusicSearchStateFix)
local _ = require(MomentsCreation.Types.Music)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed

return function(p1)
	-- upvalues: CreateMusicSourceModule (copy), CreateSignalFunction (copy), CreateComputedFunction (copy), GetFFlagMomentsCreationMusicSearchStateFixModule (copy)
	local p2 = p1 or CreateMusicSourceModule()
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction({})
	local Idle, Idle2 = CreateSignalFunction("idle")
	local Signal3, Signal2_2 = CreateSignalFunction(false)
	local Signal4, Signal2_3 = CreateSignalFunction(false)
	local Count = 0
	local T = {}
	local v1 = ""
	local v2 = nil
	local Cursor = nil
	
	local function mergeInfo(List) --[[ Line: 90 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Signal (copy), Signal2 (copy)
		if #List == 0 then return end
		local Copy = table.clone(Signal(false))
		
		for _, Value in List do
			Copy[Value.AssetId] = Value
		end
		Signal2(Copy)
	end
	
	local function extractIds(List) --[[ Line: 101 | Recovered 2 calls inlined by the compiler ]]
		local AssetIds = {}
		
		for _, Value in List do
			table.insert(AssetIds, Value.AssetId)
		end
		return AssetIds
	end
	
	local function setCursor(Value)
		-- upvalues: Cursor (ref), Signal2_2 (copy), Signal2_3 (copy)
		Cursor = Value
		Signal2_2(Value ~= nil and not Value.isFinished())
		Signal2_3(false)
	end
	
	local function search(p3, p4)
		-- upvalues: v1 (ref), v2 (ref), Cursor (ref), Signal2_2 (copy), Signal2_3 (copy), GetFFlagMomentsCreationMusicSearchStateFixModule (upval), p2 (copy), Signal (copy), Signal2 (copy), Signal2_1 (copy), Count (ref), Idle2 (copy), mergeInfo (copy), extractIds (copy)
		v1 = p3
		v2 = p4
		Cursor = nil
		Signal2_2(false)
		Signal2_3(false)
		
		if GetFFlagMomentsCreationMusicSearchStateFixModule() then
			Count += 1
			local Count1: number = Count
			Idle2("loading")
			Signal2_1({})
			task.spawn(function()
				-- upvalues: p2 (upval), p3 (copy), p4 (copy), Count1 (copy), Count (upval), Idle2 (upval), Signal (upval), Signal2 (upval), Signal2_1 (upval), Cursor (upval), Signal2_2 (upval), Signal2_3 (upval), mergeInfo (upval), extractIds (upval)
				local Success, Result, Result3 = pcall(p2.searchMusic, p3, p4 or 30)
				
				if Count1 ~= Count then return end
				if not Success then
					Idle2("error")
					
					return
				end
				mergeInfo(Result)
				Signal2_1(extractIds(Result))
				Cursor = Result3
				Signal2_2(Result3 ~= nil and not Result3.isFinished())
				Signal2_3(false)
				Idle2("success")
			end)
		else
			task.spawn(function()
				-- upvalues: p2 (upval), p3 (copy), p4 (copy), Signal (upval), Signal2 (upval), Signal2_1 (upval), Cursor (upval), Signal2_2 (upval), Signal2_3 (upval), mergeInfo (upval), extractIds (upval)
				local Success, Result, Result3 = pcall(p2.searchMusic, p3, p4 or 30)
				
				if not Success then return end
				mergeInfo(Result)
				Signal2_1(extractIds(Result))
				Cursor = Result3
				Signal2_2(Result3 ~= nil and not Result3.isFinished())
				Signal2_3(false)
			end)
		end
	end
	
	return {
		getInfoMap = Signal,
		getResults = CreateComputedFunction(function(p3)
			-- upvalues: Signal (copy), Signal1 (copy)
			local SignalResult = Signal(p3)
			local List = {}
			
			for _, Value in Signal1(p3) do
				local SignalResultEntry = SignalResult[Value]
				
				if SignalResultEntry ~= nil then
					table.insert(List, SignalResultEntry)
				end
			end
			return List
		end),
		getSearchStatus = Idle,
		search = search,
		retry = function()
			-- upvalues: search (copy), v1 (ref), v2 (ref)
			search(v1, v2)
		end,
		getHasMore = Signal3,
		getIsLoadingMore = Signal4,
		loadMore = function()
			-- upvalues: Cursor (ref), Signal3 (copy), Signal4 (copy), Signal2_3 (copy), Signal2_2 (copy), Signal (copy), Signal2 (copy), Signal1 (copy), Signal2_1 (copy), mergeInfo (copy)
			local Cursor1 = Cursor
			
			if Cursor1 ~= nil and Signal3(false) and not Signal4(false) then
				Signal2_3(true)
				task.spawn(function()
					-- upvalues: Cursor1 (copy), Cursor (upval), Signal2_2 (upval), Signal2_3 (upval), Signal (upval), Signal2 (upval), Signal1 (upval), Signal2_1 (upval), mergeInfo (upval)
					local Success, Result = pcall(Cursor1.nextPage)
					
					if Cursor ~= Cursor1 then return end
					if not Success then
						Cursor = nil
						Signal2_2(false)
						Signal2_3(false)
						
						return
					end
					mergeInfo(Result)
					local Copy = table.clone(Signal1(false))
					local T = {}
					
					for _, Value in Copy do
						T[Value] = true
					end
					for _, Value1 in Result do
						if not T[Value1.AssetId] then
							T[Value1.AssetId] = true
							table.insert(Copy, Value1.AssetId)
						end
					end
					Signal2_1(Copy)
					Cursor = Cursor1
					Signal2_2(Cursor1 ~= nil and not Cursor1.isFinished())
					Signal2_3(false)
				end)
			end
		end,
		fetchInfo = function(Key)
			-- upvalues: Signal (copy), GetFFlagMomentsCreationMusicSearchStateFixModule (upval), T (copy), p2 (copy), Signal2 (copy)
			if Signal(false)[Key] ~= nil then return end
			if not GetFFlagMomentsCreationMusicSearchStateFixModule() then
				task.spawn(function()
					-- upvalues: p2 (upval), Key (copy), Signal (upval), Signal2 (upval)
					local Success, Result = pcall(p2.getMetadata, { Key })
					
					if Success then
						if #Result == 0 then return end
						local Copy = table.clone(Signal(false))
						
						for _, Value in Result do
							Copy[Value.AssetId] = Value
						end
						Signal2(Copy)
					end
				end)
				
				return
			end
			if not T[Key] then
				T[Key] = true
				task.spawn(function()
					-- upvalues: p2 (upval), Key (copy), T (upval), Signal (upval), Signal2 (upval)
					local Success, Result = pcall(p2.getMetadata, { Key })
					T[Key] = nil
					
					if Success then
						if #Result == 0 then return end
						local Copy = table.clone(Signal(false))
						
						for _, Value in Result do
							Copy[Value.AssetId] = Value
						end
						Signal2(Copy)
					end
				end)
			end
		end,
		fetchLandingMusic = function(p4)
			-- upvalues: p2 (copy), Signal (copy), Signal2 (copy)
			local Success, Result = pcall(function()
				-- upvalues: p2 (upval), p4 (copy)
				return (p2.searchMusic("", p4))
			end)
			
			if not Success then
				return {}
			end
			if #Result == 0 then
				return Result
			end
			local Copy = table.clone(Signal(false))
			
			for _, Value in Result do
				Copy[Value.AssetId] = Value
			end
			Signal2(Copy)
			
			return Result
		end
	}
end