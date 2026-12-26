-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local Frozen = table.freeze({
	jumpDistance = math.huge,
	frequency = 2.5,
	approachDistance = 1,
	landingDistance = 1
})

local function isFar(JumpDistance, Value: number, Scale): boolean --[[ Line: 65 | Recovered 2 calls inlined by the compiler ]]
	return JumpDistance * Scale < math.abs(Value)
end

local function assertPositive(p1: number, p2, p3, p4)
	assert(p1 == nil or type(p1) == "number" and p1 > 0 and (p4 or p1 < math.huge), `{p3}: {p2} must be a positive number`)
end

local function assertNonNegative(p1: number, p2, p3)
	assert(p1 == nil or type(p1) == "number" and p1 >= 0 and p1 < math.huge, `{p3}: {p2} must be a finite non-negative number`)
end

local Data = {
	defaults = Frozen,
	isAtRest = function(p1, p2, Value: number): boolean
		return math.abs(p2 - p1) < 0.5 and math.abs(Value) < 10
	end,
	validate = function(p1, p2)
		if p1 ~= nil then
			local JumpDistance: number = p1.jumpDistance
			assert(JumpDistance == nil or type(JumpDistance) == "number" and JumpDistance > 0, `{p2}: jumpDistance must be a positive number`)
			local Frequency: number = p1.frequency
			assert(Frequency == nil or type(Frequency) == "number" and Frequency > 0 and Frequency < math.huge, `{p2}: frequency must be a positive number`)
			local CruiseSpeed: number = p1.cruiseSpeed
			assert(CruiseSpeed == nil or type(CruiseSpeed) == "number" and CruiseSpeed > 0 and CruiseSpeed < math.huge, `{p2}: cruiseSpeed must be a positive number`)
			local ApproachDistance: number = p1.approachDistance
			assert(ApproachDistance == nil or type(ApproachDistance) == "number" and ApproachDistance >= 0 and ApproachDistance < math.huge, `{p2}: approachDistance must be a finite non-negative number`)
			local LandingDistance: number = p1.landingDistance
			assert(LandingDistance == nil or type(LandingDistance) == "number" and LandingDistance >= 0 and LandingDistance < math.huge, `{p2}: landingDistance must be a finite non-negative number`)
		end
	end,
	resolve = function(p1, p2)
		-- upvalues: Frozen (copy)
		local p3 = p1 or {}
		local p4 = p2 or {}
		local Frequency = p3.frequency or (p4.frequency or 2.5)
		
		return (table.freeze({
			jumpDistance = p3.jumpDistance or (p4.jumpDistance or Frozen.jumpDistance),
			frequency = Frequency,
			approachDistance = p3.approachDistance or (p4.approachDistance or Frozen.approachDistance),
			cruiseSpeed = p3.cruiseSpeed or (p4.cruiseSpeed or math.tau * Frequency),
			landingDistance = p3.landingDistance or (p4.landingDistance or Frozen.landingDistance)
		}))
	end,
	start = function(p1, p2, p3, Velocity, Profile)
		-- upvalues: isFar (copy)
		local IsFar: boolean = isFar(Profile.jumpDistance, p2 - p1, p3)
		
		return {
			approached = 0,
			phase = if IsFar then "approach" else "land",
			velocity = Velocity,
			profile = Profile,
			angularFrequency = math.tau * Profile.frequency
		}
	end
}

local function land(p1, p2, p3, Scale) --[[ Line: 128 | Recovered 1 call inlined by the compiler ]]
	local AngularFrequency = p1.angularFrequency
	local A = p2 - p3
	local Velocity = p1.velocity
	local NewVelocity = Velocity + AngularFrequency * A
	local Exponential = math.exp(-AngularFrequency * Scale)
	p1.velocity = (Velocity - AngularFrequency * NewVelocity * Scale) * Exponential
	
	return p3 + (A + NewVelocity * Scale) * Exponential
end

local function approach(p1, p2: number, Sign, Scale, Scale1): number --[[ Line: 139 | Recovered 1 call inlined by the compiler ]]
	local AngularFrequency: number = p1.angularFrequency
	local ScaledSign = Sign * p1.profile.cruiseSpeed * Scale
	local Velocity = p1.velocity
	local Exponential = math.exp(AngularFrequency * -2 * Scale1)
	p1.velocity = ScaledSign + (Velocity - ScaledSign) * Exponential
	local Value = ScaledSign * Scale1 + (Velocity - ScaledSign) * (1 - Exponential) / (AngularFrequency * 2)
	p1.approached += math.abs(Value)
	
	return p2 + Value
end

function Data.step(p1, p2: number, p3: number, p4, p5: number)
	-- upvalues: Data (copy), land (copy), approach (copy), isFar (copy)
	assert(p5 >= 0 and p5 < math.huge, "ScrollMotion: dt must be a finite non-negative number")
	local Value = p3 - p2
	local Profile = p1.profile
	
	if p1.phase == "approach" then
		if isFar(Profile.jumpDistance, Value, p4) then
			if Profile.approachDistance * p4 <= p1.approached then
				p2 = p3 - math.sign(Value) * math.min(math.abs(Value), (math.max(Profile.landingDistance * p4, math.abs(p1.velocity) / p1.angularFrequency)))
				p1.phase = "land"
			else
				return approach(p1, p2, math.sign(Value), p4, p5), false
			end
		else
			p1.phase = "land"
		end
	end
	local LandResult: number = land(p1, p2, p3, p5)
	
	if Data.isAtRest(LandResult, p3, p1.velocity) then
		p1.velocity = 0
		
		return p3, true
	else
		return LandResult, false
	end
end

return table.freeze(Data)