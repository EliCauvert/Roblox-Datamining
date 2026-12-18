local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Reframe.Camera.CameraTypes)
local _ = require(MomentsCreation.Reframe.Camera.cameraSpec)

local function bracket(Entry, p1): number?
	local CountEntry = #Entry
	
	if CountEntry == 0 or p1 < Entry[1] or Entry[CountEntry] < p1 then
		return nil
	end
	local v1 = 1
	local Count: number = CountEntry
	while Count - v1 > 1 do
		local CountRatio = (v1 + Count) // 2
		
		if Entry[CountRatio] <= p1 then
			v1 = CountRatio
		else
			Count = CountRatio
		end
	end
	return if Entry[Count] <= p1 then Count else v1
end

local function _(p2, p3, p4)
	-- upvalues: bracket (copy)
	local BracketResult: number = bracket(p2, p4)
	
	if BracketResult == nil then
		return nil, 0, 0
	else
		local Smallest = math.min(BracketResult + 1, #p2)
		local v2 = p2[Smallest] - p2[BracketResult]
		local Alpha = if v2 > 0 then (p4 - p2[BracketResult]) / v2 else 0
		
		return p3[BracketResult]:Lerp(p3[Smallest], Alpha), BracketResult, Alpha
	end
end

return {
	createPoseSource = function(p2, Stub)
		local List = {}
		local UserId = if p2.target == nil then nil else p2.target.userId
		local CapturingUserId = Stub.getCapturingUserId()
		
		local function _(p3)
			-- upvalues: List (copy), Stub (copy)
			table.insert(List, function(p4)
				-- upvalues: Stub (upval), p3 (copy)
				return Stub.sampleCharacterRoot(p3, p4)
			end)
		end
		
		if UserId ~= nil then
			table.insert(List, function(p3)
				-- upvalues: Stub (copy), UserId (copy)
				return Stub.sampleCharacterRoot(UserId, p3)
			end)
		end
		if CapturingUserId ~= nil and CapturingUserId ~= UserId then
			table.insert(List, function(p3)
				-- upvalues: Stub (copy), CapturingUserId (copy)
				return Stub.sampleCharacterRoot(CapturingUserId, p3)
			end)
		end
		return {
			subjects = List,
			recordedCamera = Stub.sampleRecordedCamera,
			world = Stub.world
		}
	end,
	createStub = function(PoseSource)
		-- upvalues: bracket (copy)
		local t = {}
		local Roots = PoseSource.roots
		
		if Roots ~= nil then
			for i, root in Roots do
				local Times = {}
				local Cframes = {}
				
				for i1, value in root do
					Times[i1] = value.t
					Cframes[i1] = value.cframe
				end
				t[i] = { times = Times, cframes = Cframes }
			end
		end
		local RecordedCamera = PoseSource.recordedCamera
		local SampleRecordedCamera: ((any) -> any)? = nil
		
		if RecordedCamera ~= nil then
			local t1 = {}
			local Cframes = {}
			
			for i2, value1 in RecordedCamera do
				t1[i2] = value1.t
				Cframes[i2] = value1.cframe
			end
			SampleRecordedCamera = function(p2)
				-- upvalues: t1 (copy), Cframes (copy), bracket (upval), RecordedCamera (copy)
				local BracketResult: number = bracket(t1, p2)
				local Interpolated = nil
				local v2 = nil
				local v3 = nil
				
				if BracketResult == nil then
					Interpolated = nil
					v3 = 0
					v2 = 0
				else
					local Smallest = math.min(BracketResult + 1, #t1)
					local EntryDelta = t1[Smallest] - t1[BracketResult]
					local EntryRatio = if EntryDelta > 0 then (p2 - t1[BracketResult]) / EntryDelta else 0
					Interpolated = Cframes[BracketResult]:Lerp(Cframes[Smallest], EntryRatio)
					v3 = BracketResult
					v2 = EntryRatio
				end
				return if Interpolated == nil then nil else {
					cframe = Interpolated,
					fov = RecordedCamera[v3].fov + (RecordedCamera[math.min(v3 + 1, #RecordedCamera)].fov - RecordedCamera[v3].fov) * v2
				}
			end
		end
		return {
			getCapturingUserId = function()
				-- upvalues: PoseSource (copy)
				return PoseSource.capturingUserId
			end,
			sampleCharacterRoot = function(p2, p3)
				-- upvalues: t (copy), bracket (upval)
				local Entry = t[p2]
				
				if Entry == nil then
					return nil
				end
				local Times = Entry.times
				local Cframes = Entry.cframes
				local BracketResult: number = bracket(Times, p3)
				
				if BracketResult == nil then
					return nil
				else
					local Smallest = math.min(BracketResult + 1, #Times)
					local TimeDelta = Times[Smallest] - Times[BracketResult]
					
					return (Cframes[BracketResult]:Lerp(Cframes[Smallest], if TimeDelta > 0 then (p3 - Times[BracketResult]) / TimeDelta else 0))
				end
			end,
			sampleRecordedCamera = SampleRecordedCamera,
			world = PoseSource.world
		}
	end
}