-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local WaveformModule = require(script.Parent.Parent.Waveform)
local _ = require(script.Parent.useTranscribedSamples)
local Binding = ReactModule.createBinding({})

local function isItemTranscribed(List, p1): boolean
	for _, Value in List do
		if Value.startIdx <= p1 and p1 <= Value.endIdx then
			return true
		end
	end
	return false
end

local function fadeInTransparency(Age, FadeInTicks): number --[[ Line: 43 | Recovered 2 calls inlined by the compiler ]]
	return if FadeInTicks <= Age then 0 else 1 - Age / FadeInTicks
end

local function compositeWithFade(Transparency: number, Fade): number --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	return Transparency + Fade * (1 - Transparency)
end

return ReactModule.memo(function(p2)
	-- upvalues: UseTokensFunction (copy), Binding (copy), ReactModule (copy), WaveformModule (copy), fadeInTransparency (copy), compositeWithFade (copy)
	local UseTokensResult = UseTokensFunction()
	local EmphasisColor3 = UseTokensResult.Color.Content.Emphasis.Color3
	local MutedColor3 = UseTokensResult.Color.Content.Muted.Color3
	local SuccessColor3 = UseTokensResult.Color.System.Success.Color3
	local TranscribedSamplesBinding = p2.transcribedSamplesBinding or Binding
	local TransparencyValue = p2.transparencyValue
	local FadeInTicks = p2.fadeInTicks or 10
	
	return ReactModule.createElement(WaveformModule, {
		isActive = p2.isActive,
		audioDeviceInput = p2.audioDeviceInput,
		onSample = p2.onSample,
		bindBarStyle = ReactModule.useCallback(function(Sample)
			-- upvalues: TranscribedSamplesBinding (copy), TransparencyValue (copy), ReactModule (upval), MutedColor3 (copy), SuccessColor3 (copy), FadeInTicks (copy), EmphasisColor3 (copy), fadeInTransparency (upval), compositeWithFade (upval)
			local Data = { sample = Sample, transcribed = TranscribedSamplesBinding }
			
			if TransparencyValue ~= nil then
				Data.fade = TransparencyValue
			end
			return ReactModule.joinBindings(Data):map(function(p3)
				-- upvalues: MutedColor3 (upval), SuccessColor3 (upval), FadeInTicks (upval), EmphasisColor3 (upval), fadeInTransparency (upval), compositeWithFade (upval)
				local Sample = p3.sample
				local Transcribed = p3.transcribed
				local Color = nil
				local Transparency = nil
				
				if Sample.age == nil then
					Color = MutedColor3
					Transparency = 0.85
				else
					local ItemIdx = Sample.itemIdx
					local Flag = false
					
					for _, Value in Transcribed do
						if Value.startIdx <= ItemIdx and ItemIdx <= Value.endIdx then
							Flag = true
							break
						end
					end
					if Flag then
						Color = SuccessColor3
						local Age = Sample.age
						Transparency = fadeInTransparency(Age, FadeInTicks)
					else
						Color = EmphasisColor3
						local Age = Sample.age
						Transparency = fadeInTransparency(Age, FadeInTicks)
					end
				end
				if p3.fade ~= nil then
					Transparency = <UNKNOWN>
				end
				return { color = Color, transparency = Transparency }
			end)
		end, {
			EmphasisColor3, MutedColor3, SuccessColor3, TranscribedSamplesBinding,
			TransparencyValue, FadeInTicks
		})
	})
end)