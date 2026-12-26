-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.6ms ]]

local TnSAvatarIdentification = script:FindFirstAncestor("TnSAvatarIdentification")
local GetFIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredthsModule = require(TnSAvatarIdentification.Flags.GetFIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredths)
local GetFIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercentModule = require(TnSAvatarIdentification.Flags.GetFIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercent)
local GetFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModule = require(TnSAvatarIdentification.Flags.GetFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercent)
local Players = game:GetService("Players")
local Parent = TnSAvatarIdentification.Parent
local GetFFlagGetHumanoidDescriptionUpdatesV2EFunction = require(Parent.SharedFlags).GetFFlagGetHumanoidDescriptionUpdatesV2E
local GetHumanoidDescriptionModule = require(Parent.GetHumanoidDescription)
local IdentificationUtilsModule = require(script.Parent.IdentificationUtils)
local FIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredthsModuleRatio = GetFIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredthsModule() / 100
local FIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio = GetFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModule() / 100
local FIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercentModuleRatio = GetFIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercentModule() / 100

function getBBCorners(CF, Vector)
	local Buffer = table.create(8)
	local XVector = CF.XVector
	local YVector = CF.YVector
	local ZVector = CF.ZVector
	local Index = 1
	
	for i = -0.5, 0.5 do
		local ScaledXVector = XVector * i * Vector.X
		
		for i1 = -0.5, 0.5 do
			local ScaledYVector = YVector * i1 * Vector.Y
			
			for i2 = -0.5, 0.5 do
				Buffer[Index] = CF.Position + ScaledXVector + ScaledYVector + ZVector * i2 * Vector.Z
				Index += 1
			end
		end
	end
	return Buffer
end

local NewFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio = FIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio + 1
local Negated = -FIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio

local function v13(Vector): boolean --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio (copy), Negated (copy)
	return NewFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio < Vector.Y or (Vector.Y < Negated or (NewFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio < Vector.X or Vector.X < Negated))
end

local Config = {
	total = 0,
	offScreenDiscardCount = 0,
	tooCloseDiscardCount = 0,
	wasSkipped = false
}

function getCoveringPolygon(List, p1, p2)
	-- upvalues: Config (copy), IdentificationUtilsModule (copy), FIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredthsModuleRatio (copy), NewFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercentModuleRatio (copy), Negated (copy), FIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercentModuleRatio (copy), v13 (copy)
	if #List == 0 then
		return {}, Config
	end
	local List1 = {}
	
	for _, Value in ipairs(List) do
		local Target = Value.target
		
		for _, Value1 in getBBCorners(Target.ExtentsCFrame, Target.ExtentsSize) do
			table.insert(List1, Value1)
		end
	end
	local T = {}
	local TooCloseDiscardCount = 0
	local OffScreenDiscardCount = 0
	assert(p2, "getCoveringPolygon requires viewportInfo")
	
	for _, Value2 in ipairs(List1) do
		local WorldToFullViewportPointNormalizedResult, WorldToFullViewportPointNormalizedResult2, _ = IdentificationUtilsModule.worldToFullViewportPointNormalized(Value2, p1, p2)
		
		if WorldToFullViewportPointNormalizedResult2 < FIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredthsModuleRatio then
			TooCloseDiscardCount += 1
		elseif v13(WorldToFullViewportPointNormalizedResult) then
			OffScreenDiscardCount += 1
		else
			T[#T + 1] = WorldToFullViewportPointNormalizedResult
		end
	end
	local Data = {
		wasSkipped = false,
		total = #List1,
		offScreenDiscardCount = OffScreenDiscardCount,
		tooCloseDiscardCount = TooCloseDiscardCount
	}
	
	if FIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercentModuleRatio < (TooCloseDiscardCount + OffScreenDiscardCount) / #List1 then
		Data.wasSkipped = true
		
		return {}, Data
	else
		return getConvexHull(T), Data
	end
end

function getDistanceAlongCamLookVector(p3, p4)
	local _CFrame = p4.CFrame
	
	return ((p3.Position - _CFrame.Position):Dot(_CFrame.LookVector))
end

function getVisibleParts(p3, Player, FilterDescendantsInstances)
	local Position = p3.CFrame.Position
	local Character = Player.Character
	
	if not Character or not Character.Parent then
		return 0, {}
	end
	local Children = Character:GetChildren()
	local RaycastParams1 = RaycastParams.new()
	RaycastParams1.FilterType = Enum.RaycastFilterType.Exclude
	RaycastParams1.FilterDescendantsInstances = FilterDescendantsInstances
	RaycastParams1.IgnoreWater = true
	local Count = 0
	local List = {}
	
	for _, Part in ipairs(Children) do
		if Part:IsA("BasePart") then
			Count += 1
			local RaycastResult = workspace:Raycast(Position, Part.CFrame.Position - Position, RaycastParams1)
			
			if RaycastResult and RaycastResult.Instance:IsDescendantOf(Character) then
				table.insert(List, { result = RaycastResult, target = Part })
			end
		end
	end
	return Count, List
end

local function counterclockwise(p4, p5, p6)
	return (p5 - p4):Cross(p6 - p5)
end

function getConvexHull(Entry)
	if #Entry <= 2 then
		return {}
	end
	local List = {}
	local Entry1 = Entry[1]
	local List1 = {}
	
	for i = 2, #Entry do
		local Entry2 = Entry[i]
		
		if Entry2.Y < Entry1.Y or Entry2.Y == Entry1.Y and Entry2.X < Entry1.X then
			Entry1 = Entry2
		end
	end
	table.insert(List, Entry1)
	
	local function angleFromLowest(Vector): number --[[ Line: 203 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Entry1 (ref)
		local VectorDelta = Vector - Entry1
		
		return (math.atan2(VectorDelta.Y, VectorDelta.X))
	end
	
	for _, Vector in ipairs(Entry) do
		if Vector ~= Entry1 then
			table.insert(List1, (Vector3.new(Vector.X, Vector.Y, angleFromLowest(Vector))))
		end
	end
	table.sort(List1, function(A, B): boolean
		-- upvalues: Entry1 (ref)
		return if A.Z == B.Z then (Vector2.new(A.X, A.Y) - Entry1).Magnitude < (Vector2.new(B.X, B.Y) - Entry1).Magnitude else A.Z < B.Z
	end)
	local Vectors = {}
	local Item = List1[1]
	
	for i = 2, #List1 do
		local Item1 = List1[i]
		
		if Item.Z == Item1.Z then
			Item = Item1
		else
			table.insert(Vectors, Vector2.new(Item.X, Item.Y))
			Item = Item1
		end
	end
	table.insert(Vectors, Vector2.new(Item.X, Item.Y))
	
	if #Vectors == 1 then
		return {}
	end
	table.insert(List, Vectors[1])
	table.insert(List, Vectors[2])
	
	for i = 3, #Vectors do
		local Vector = Vectors[i]
		while #List > 1 do
			local Item2 = List[#List]
			
			if not ((Item2 - List[#List - 1]):Cross(Vector - Item2) <= 0) then break end
			table.remove(List)
		end
		table.insert(List, Vector)
	end
	return List
end

function projectVertices(List, p4, Scale)
	local BestdotProduct = math.huge
	local BestdotProduct1 = -math.huge
	
	for _, Value in ipairs(List) do
		local DotProduct = (Value * Scale):Dot(p4)
		
		if DotProduct < BestdotProduct then
			BestdotProduct = DotProduct
		end
		if BestdotProduct1 < DotProduct then
			BestdotProduct1 = DotProduct
		end
	end
	return BestdotProduct, BestdotProduct1
end

function projectCircle(p5, Scale, Direction)
	local ScaledUnit = Direction.Unit * Scale
	local Vector = p5 - ScaledUnit
	local DotProduct = (p5 + ScaledUnit):Dot(Direction)
	local DotProduct1 = Vector:Dot(Direction)
	
	if DotProduct1 < DotProduct then
		local Temp = DotProduct
		DotProduct = DotProduct1
		DotProduct1 = Temp
	end
	return DotProduct, DotProduct1
end

function getClosestPoint(Vector, List, Scale): number
	local BestKey = -1
	local BestsquareRoot = math.huge
	
	for i, Value in ipairs(List) do
		local ScaledScale = Value * Scale
		local SquareRoot = math.sqrt(math.pow(ScaledScale.X - Vector.X, 2) + math.pow(ScaledScale.Y - Vector.Y, 2))
		
		if SquareRoot < BestsquareRoot then
			BestsquareRoot = SquareRoot
			BestKey = i
		end
	end
	return BestKey
end

function intersectCirclePolygon(p5, p6, List, p7): boolean
	for i, _ in ipairs(List) do
		local ItemDelta = List[i % #List + 1] * p7 - List[i] * p7
		local Direction = Vector2.new(ItemDelta.Y, -ItemDelta.X).Unit
		local ProjectVerticesResult, ProjectVerticesResult2 = projectVertices(List, Direction, p7)
		local ProjectCircleResult, ProjectCircleResult2 = projectCircle(p5, p6, Direction)
		
		if ProjectCircleResult2 <= ProjectVerticesResult or ProjectVerticesResult2 <= ProjectCircleResult then
			return false
		end
	end
	local ClosestPoint = getClosestPoint(p5, List, p7)
	
	if ClosestPoint == -1 then
		return false
	else
		local Direction = (List[ClosestPoint] - p5).Unit
		local ProjectVerticesResult1, ProjectVerticesResult2_1 = projectVertices(List, Direction, p7)
		local ProjectCircleResult1, ProjectCircleResult2_1 = projectCircle(p5, p6, Direction)
		
		return not (ProjectCircleResult2_1 <= ProjectVerticesResult1 or ProjectVerticesResult2_1 <= ProjectCircleResult1)
	end
end

function intersectCircleBox(Vector, p8, Vector1, Vector4, _): boolean
	local X = Vector.X
	local Y = Vector.Y
	local X1 = X
	local Y1 = Y
	local X2 = Vector1.X
	local Y2 = Vector1.Y
	local XDelta = Vector4.X - Vector1.X
	local YDelta = Vector4.Y - Vector1.Y
	
	if X < X2 then
		X1 = X2
	elseif X2 + XDelta < X then
		X1 = X2 + XDelta
	end
	if Y < Y2 then
		Y1 = Y2
	elseif Y2 + YDelta < Y then
		Y1 = Y2 + YDelta
	end
	local XDelta1 = X - X1
	local YDelta1 = Y - Y1
	
	return math.sqrt(XDelta1 * XDelta1 + YDelta1 * YDelta1) <= p8
end

return {
	getAvatarsForRegion = function(List, Scale, Scale1, p8, p9)
		local Players = {}
		local Enabled = p9 < p8
		local X = if Enabled then p8 / p9 else p9 / p8
		local _Vector2: Vector2 = if Enabled then Vector2.new(X, 1) else Vector2.new(1, X)
		
		for _, Value in pairs(List) do
			if intersectCircleBox(Scale * _Vector2, Scale1 * X, Value.boundingBox.min * _Vector2, Value.boundingBox.max * _Vector2, _Vector2) and #Value.convexHull >= 3 and intersectCirclePolygon(Scale * _Vector2, Scale1 * X, Value.convexHull, _Vector2) then
				Players[Value.player.UserId] = Value.player
			end
		end
		return Players
	end,
	getAvatarsForPoint = function(List, Vector)
		local Players = {}
		
		for _, Value in pairs(List) do
			local BoundingBox = Value.boundingBox
			
			if not (Vector.X < BoundingBox.min.X or Vector.Y < BoundingBox.min.Y or BoundingBox.max.X < Vector.X or BoundingBox.max.Y < Vector.Y) then
				local ConvexHull = Value.convexHull
				
				if #ConvexHull >= 3 then
					local ConvexHullEntry = ConvexHull[#ConvexHull]
					local Enabled = true
					local Enabled1 = true
					
					for _, Value1 in ipairs(ConvexHull) do
						local CrossProduct: number = (Value1 - ConvexHullEntry):Cross(Vector - ConvexHullEntry)
						Enabled1 = Enabled1 and CrossProduct <= 0
						Enabled = Enabled and CrossProduct >= 0
						ConvexHullEntry = Value1
					end
					if Enabled or Enabled1 then
						Players[Value.player.UserId] = Value.player
					end
				end
			end
		end
		return Players
	end,
	getVisibleAvatars = function(p10, p11)
		-- upvalues: Players (copy), IdentificationUtilsModule (copy), GetFFlagGetHumanoidDescriptionUpdatesV2EFunction (copy), GetHumanoidDescriptionModule (copy)
		local Players1 = Players:GetPlayers()
		local Config = { totalPlayers = 0, checkedPlayers = 0, duration = 0 }
		local CurrentCamera = workspace.CurrentCamera
		
		if not CurrentCamera then
			return {}, Config
		end
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer then
			return {}, Config
		end
		local Character = LocalPlayer.Character
		local LocalCharacterPosition = nil
		local Characters = {}
		
		if Character then
			LocalCharacterPosition = IdentificationUtilsModule.getLocalCharacterPosition(Character) or CurrentCamera.CFrame.Position
			
			if IdentificationUtilsModule.shouldIgnoreLocalCharacter(Character) then
				Characters[#Characters + 1] = Character
			end
		else
			LocalCharacterPosition = CurrentCamera.CFrame.Position
		end
		local ViewportInfo = IdentificationUtilsModule.getViewportInfo()
		Config.viewportInfo = ViewportInfo
		local T = {}
		local ClockTime = os.clock()
		Config.totalPlayers = #Players1 - 1
		
		local function v106() --[[ Line: 535 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Config (copy), ClockTime (copy)
			Config.duration = os.clock() - ClockTime
			
			return Config
		end
		
		local function _(): boolean
			-- upvalues: p11 (copy), ClockTime (copy)
			return (if p11 then p11 else 0.5) < os.clock() - ClockTime
		end
		
		if LocalCharacterPosition then
			table.sort(Players1, function(A: Player, B: Player): boolean
				-- upvalues: LocalCharacterPosition (ref)
				return A:DistanceFromCharacter(LocalCharacterPosition) < B:DistanceFromCharacter(LocalCharacterPosition)
			end)
		end
		for _, Player in ipairs(Players1) do
			if (Player ~= LocalPlayer or p10) and Player.Character then
				if (p11 or 0.5) < os.clock() - ClockTime then
					return T, v106()
				end
				local BoundingCFrame, BoundingSize = Player.Character:GetBoundingBox()
				local Distance = (BoundingCFrame.Position - LocalCharacterPosition).Magnitude
				
				if getDistanceAlongCamLookVector(BoundingCFrame, CurrentCamera) < 0 then
					Config.checkedPlayers += 1
				else
					local ViewportCorners, ViewportCorners2 = IdentificationUtilsModule.getViewportCorners(getBBCorners(BoundingCFrame, BoundingSize), CurrentCamera, ViewportInfo)
					
					if ViewportCorners2.X == 0 or ViewportCorners2.Y == 0 then
						Config.checkedPlayers += 1
					else
						local VisibleParts, VisibleParts2 = getVisibleParts(CurrentCamera, Player, Characters)
						
						if (p11 or 0.5) < os.clock() - ClockTime then
							return T, v106()
						end
						local HitRate = #VisibleParts2 / VisibleParts
						local CoveringPolygon, CoveringPolygon2 = getCoveringPolygon(VisibleParts2, CurrentCamera, ViewportInfo)
						local HumanoidDescription = nil
						local HumanoidDescriptionStatus = nil
						
						if GetFFlagGetHumanoidDescriptionUpdatesV2EFunction() then
							HumanoidDescription, HumanoidDescriptionStatus = GetHumanoidDescriptionModule.getHumanoidDescription(Player.UserId)
						end
						T[Player.UserId] = {
							player = Player,
							distance = Distance,
							boundingBox = { min = ViewportCorners, max = ViewportCorners2 },
							hitRate = HitRate,
							convexHull = CoveringPolygon,
							pointProcessingStats = CoveringPolygon2,
							humanoidDescription = HumanoidDescription,
							humanoidDescriptionStatus = HumanoidDescriptionStatus
						}
						Config.checkedPlayers += 1
					end
				end
			end
		end
		return T, v106()
	end
}