-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local List = {
	Vector3.new(1, 1, 1), Vector3.new(1, 1, -1), Vector3.new(1, -1, 1),
	Vector3.new(1, -1, -1), Vector3.new(-1, 1, 1), Vector3.new(-1, 1, -1),
	Vector3.new(-1, -1, 1), Vector3.new(-1, -1, -1)
}

local function isCharacter(Model: Model): boolean --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
	return Model:IsA("Model") and Model:FindFirstChildOfClass("Humanoid") ~= nil
end

return function(p1)
	-- upvalues: List (copy), isCharacter (copy)
	local Position = p1.cameraCFrame.Position
	local Inverted = p1.cameraCFrame:Inverse()
	local RadiansFovMargin = math.rad(p1.fovMargin)
	local RadiansFieldOfView = math.rad(p1.fieldOfView * 0.5)
	local AtanResult = math.atan(math.tan(RadiansFieldOfView) * p1.aspect)
	local Tangent = math.tan((math.min(RadiansFieldOfView + RadiansFovMargin, 1.53588974175501)))
	local Tangent1 = math.tan((math.min(AtanResult + RadiansFovMargin, 1.53588974175501)))
	
	local function isInView(p2): boolean
		-- upvalues: List (upval), Inverted (copy), Tangent1 (copy), Tangent (copy), p1 (copy), Position (copy)
		local ScaledSize = p2.Size * 0.5
		local _CFrame = p2.CFrame
		local Count = 0
		local Count1 = 0
		local Count2 = 0
		local Count3 = 0
		local Count4 = 0
		local Count5 = 0
		
		for _, Value in List do
			local ScaledInverted = Inverted * (_CFrame * (ScaledSize * Value))
			local Negated = -ScaledInverted.Z
			local ScaledNegated = Negated * Tangent1
			local ScaledNegated1 = Negated * Tangent
			
			if Negated <= 0 then
				Count += 1
			end
			if p1.maxDepth < Negated then
				Count1 += 1
			end
			if ScaledNegated < ScaledInverted.X then
				Count2 += 1
			end
			if ScaledNegated < -ScaledInverted.X then
				Count3 += 1
			end
			if ScaledNegated1 < ScaledInverted.Y then
				Count4 += 1
			end
			if ScaledNegated1 < -ScaledInverted.Y then
				Count5 += 1
			end
		end
		local CountList = #List
		
		return not (Count == CountList or (Count1 == CountList or (Count2 == CountList or (Count3 == CountList or (Count4 == CountList or Count5 == CountList))))) or (p2.Position - Position).Magnitude - ScaledSize.Magnitude <= p1.nearRadius
	end
	
	local function nearestCharacter(p3)
		-- upvalues: p1 (copy), isCharacter (upval)
		local Parent = p3.Parent
		while Parent ~= nil and Parent ~= p1.root do
			if isCharacter(Parent) then
				return Parent
			end
			Parent = Parent.Parent
		end
		return nil
	end
	
	local List1 = {}
	local Keys = {}
	local T = {}
	
	local function addCharacter(LocalCharacter) --[[ Line: 117 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (copy), Keys (copy)
		if not T[LocalCharacter] then
			T[LocalCharacter] = true
			table.insert(Keys, LocalCharacter)
		end
	end
	
	if p1.localCharacter ~= nil then
		local LocalCharacter = p1.localCharacter
		addCharacter(LocalCharacter)
	end
	for _, Descendant in p1.root:GetDescendants() do
		if Descendant:IsA("BasePart") and not Descendant:IsA("Terrain") and isInView(Descendant) then
			local NearestCharacterResult = nearestCharacter(Descendant)
			
			if NearestCharacterResult == nil then
				T[Descendant] = true
				table.insert(List1, Descendant)
			else
				addCharacter(NearestCharacterResult)
			end
		end
	end
	local function isUnderCandidate(p4): boolean --[[ Line: 143 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p1 (copy), T (copy)
		local Parent = p4.Parent
		while Parent ~= nil and Parent ~= p1.root do
			if T[Parent] then
				return true
			end
			Parent = Parent.Parent
		end
		return false
	end
	
	local LooseParts = {}
	
	for _, Value in List1 do
		local IsUnderCandidate: boolean = isUnderCandidate(Value)
		if not IsUnderCandidate then
			table.insert(LooseParts, Value)
		end
	end
	local Characters = {}
	
	for _, Key in Keys do
		local IsUnderCandidate: boolean = isUnderCandidate(Key)
		if not IsUnderCandidate then
			table.insert(Characters, Key)
		end
	end
	return { looseParts = LooseParts, characters = Characters }
end