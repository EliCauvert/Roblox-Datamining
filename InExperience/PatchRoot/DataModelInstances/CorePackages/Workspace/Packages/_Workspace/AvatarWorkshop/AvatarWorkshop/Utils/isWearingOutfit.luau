-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssetsModule = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local _ = require(AvatarWorkshop.Utils.getOutfitKind)
local AssetTypeToAccessoryType = AvatarAssetTypeMappingsModule.assetTypeToAccessoryType
local EnableFacsDisableOverride2EngineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")
local Set = {
	[AssetTypeToAccessoryType[Enum.AvatarAssetType.EyebrowAccessory]] = true,
	[AssetTypeToAccessoryType[Enum.AvatarAssetType.EyelashAccessory]] = true
}

local function isSameNumber(X, X1): boolean --[[ Line: 40 | Recovered 25 calls inlined by the compiler ]]
	return if X == nil or X1 == nil then X == X1 else math.abs(X - X1) < 0.001
end

local function isSameVector(Vector, Vector1): boolean
	-- upvalues: isSameNumber (copy)
	if Vector == nil or Vector1 == nil then
		return Vector == Vector1
	end
	local X = Vector.X
	local X1 = Vector1.X
	local IsSameNumber: boolean = isSameNumber(X, X1)
	
	if IsSameNumber then
		local Y = Vector.Y
		local Y1 = Vector1.Y
		IsSameNumber = isSameNumber(Y, Y1)
		
		if IsSameNumber then
			local Z = Vector.Z
			local Z1 = Vector1.Z
			
			if Z == nil or Z1 == nil then
				return Z == Z1
			end
			IsSameNumber = math.abs(Z - Z1) < 0.001
		end
	end
	return IsSameNumber
end

local function isSameAdjustment(p1, p2): boolean
	-- upvalues: isSameNumber (copy)
	local Position = p1.Position
	local Position1 = p2.Position
	local IsPositionMatch = nil
	
	if Position == nil or Position1 == nil then
		IsPositionMatch = Position == Position1
	else
		local X = Position.X
		local X1 = Position1.X
		IsPositionMatch = isSameNumber(X, X1)
		
		if IsPositionMatch then
			local Y = Position.Y
			local Y1 = Position1.Y
			IsPositionMatch = isSameNumber(Y, Y1)
			
			if IsPositionMatch then
				local Z = Position.Z
				local Z1 = Position1.Z
				IsPositionMatch = isSameNumber(Z, Z1)
			end
		end
	end
	if IsPositionMatch then
		local Rotation = p1.Rotation
		local Rotation1 = p2.Rotation
		
		if Rotation == nil or Rotation1 == nil then
			IsPositionMatch = Rotation == Rotation1
		else
			local X = Rotation.X
			local X2 = Rotation1.X
			IsPositionMatch = isSameNumber(X, X2)
			
			if IsPositionMatch then
				local Y = Rotation.Y
				local Y2 = Rotation1.Y
				IsPositionMatch = isSameNumber(Y, Y2)
				
				if IsPositionMatch then
					local Z = Rotation.Z
					local Z2 = Rotation1.Z
					IsPositionMatch = isSameNumber(Z, Z2)
				end
			end
		end
		if IsPositionMatch then
			local Scale = p1.Scale
			local Scale1 = p2.Scale
			
			if Scale == nil or Scale1 == nil then
				return Scale == Scale1
			end
			local X = Scale.X
			local X3 = Scale1.X
			IsPositionMatch = isSameNumber(X, X3)
			
			if IsPositionMatch then
				local Y = Scale.Y
				local Y3 = Scale1.Y
				IsPositionMatch = isSameNumber(Y, Y3)
				
				if IsPositionMatch then
					local Z = Scale.Z
					local Z3 = Scale1.Z
					
					if Z == nil or Z3 == nil then
						return Z == Z3
					end
					IsPositionMatch = math.abs(Z - Z3) < 0.001
				end
			end
		end
	end
	return IsPositionMatch
end

local function getWornAssetIds(p1)
	-- upvalues: HumanoidDescriptionAssetsModule (copy)
	local T = {}
	
	for _, Value in HumanoidDescriptionAssetsModule.getEquippedAssetIds(p1.humanoidDescription) do
		T[Value] = true
	end
	if p1.gearId then
		T[p1.gearId] = true
	end
	return T
end

local function getAccessoriesById(p2)
	-- upvalues: HumanoidDescriptionAssetsModule (copy)
	local T = {}
	
	for _, Value in HumanoidDescriptionAssetsModule.getAccessories(p2) do
		T[Value.AssetId] = Value
	end
	return T
end

local function getLayeredClothingOrders(List)
	local Orders = {}
	
	for i, Value in List do
		if Value.IsLayered and Value.Order then
			Orders[i] = Value.Order
		end
	end
	return Orders
end

local function getMakeupOrders(HumanoidDescription)
	local Orders = {}
	
	for _, MakeupDescription in HumanoidDescription:GetChildren() do
		if MakeupDescription:IsA("MakeupDescription") then
			Orders[MakeupDescription.AssetId] = MakeupDescription.Order
		end
	end
	return Orders
end

local function getMakeupIds(HumanoidDescription, List)
	-- upvalues: getMakeupOrders (copy), Set (copy)
	local List1 = {}
	
	for i in getMakeupOrders(HumanoidDescription) do
		table.insert(List1, i)
	end
	for i1, Value in List do
		if Set[Value.AccessoryType] then
			table.insert(List1, i1)
		end
	end
	return List1
end

local function getHeadShape(HumanoidDescription) --[[ Line: 114 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HumanoidDescriptionAssetsModule (copy)
	local HeadPartDescription = HumanoidDescriptionAssetsModule.getHeadPartDescription(HumanoidDescription)
	
	return if HeadPartDescription then HeadPartDescription.HeadShape else nil
end

local function keepsOrder(List, p3): boolean
	for i, Value in List do
		local v1 = p3[i]
		
		if v1 ~= nil then
			for i1, Value1 in List do
				local v2 = p3[i1]
				
				if v2 ~= nil and Value < Value1 and v2 < v1 then
					return false
				end
			end
		end
	end
	return true
end

return function(p4, p5, p6): boolean
	-- upvalues: HumanoidDescriptionAssetsModule (copy), EnableFacsDisableOverride2EngineFeature (copy), keepsOrder (copy), getLayeredClothingOrders (copy), getMakeupOrders (copy), getMakeupIds (copy), getHeadShape (copy), isSameNumber (copy)
	local HumanoidDescription = p4.humanoidDescription
	local HumanoidDescription1 = p6.humanoidDescription
	local T = {}
	
	for _, Value in HumanoidDescriptionAssetsModule.getEquippedAssetIds(p4.humanoidDescription) do
		T[Value] = true
	end
	if p4.gearId then
		T[p4.gearId] = true
	end
	local AssetIds = {}
	
	for _, Value1 in HumanoidDescriptionAssetsModule.getEquippedAssetIds(p6.humanoidDescription) do
		AssetIds[Value1] = true
	end
	if p6.gearId then
		AssetIds[p6.gearId] = true
	end
	for i in T do
		if not AssetIds[i] then
			return false
		end
	end
	if p5 == "DynamicHead" then
		return HumanoidDescription.Head ~= 0
	end
	local T1 = {}
	
	for _, Value2 in HumanoidDescriptionAssetsModule.getAccessories(HumanoidDescription) do
		T1[Value2.AssetId] = Value2
	end
	local T2 = {}
	
	for _, Value3 in HumanoidDescriptionAssetsModule.getAccessories(HumanoidDescription1) do
		T2[Value3.AssetId] = Value3
	end
	for i1, Value4 in T1 do
		local Entry = T2[i1]
		
		if Entry ~= nil then
			local Position = Value4.Position
			local Position1 = Entry.Position
			local IsPositionMatch = nil
			
			if Position == nil or Position1 == nil then
				IsPositionMatch = Position == Position1
			else
				local X = Position.X
				local X1 = Position1.X
				IsPositionMatch = isSameNumber(X, X1)
				
				if IsPositionMatch then
					local Y = Position.Y
					local Y1 = Position1.Y
					IsPositionMatch = isSameNumber(Y, Y1)
					
					if IsPositionMatch then
						local Z = Position.Z
						local Z1 = Position1.Z
						IsPositionMatch = isSameNumber(Z, Z1)
					end
				end
			end
			if IsPositionMatch then
				local Rotation = Value4.Rotation
				local Rotation1 = Entry.Rotation
				
				if Rotation == nil or Rotation1 == nil then
					IsPositionMatch = Rotation == Rotation1
				else
					local X = Rotation.X
					local X2 = Rotation1.X
					IsPositionMatch = isSameNumber(X, X2)
					
					if IsPositionMatch then
						local Y = Rotation.Y
						local Y2 = Rotation1.Y
						IsPositionMatch = isSameNumber(Y, Y2)
						
						if IsPositionMatch then
							local Z = Rotation.Z
							local Z2 = Rotation1.Z
							IsPositionMatch = isSameNumber(Z, Z2)
						end
					end
				end
				if IsPositionMatch then
					local Scale = Value4.Scale
					local Scale1 = Entry.Scale
					
					if Scale == nil or Scale1 == nil then
						IsPositionMatch = Scale == Scale1
					else
						local X = Scale.X
						local X3 = Scale1.X
						IsPositionMatch = isSameNumber(X, X3)
						
						if IsPositionMatch then
							local Y = Scale.Y
							local Y3 = Scale1.Y
							IsPositionMatch = isSameNumber(Y, Y3)
							
							if IsPositionMatch then
								local Z = Scale.Z
								local Z3 = Scale1.Z
								IsPositionMatch = isSameNumber(Z, Z3)
							end
						end
					end
				end
			end
			if IsPositionMatch then
				continue
			end
		end
		return false
	end
	if HumanoidDescription.Head ~= 0 then
		local HeadShape = getHeadShape(HumanoidDescription)
		
		if HeadShape ~= getHeadShape(HumanoidDescription1) or EnableFacsDisableOverride2EngineFeature and HumanoidDescription.StaticFacialAnimation ~= HumanoidDescription1.StaticFacialAnimation then
			return false
		end
	end
	if not keepsOrder(getLayeredClothingOrders(T1), (getLayeredClothingOrders(T2))) or not keepsOrder(getMakeupOrders(HumanoidDescription), (getMakeupOrders(HumanoidDescription1))) then
		return false
	end
	if p5 == "EditableAvatar" or p5 == "FullyQualifiedOutfit" then
		local Flag = false
		
		if p6.rigType == p4.rigType then
			local HeightScale = HumanoidDescription1.HeightScale
			local HeightScale1 = HumanoidDescription.HeightScale
			
			if isSameNumber(HeightScale, HeightScale1) then
				local WidthScale = HumanoidDescription1.WidthScale
				local WidthScale1 = HumanoidDescription.WidthScale
				
				if isSameNumber(WidthScale, WidthScale1) then
					local HeadScale = HumanoidDescription1.HeadScale
					local HeadScale1 = HumanoidDescription.HeadScale
					
					if isSameNumber(HeadScale, HeadScale1) then
						local DepthScale = HumanoidDescription1.DepthScale
						local DepthScale1 = HumanoidDescription.DepthScale
						
						if isSameNumber(DepthScale, DepthScale1) then
							local ProportionScale = HumanoidDescription1.ProportionScale
							local ProportionScale1 = HumanoidDescription.ProportionScale
							
							if isSameNumber(ProportionScale, ProportionScale1) then
								local BodyTypeScale = HumanoidDescription1.BodyTypeScale
								local BodyTypeScale1 = HumanoidDescription.BodyTypeScale
								
								if isSameNumber(BodyTypeScale, BodyTypeScale1) then
									if p5 == "EditableAvatar" and (HumanoidDescription1.HeadColor:ToHex() ~= HumanoidDescription.HeadColor:ToHex() or (HumanoidDescription1.TorsoColor:ToHex() ~= HumanoidDescription.TorsoColor:ToHex() or HumanoidDescription1.LeftArmColor:ToHex() ~= HumanoidDescription.LeftArmColor:ToHex() or (HumanoidDescription1.RightArmColor:ToHex() ~= HumanoidDescription.RightArmColor:ToHex() or HumanoidDescription1.LeftLegColor:ToHex() ~= HumanoidDescription.LeftLegColor:ToHex() or HumanoidDescription1.RightLegColor:ToHex() ~= HumanoidDescription.RightLegColor:ToHex()))) then
										return false
									end
									local SpawnEffect = if HumanoidDescriptionAssetsModule.getSpawnEffect(HumanoidDescription) then nil else HumanoidDescriptionAssetsModule.getSpawnEffect(HumanoidDescription1)
									
									for AssetId in AssetIds do
										if not T[AssetId] and (not SpawnEffect or AssetId ~= SpawnEffect.AssetId) then
											return false
										end
									end
								else
									Flag = true
								end
							else
								Flag = true
							end
						else
							Flag = true
						end
					else
						Flag = true
					end
				else
					Flag = true
				end
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			return false
		end
	elseif p5 == "Makeup" then
		for _, Value5 in getMakeupIds(HumanoidDescription1, T2) do
			if not T[Value5] then
				return false
			end
		end
	end
	return true
end