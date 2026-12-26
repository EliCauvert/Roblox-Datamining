-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local ReactModule = require(MomentsCreationFlow.Parent.React)
local UseEffectFunction = ReactModule.useEffect
local ConstantsModule = require(MomentsCreationFlow.Constants)
local LocalPlayer = game:GetService("Players").LocalPlayer
local SegmentSelectorWidth = ConstantsModule.AudioWaveform.SegmentSelectorWidth
local WaveformWidth = ConstantsModule.AudioWaveform.WaveformWidth
local WaveformPadding = ConstantsModule.AudioWaveform.WaveformPadding

local function assetIdAsContent(p1): string --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	return `rbxassetid://{p1}`
end

local function normalizeWaveform(WaveformAsync)
	local Largest = 0
	local Largests = {}
	
	for _, Value in WaveformAsync do
		local Largest1 = math.max(0, Value)
		table.insert(Largests, Largest1)
		Largest = math.max(Largest, Largest1)
	end
	if Largest == 0 then
		return Largests
	end
	local List = {}
	
	for _, Largest2 in Largests do
		table.insert(List, Largest2 / Largest)
	end
	return List
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), SegmentSelectorWidth (copy), WaveformWidth (copy), WaveformPadding (copy), UseEffectFunction (copy), LocalPlayer (copy), normalizeWaveform (copy), assetIdAsContent (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseRefResult = ReactModule.useRef(nil)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SegmentSelectorWidth (upval), WaveformWidth (upval), WaveformPadding (upval), p2 (copy)
		return SegmentSelectorWidth / (WaveformWidth + WaveformPadding) / p2
	end, { p2 })
	local UseMemoResult1 = ReactModule.useMemo(function(): string
		-- upvalues: p1 (copy), assetIdAsContent (upval)
		return assetIdAsContent(p1)
	end, { p1 })
	UseEffectFunction(function()
		-- upvalues: UseMemoResult1 (copy), UseRefResult (copy), LocalPlayer (upval)
		local AudioWaveform = Instance.new("Folder")
		AudioWaveform.Name = "AudioWaveform"
		local AudioPlayer = Instance.new("AudioPlayer")
		AudioPlayer.Asset = UseMemoResult1
		AudioPlayer.Parent = AudioWaveform
		UseRefResult.current = AudioPlayer
		AudioWaveform.Parent = LocalPlayer:WaitForChild("PlayerGui")
		
		return function()
			-- upvalues: AudioWaveform (copy)
			AudioWaveform:Destroy()
		end
	end, { p1, p2 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseMemoResult (copy), UseStateResult2 (copy), normalizeWaveform (upval)
		local Current = UseRefResult.current
		
		if Current and Current.IsReady then
			task.spawn(function()
				-- upvalues: Current (copy), UseMemoResult (upval), UseStateResult2 (upval), normalizeWaveform (upval)
				UseStateResult2((normalizeWaveform((Current:GetWaveformAsync(NumberRange.new(0, Current.TimeLength), UseMemoResult * Current.TimeLength)))))
			end)
		end
	end, {})
	UseEffectFunction(function()
		-- upvalues: UseRefResult (copy), UseResult (copy)
		local Current = UseRefResult.current
		local Connections = {}
		
		if Current then
			table.insert(Connections, Current:GetPropertyChangedSignal("IsReady"):Connect(UseResult))
		end
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, {})
	
	return UseStateResult
end