-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {
	FIRST_PERSON_THRESHOLD_DISTANCE = 5,
	HEAD_OFFSET_FORWARD_RATIO = 0.125,
	HEAD_OFFSET_HEIGHT_RATIO = 0.25
}

function Module.isVRFirstPerson(p1, p2, Scale, p3): boolean
	-- upvalues: Module (copy)
	return (p1 - p2).Magnitude <= (if p3 then Module.FIRST_PERSON_THRESHOLD_DISTANCE * Scale else Module.FIRST_PERSON_THRESHOLD_DISTANCE)
end

function Module.getThirdPersonHeadTargetPosition(p1)
	-- upvalues: Module (copy)
	return (p1 * CFrame.new(0, p1.Position.Y * Module.HEAD_OFFSET_HEIGHT_RATIO, -p1.Position.Y * Module.HEAD_OFFSET_FORWARD_RATIO)).Position
end

return Module