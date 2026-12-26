-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {
	CalculateTargetCFrame = function(CF): CFrame
		local UpVector = if math.abs(CF.LookVector.Y) > 0.9 then CF.UpVector else CF.LookVector
		
		return CFrame.lookAt(CF.Position, CF.Position + Vector3.new(UpVector.X, 0, UpVector.Z).Unit)
	end,
	AdjustTargetCFrameWithExtents = function(TargetCFrame, p1, p2)
		return TargetCFrame + (TargetCFrame - TargetCFrame.Position) * ((p1 + p2) / 2)
	end
}

function Module.CalculateTargetCFrameWithExtents(CF, p1, p2)
	-- upvalues: Module (copy)
	return Module.AdjustTargetCFrameWithExtents(Module.CalculateTargetCFrame(CF), p1, p2)
end

return Module