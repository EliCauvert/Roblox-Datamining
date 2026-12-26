-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

return {
	start = function(p1)
		local v1 = nil
		local ScreenContextReplayingConnection = nil
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy), ScreenContextReplayingConnection (ref), v1 (ref)
			local p2 = p1 or game:GetService("ExperienceStateRecordingService")
			
			if p2 ~= nil then
				ScreenContextReplayingConnection = p2.ScreenContextReplaying:Connect(function(p3, p4, p5, _, _, _, _)
					-- upvalues: v1 (upval)
					if typeof(p3) == "Rect" and typeof(p4) == "Vector2" and typeof(p5) == "Vector2" then
						local VectorDelta = Vector2.new(p3.Width, p3.Height) - p4 - p5
						v1 = if VectorDelta.X >= 16 and VectorDelta.Y >= 16 then VectorDelta else nil
					end
				end)
			end
		end)
		
		if not Success then
			warn("[AIMALIGN] recorded screen context event unavailable: " .. tostring(Result))
		end
		return {
			getViewportSize = function()
				-- upvalues: v1 (ref)
				return v1
			end,
			reset = function()
				-- upvalues: v1 (ref)
				v1 = nil
			end,
			stop = function()
				-- upvalues: ScreenContextReplayingConnection (ref), v1 (ref)
				if ScreenContextReplayingConnection ~= nil then
					ScreenContextReplayingConnection:Disconnect()
					ScreenContextReplayingConnection = nil
				end
				v1 = nil
			end
		}
	end
}