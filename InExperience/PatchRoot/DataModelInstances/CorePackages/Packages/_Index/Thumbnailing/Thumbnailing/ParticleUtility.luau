-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Module = {
	InstanceIsAParticleEffect = function(Object)
		return Object:IsA("ParticleEmitter") or (Object:IsA("Fire") or (Object:IsA("Smoke") or Object:IsA("Sparkles")))
	end
}

local function recurFastForwardParticles(Object)
	-- upvalues: Module (copy), recurFastForwardParticles (copy)
	if Module.InstanceIsAParticleEffect(Object) then
		Object:FastForward(240)
	end
	for _, Child in Object:GetChildren() do
		recurFastForwardParticles(Child)
	end
end

function Module.FastForwardParticles(p1)
	-- upvalues: recurFastForwardParticles (copy)
	recurFastForwardParticles(p1)
end

local function findNearestBasePart(p1)
	local Parent = p1.Parent
	local PrimaryPart = nil
	local Handle = nil
	while Parent do
		if Parent:IsA("BasePart") then
			return Parent
		end
		if Parent:IsA("Tool") then
			Handle = Parent:FindFirstChild("Handle")
			
			if Handle and Handle:IsA("BasePart") then
				return Handle
			end
		end
		if Parent:IsA("Model") then
			PrimaryPart = Parent.PrimaryPart
			
			if PrimaryPart then
				return PrimaryPart
			end
		end
		Parent = Parent.Parent
	end
	return nil
end

local function recurReparentOrphanedEffects(Object)
	-- upvalues: Module (copy), findNearestBasePart (copy), recurReparentOrphanedEffects (copy)
	if Module.InstanceIsAParticleEffect(Object) then
		local Parent = Object.Parent
		
		if Parent and not Parent:IsA("BasePart") and not Parent:IsA("Attachment") then
			local NearestBasePart = findNearestBasePart(Object)
			
			if NearestBasePart then
				Object.Parent = NearestBasePart
			end
		end
	else
		for _, Child in Object:GetChildren() do
			recurReparentOrphanedEffects(Child)
		end
	end
end

function Module.ReparentOrphanedParticleEffects(p2)
	-- upvalues: recurReparentOrphanedEffects (copy)
	recurReparentOrphanedEffects(p2)
end

return Module