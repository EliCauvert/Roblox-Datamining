-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local Url = require(Parent.Http).Url
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local ExperienceAvatarSupportTypeModule = require(AvatarWorkshop.Enums.ExperienceAvatarSupportType)
local CreateSignalFunction = SignalsModule.createSignal
local DataStatus = DataHydrationModule.DataStatus
local Text = Url.AVATAR_URL .. "v2/avatar/experience/get-experience-avatar-support"
local Map = {
	[0] = ExperienceAvatarSupportTypeModule.NoSupport,
	[2] = ExperienceAvatarSupportTypeModule.FullSupport
}
local Map1 = {
	[1] = Enum.HumanoidRigType.R6,
	[3] = Enum.HumanoidRigType.R15
}
local Data = {
	forcedRigType = nil,
	supportType = ExperienceAvatarSupportTypeModule.UnknownSupport
}

local function readUnobservedAssetTypes(UnobservedItemTypes)
	-- upvalues: AvatarAssetTypeMappingsModule (copy)
	if type(UnobservedItemTypes) ~= "table" then
		return nil
	end
	local AssetTypeFromIdEntries = {}
	
	for _, UnobservedItemType in UnobservedItemTypes do
		if type(UnobservedItemType) == "table" then
			local ItemTypeId = UnobservedItemType.itemTypeId
			
			if UnobservedItemType.itemType == "Asset" and type(ItemTypeId) == "number" then
				local AssetTypeFromIdEntry = AvatarAssetTypeMappingsModule.assetTypeFromId[ItemTypeId]
				
				if AssetTypeFromIdEntry then
					table.insert(AssetTypeFromIdEntries, AssetTypeFromIdEntry)
				end
			end
		end
	end
	return AssetTypeFromIdEntries
end

local function readBoolean(IsFacialAnimationObserved) --[[ Line: 83 | Recovered 2 calls inlined by the compiler ]]
	return if type(IsFacialAnimationObserved) == "boolean" then IsFacialAnimationObserved else nil
end

local function defaultGetAsyncFullUrl(ApiUrl)
	-- upvalues: HttpRbxApiService (copy)
	return HttpRbxApiService:GetAsyncFullUrl(ApiUrl)
end

return function(p1)
	-- upvalues: defaultGetAsyncFullUrl (copy), CreateSignalFunction (copy), DataStatus (copy), HttpService (copy), Text (copy), Map (copy), ExperienceAvatarSupportTypeModule (copy), Map1 (copy), readUnobservedAssetTypes (copy), Data (copy), readBoolean (copy)
	local Callback = p1 or defaultGetAsyncFullUrl
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Signal1, Signal2_1 = CreateSignalFunction(DataStatus.NotReady)
	local Data1 = { data = Signal, status = Signal1 }
	local Flag = false
	
	return {
		getSupport = function()
			-- upvalues: Data1 (copy)
			return Data1
		end,
		fetch = function()
			-- upvalues: Flag (ref), HttpService (upval), Callback (copy), Text (upval), Signal2 (copy), Map (upval), ExperienceAvatarSupportTypeModule (upval), Map1 (upval), readUnobservedAssetTypes (upval), Signal2_1 (copy), DataStatus (upval), Data (upval), readBoolean (upval)
			if not Flag then
				Flag = true
				task.spawn(function()
					-- upvalues: HttpService (upval), Callback (upval), Text (upval), Signal2 (upval), Map (upval), ExperienceAvatarSupportTypeModule (upval), Map1 (upval), readUnobservedAssetTypes (upval), Signal2_1 (upval), DataStatus (upval), Data (upval), readBoolean (upval)
					local Success, Result = pcall(function()
						-- upvalues: HttpService (upval), Callback (upval), Text (upval)
						return HttpService:JSONDecode(Callback(Text))
					end)
					
					if Success and type(Result) == "table" then
						local IsLayeredClothingObserved = Result.isLayeredClothingObserved
						local IsFacialAnimationObserved = Result.isFacialAnimationObserved
						Signal2({
							supportType = Map[Result.experienceAvatarSupportType] or ExperienceAvatarSupportTypeModule.UnknownSupport,
							forcedRigType = Map1[Result.experienceAvatarType],
							unobservedAssetTypes = readUnobservedAssetTypes(Result.unobservedItemTypes),
							isLayeredClothingObserved = readBoolean(IsLayeredClothingObserved),
							isFacialAnimationObserved = readBoolean(IsFacialAnimationObserved)
						})
						Signal2_1(DataStatus.Ready)
					else
						warn("AvatarWorkshop: couldn't load the experience's avatar support:", Result)
						Signal2(Data)
						Signal2_1(DataStatus.Failed)
					end
				end)
			end
		end
	}
end