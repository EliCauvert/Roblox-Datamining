-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("DictationCore").Parent.React)

return function(SourceInstance)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: SourceInstance (copy), UseRefResult (copy)
		if not SourceInstance then return end
		local WaveformAnalyzer = Instance.new("AudioAnalyzer")
		WaveformAnalyzer.SpectrumEnabled = false
		WaveformAnalyzer.Name = "WaveformAnalyzer"
		WaveformAnalyzer.Parent = SourceInstance.Parent
		UseRefResult.current = WaveformAnalyzer
		local Wire = Instance.new("Wire")
		Wire.SourceInstance = SourceInstance
		Wire.TargetInstance = WaveformAnalyzer
		Wire.Parent = SourceInstance.Parent
		
		return function()
			-- upvalues: Wire (copy), WaveformAnalyzer (copy), UseRefResult (upval)
			Wire:Destroy()
			WaveformAnalyzer:Destroy()
			UseRefResult.current = nil
		end
	end, { SourceInstance })
	
	return UseRefResult
end