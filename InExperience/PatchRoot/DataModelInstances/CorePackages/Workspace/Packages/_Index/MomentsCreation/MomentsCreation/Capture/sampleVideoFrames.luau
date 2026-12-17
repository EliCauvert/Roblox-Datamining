local SharedFlagsModule = require(script:FindFirstAncestor("MomentsCreation").Parent.SharedFlags)

return function(Content, Value, Callback, p1, p2)
	-- upvalues: SharedFlagsModule (copy)
	task.spawn(function()
		-- upvalues: p2 (copy), Content (copy), p1 (copy), SharedFlagsModule (upval), Value (copy), Callback (copy)
		local Success, Result = pcall(function()
			-- upvalues: p2 (upval), Content (upval), p1 (upval), SharedFlagsModule (upval), Value (upval)
			local VideoSamplerAsync = (p2 or game:GetService("VideoService")):CreateVideoSamplerAsync(Content)
			local P1 = p1 or 0
			local List = {}
			local Largest: number = if SharedFlagsModule.FFlagMomentsTTSAudioOverlay then math.max(1, (math.floor(Value))) else math.floor(Value)
			for i = 0, Largest - 1 do
				table.insert(List, P1 + i)
			end
			return VideoSamplerAsync:GetSamplesAtTimesAsync(List)
		end)
		
		if Success then
			Callback(Result)
			
			return
		else
			Callback({})
		end
	end)
end