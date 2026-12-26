-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GetFFlagMomentsTTSAudioOverlayModule = require(script:FindFirstAncestor("MomentsCreation").Flags.GetFFlagMomentsTTSAudioOverlay)

return function(Content, Value, Callback, p1, p2)
	-- upvalues: GetFFlagMomentsTTSAudioOverlayModule (copy)
	task.spawn(function()
		-- upvalues: p2 (copy), Content (copy), p1 (copy), GetFFlagMomentsTTSAudioOverlayModule (upval), Value (copy), Callback (copy)
		local Success, Result = pcall(function()
			-- upvalues: p2 (upval), Content (upval), p1 (upval), GetFFlagMomentsTTSAudioOverlayModule (upval), Value (upval)
			local VideoSamplerAsync = (p2 or game:GetService("VideoService")):CreateVideoSamplerAsync(Content)
			local p3 = p1 or 0
			local List = {}
			local Largest: number = if GetFFlagMomentsTTSAudioOverlayModule then math.max(1, (math.floor(Value))) else math.floor(Value)
			for i = 0, Largest - 1 do
				table.insert(List, p3 + i)
			end
			return VideoSamplerAsync:GetSamplesAtTimesAsync(List)
		end)
		
		if Success then
			Callback(Result)
		else
			Callback({})
		end
	end)
end