-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)
local Count = 0
local v1 = nil
local v2 = nil
local T = {}
local T1 = {}

local function dropLapsed(List)
	-- upvalues: ConstantsModule (copy)
	while #List > 0 and ConstantsModule.CaptureSaveTimeout < os.clock() - List[1].expectedAt do
		table.remove(List, 1)
	end
end

local function expectSave(List, CaptureGeneration) --[[ Line: 33 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: dropLapsed (copy)
	dropLapsed(List)
	table.insert(List, {
		captureGeneration = CaptureGeneration,
		expectedAt = os.clock()
	})
end

return {
	startScreenshot = function(): number
		-- upvalues: Count (ref), v1 (ref), T (copy), dropLapsed (copy), expectSave (copy)
		Count += 1
		v1 = Count
		local CaptureGeneration: number = Count
		expectSave(T, CaptureGeneration)
		
		return Count
	end,
	getLatestScreenshot = function()
		-- upvalues: v1 (ref)
		return v1
	end,
	startRecording = function(): number
		-- upvalues: Count (ref), v2 (ref)
		Count += 1
		v2 = Count
		
		return Count
	end,
	endRecording = function()
		-- upvalues: v2 (ref), T1 (copy), dropLapsed (copy), expectSave (copy)
		local CaptureGeneration = v2
		v2 = nil
		expectSave(T1, CaptureGeneration)
		
		return CaptureGeneration
	end,
	takeExpectedSave = function(p1)
		-- upvalues: T1 (copy), T (copy), dropLapsed (copy)
		local T2 = if p1 then T1 else T
		dropLapsed(T2)
		local Removed = table.remove(T2, 1)
		
		return if Removed then Removed.captureGeneration else nil
	end
}