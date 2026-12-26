-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local ConstantsModule = require(Parent.Constants)
local AvatarViewportModule = require(Parent.Components.AvatarViewport)
local GetHumanoidDescriptionFromCostumeIdModule = require(Parent.Thunks.GetHumanoidDescriptionFromCostumeId)
local GetFFlagDisplayCollectiblesIconModule = require(Parent.Flags.GetFFlagDisplayCollectiblesIcon)
local TryOnViewport = RoactModule.PureComponent:extend("TryOnViewport")

local function isPartOfBundleAndOffsale(AssetInfo): boolean --[[ Line: 14 | Recovered 2 calls inlined by the compiler ]]
	return AssetInfo and AssetInfo.parentBundleId ~= nil and not AssetInfo.isForSale or false
end

local function createDefaultHumanoidDescriptionAccessoryInfo(p1, p2)
	-- upvalues: ConstantsModule (copy)
	return {
		AssetId = tonumber(p2),
		Order = ConstantsModule.LayeredClothingOrder[p1],
		AccessoryType = ConstantsModule.AssetTypeIdToAccessoryTypeEnum[p1],
		IsLayered = ConstantsModule.LayeredAssetTypes[p1] ~= nil
	}
end

function TryOnViewport.init(p1)
	p1.model = p1.props.localPlayerModel
	p1.model.HumanoidRootPart.Anchored = true
	p1.humanoidDescriptions = {}
	p1.humanoidDescriptionForLocalPlayer = p1.model.Humanoid.HumanoidDescription
	p1.state = { obtainedHumanoidDescriptions = {} }
end

function TryOnViewport.didMount(p1)
	p1.isMounted = true
end

function TryOnViewport.didUpdate(p1, p2)
	-- upvalues: CryoModule (copy), isPartOfBundleAndOffsale (copy)
	local AssetInfo = p1.props.assetInfo
	local Bundles = p1.props.bundles
	local TryingOnInfo = p1.props.tryingOnInfo
	
	if TryingOnInfo ~= p2.tryingOnInfo and TryingOnInfo.tryingOn and isPartOfBundleAndOffsale(AssetInfo) then
		local CostumeId = Bundles[AssetInfo.parentBundleId].costumeId
		
		if CostumeId then
			p1.props.getHumanoidDescriptionFromCostumeId(CostumeId, function(p3)
				-- upvalues: p1 (copy), CostumeId (copy), CryoModule (upval)
				if p1 and p1.isMounted then
					p1.humanoidDescriptions[CostumeId] = p3
					p1:setState({
						obtainedHumanoidDescriptions = CryoModule.Dictionary.join(p1.state.obtainedHumanoidDescriptions, { [CostumeId] = true })
					})
				end
			end)
		end
	end
end

function TryOnViewport.tryOnBundleWithoutCostumeId(p1, ParentBundleId, Humanoid: Humanoid)
	-- upvalues: ConstantsModule (copy)
	local T = {}
	local T1 = {}
	local Flag = false
	
	for _, AssetId in pairs(p1.props.bundles[ParentBundleId].assetIds) do
		local Asset = p1.props.assets[AssetId]
		local AssetTypeIdToAccessoryTypeEnumEntry = ConstantsModule.AssetTypeIdToAccessoryTypeEnum[Asset.assetTypeId]
		
		if AssetTypeIdToAccessoryTypeEnumEntry then
			T[AssetTypeIdToAccessoryTypeEnumEntry] = true
			local AssetTypeToAssetCategoryEntry = ConstantsModule.AssetTypeToAssetCategory[Asset.assetTypeId]
			
			if AssetTypeToAssetCategoryEntry then
				T1[AssetTypeToAssetCategoryEntry] = true
			end
			Flag = true
		end
	end
	local Accessories = Humanoid:GetAccessories(true)
	local List = {}
	
	if Flag then
		for _, Accessory in pairs(Accessories) do
			local AssetTypeToAssetCategoryEntry = ConstantsModule.AssetTypeToAssetCategory[ConstantsModule.AccessoryTypeEnumToAssetTypeId[Accessory.AccessoryType]]
			local NoAssetTypeToAssetCategoryEntry: boolean = not AssetTypeToAssetCategoryEntry or not T1[AssetTypeToAssetCategoryEntry]
			
			if not T[Accessory.AccessoryType] and NoAssetTypeToAssetCategoryEntry then
				table.insert(List, Accessory)
			end
		end
	end
	for _, AssetId1 in pairs(p1.props.bundles[ParentBundleId].assetIds) do
		local Asset = p1.props.assets[AssetId1]
		
		if ConstantsModule.AssetTypeIdToAccessoryTypeEnum[Asset.assetTypeId] then
			local AssetTypeId = Asset.assetTypeId
			table.insert(List, {
				AssetId = tonumber(AssetId1),
				Order = ConstantsModule.LayeredClothingOrder[AssetTypeId],
				AccessoryType = ConstantsModule.AssetTypeIdToAccessoryTypeEnum[AssetTypeId],
				IsLayered = ConstantsModule.LayeredAssetTypes[AssetTypeId] ~= nil
			})
		else
			Humanoid[ConstantsModule.AssetTypeIdStringToHumanoidDescriptionProp[Asset.assetTypeId]] = AssetId1
		end
	end
	if Flag then
		Humanoid:SetAccessories(List, true)
	end
	return Humanoid
end

function TryOnViewport.render(p2)
	-- upvalues: ConstantsModule (copy), RoactModule (copy), GetFFlagDisplayCollectiblesIconModule (copy), AvatarViewportModule (copy), isPartOfBundleAndOffsale (copy)
	local AssetInfo = p2.props.assetInfo
	local Bundles = p2.props.bundles
	local TryingOnInfo = p2.props.tryingOnInfo
	local HumanoidDescriptionForLocalPlayer = p2.humanoidDescriptionForLocalPlayer:Clone()
	local TryingOn = TryingOnInfo.tryingOn
	local SetScrollingEnabled = p2.props.setScrollingEnabled
	
	if TryingOnInfo and TryingOnInfo.tryingOn then
		if isPartOfBundleAndOffsale(AssetInfo) then
			local ParentBundleId = AssetInfo.parentBundleId
			local CostumeId = Bundles[ParentBundleId].costumeId
			
			if CostumeId then
				local HumanoidDescription = p2.humanoidDescriptions[CostumeId]
				TryingOn = p2.state.obtainedHumanoidDescriptions[CostumeId] == true
				
				if HumanoidDescription then
					for i, Value in pairs(ConstantsModule.AssetTypeIdStringToHumanoidDescriptionProp) do
						if ConstantsModule.AssetTypeIdToAccessoryTypeEnum[i] == nil and tonumber(HumanoidDescription[Value]) and tostring(HumanoidDescription[Value]) ~= "0" then
							HumanoidDescriptionForLocalPlayer[Value] = HumanoidDescription[Value]
						end
					end
					HumanoidDescriptionForLocalPlayer:SetAccessories(HumanoidDescription:GetAccessories(true), true)
				end
			else
				HumanoidDescriptionForLocalPlayer = p2:tryOnBundleWithoutCostumeId(ParentBundleId, HumanoidDescriptionForLocalPlayer)
			end
		elseif ConstantsModule.AssetTypeIdToAccessoryTypeEnum[TryingOnInfo.assetTypeId] then
			local AssetTypeIdToAccessoryTypeEnumEntry = ConstantsModule.AssetTypeIdToAccessoryTypeEnum[TryingOnInfo.assetTypeId]
			local List = {}
			
			for _, Accessory in pairs((HumanoidDescriptionForLocalPlayer:GetAccessories(true))) do
				local AssetTypeToAssetCategoryEntry = ConstantsModule.AssetTypeToAssetCategory[TryingOnInfo.assetTypeId]
				local AssetTypeToAssetCategoryEntry1 = ConstantsModule.AssetTypeToAssetCategory[ConstantsModule.AccessoryTypeEnumToAssetTypeId[Accessory.AccessoryType]]
				
				if Accessory.AccessoryType ~= AssetTypeIdToAccessoryTypeEnumEntry and (not AssetTypeToAssetCategoryEntry or AssetTypeToAssetCategoryEntry1 ~= AssetTypeToAssetCategoryEntry) then
					table.insert(List, Accessory)
				end
			end
			local AssetTypeId = TryingOnInfo.assetTypeId
			table.insert(List, {
				AssetId = tonumber(TryingOnInfo.assetId),
				Order = ConstantsModule.LayeredClothingOrder[AssetTypeId],
				AccessoryType = ConstantsModule.AssetTypeIdToAccessoryTypeEnum[AssetTypeId],
				IsLayered = ConstantsModule.LayeredAssetTypes[AssetTypeId] ~= nil
			})
			HumanoidDescriptionForLocalPlayer:SetAccessories(List, true)
		else
			HumanoidDescriptionForLocalPlayer[ConstantsModule.AssetTypeIdStringToHumanoidDescriptionProp[TryingOnInfo.assetTypeId]] = TryingOnInfo.assetId
		end
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, GetFFlagDisplayCollectiblesIconModule() and ConstantsModule.DetailsThumbnailFrameHeight or 300),
		Visible = TryingOn
	}, {
		AvatarViewport = RoactModule.createElement(AvatarViewportModule, {
			visible = true,
			backgroundTransparency = 1,
			size = UDim2.new(0.75, 0, 1, 0),
			position = UDim2.new(0.5, 0, 0.5, 0),
			humanoidDescription = HumanoidDescriptionForLocalPlayer,
			model = p2.model,
			setScrollingEnabled = SetScrollingEnabled
		})
	})
end

function TryOnViewport.willUnmount(p3)
	p3.isMounted = false
end

return RoactRoduxModule.UNSTABLE_connect2(function(p3, _)
	return {
		assets = p3.assets,
		assetInfo = p3.assets[p3.detailsInformation.assetId],
		bundles = p3.bundles,
		tryingOnInfo = p3.tryingOnInfo
	}
end, function(Callback)
	-- upvalues: GetHumanoidDescriptionFromCostumeIdModule (copy)
	return {
		getHumanoidDescriptionFromCostumeId = function(p3, p4)
			-- upvalues: Callback (copy), GetHumanoidDescriptionFromCostumeIdModule (upval)
			return Callback(GetHumanoidDescriptionFromCostumeIdModule(p3, p4))
		end
	}
end)(TryOnViewport)