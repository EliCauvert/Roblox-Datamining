-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local AudioDuckingFastIntsModule = require(script:FindFirstAncestor("MomentsCommon").Media.audioDuckingFastInts)

return function(Parent, TargetInstance, p1)
	-- upvalues: AudioDuckingFastIntsModule (copy)
	local p2 = p1 or {}
	local MasterVolume = if p2.masterVolume == nil then 0.2 else p2.masterVolume
	local IsEnableDucking = p2.enableDucking == true
	local MasterFader = Instance.new("AudioFader")
	MasterFader.Name = "MasterFader"
	MasterFader.Volume = MasterVolume
	MasterFader.Parent = Parent
	local Wire = Instance.new("Wire")
	Wire.SourceInstance = MasterFader
	Wire.TargetInstance = TargetInstance
	Wire.Parent = MasterFader
	local AudioCompressor = nil
	
	if IsEnableDucking then
		local CompressorParams = AudioDuckingFastIntsModule.getCompressorParams()
		local DuckCompressor = Instance.new("AudioCompressor")
		DuckCompressor.Name = "DuckCompressor"
		DuckCompressor.Threshold = CompressorParams.threshold
		DuckCompressor.Ratio = CompressorParams.ratio
		DuckCompressor.Attack = CompressorParams.attack
		DuckCompressor.Release = CompressorParams.release
		DuckCompressor.MakeupGain = CompressorParams.makeupGain
		DuckCompressor.Parent = Parent
		AudioCompressor = DuckCompressor
		local Wire1 = Instance.new("Wire")
		Wire1.SourceInstance = DuckCompressor
		Wire1.TargetInstance = MasterFader
		Wire1.Parent = DuckCompressor
	end
	local Tbl = {}
	local MasterMuted = false
	local Flag = false
	
	local function applyStem(p3) --[[ Line: 99 | Recovered 2 calls inlined by the compiler ]]
		p3.fader.Volume = if p3.muted then 0 else p3.targetVolume
	end
	
	local function removeStem(Key)
		-- upvalues: Tbl (copy)
		local Entry = Tbl[Key]
		
		if Entry then
			Tbl[Key] = nil
			Entry.fader:Destroy()
		end
	end
	
	return {
		addStem = function(Key, SourceInstance, p3, p4)
			-- upvalues: Flag (ref), Tbl (copy), Parent (copy), IsEnableDucking (copy), MasterFader (copy), AudioCompressor (ref)
			assert(not Flag, "createAudioGraph: addStem after dispose")
			assert(not Tbl[Key], `createAudioGraph: stem "{Key}" already added`)
			local p5 = p4 or "input"
			local p6 = p3 or 1
			local AudioFader = Instance.new("AudioFader")
			AudioFader.Name = `Stem_{Key}`
			AudioFader.Volume = p6
			AudioFader.Parent = Parent
			local Wire = Instance.new("Wire")
			Wire.SourceInstance = SourceInstance
			Wire.TargetInstance = AudioFader
			Wire.Parent = AudioFader
			
			if IsEnableDucking and p5 == "sidechain" then
				local Wire1 = Instance.new("Wire")
				Wire1.SourceInstance = AudioFader
				Wire1.TargetInstance = MasterFader
				Wire1.Parent = AudioFader
				local Wire2 = Instance.new("Wire")
				Wire2.SourceInstance = SourceInstance
				Wire2.TargetInstance = AudioCompressor
				Wire2.TargetName = "Sidechain"
				Wire2.Parent = AudioFader
			elseif IsEnableDucking then
				local Wire3 = Instance.new("Wire")
				Wire3.SourceInstance = AudioFader
				Wire3.TargetInstance = AudioCompressor
				Wire3.Parent = AudioFader
			else
				local Wire4 = Instance.new("Wire")
				Wire4.SourceInstance = AudioFader
				Wire4.TargetInstance = MasterFader
				Wire4.Parent = AudioFader
			end
			Tbl[Key] = { muted = false, fader = AudioFader, targetVolume = p6 }
			
			return function()
				-- upvalues: Key (copy), Tbl (upval)
				local Entry = Tbl[Key]
				
				if Entry then
					Tbl[Key] = nil
					Entry.fader:Destroy()
				end
			end
		end,
		setVolume = function(p3, TargetVolume)
			-- upvalues: Flag (ref), Tbl (copy), applyStem (copy)
			assert(not Flag, "createAudioGraph: setVolume after dispose")
			local Entry = Tbl[p3]
			assert(Entry, `createAudioGraph: no stem "{p9}"`)
			Entry.targetVolume = TargetVolume
			applyStem(Entry)
		end,
		setMuted = function(p3, Muted)
			-- upvalues: Flag (ref), Tbl (copy), applyStem (copy)
			assert(not Flag, "createAudioGraph: setMuted after dispose")
			local Entry = Tbl[p3]
			assert(Entry, `createAudioGraph: no stem "{p11}"`)
			Entry.muted = Muted
			applyStem(Entry)
		end,
		setMasterMuted = function(Value)
			-- upvalues: Flag (ref), MasterMuted (ref), MasterFader (copy), MasterVolume (copy)
			assert(not Flag, "createAudioGraph: setMasterMuted after dispose")
			MasterMuted = Value
			MasterFader.Volume = if Value then 0 else MasterVolume
		end,
		getMasterMuted = function()
			-- upvalues: MasterMuted (ref)
			return MasterMuted
		end,
		getOutput = function()
			-- upvalues: TargetInstance (copy)
			return TargetInstance
		end,
		dispose = function()
			-- upvalues: Flag (ref), Tbl (copy), AudioCompressor (ref), MasterFader (copy)
			if Flag then return end
			Flag = true
			
			for _, Value in Tbl do
				Value.fader:Destroy()
			end
			table.clear(Tbl)
			
			if AudioCompressor ~= nil then
				AudioCompressor:Destroy()
			end
			MasterFader:Destroy()
		end
	}
end