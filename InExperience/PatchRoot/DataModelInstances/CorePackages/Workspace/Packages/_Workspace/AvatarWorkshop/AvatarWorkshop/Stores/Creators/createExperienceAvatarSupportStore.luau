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
local config = {
	[0] = ExperienceAvatarSupportTypeModule.NoSupport,
	[2] = ExperienceAvatarSupportTypeModule.FullSupport
}
local config1 = {
	[1] = Enum.HumanoidRigType.R6,
	[3] = Enum.HumanoidRigType.R15
}
local config2 = {
	forcedRigType = nil,
	supportType = ExperienceAvatarSupportTypeModule.UnknownSupport
}

local function readUnobservedAssetTypes(UnobservedItemTypes)
	-- upvalues: AvatarAssetTypeMappingsModule (copy)
	if type(UnobservedItemTypes) ~= "table" then
		return nil
	end
	local AssetTypeFromIdEntries = {}
	
	for _, unobservedItemType in UnobservedItemTypes do
		if type(unobservedItemType) == "table" then
			local ItemTypeId = unobservedItemType.itemTypeId
			
			if unobservedItemType.itemType == "Asset" and type(ItemTypeId) == "number" then
				local AssetTypeFromIdEntry = AvatarAssetTypeMappingsModule.assetTypeFromId[ItemTypeId]
				
				if AssetTypeFromIdEntry then
					table.insert(AssetTypeFromIdEntries, AssetTypeFromIdEntry)
				end
			end
		end
	end
	return AssetTypeFromIdEntries
end

local function _(p1)
	return if type(p1) == "boolean" then p1 else nil
end

local function defaultGetAsyncFullUrl(ApiUrl)
	-- upvalues: HttpRbxApiService (copy)
	return HttpRbxApiService:GetAsyncFullUrl(ApiUrl)
end

return function(p1)
	-- upvalues: defaultGetAsyncFullUrl (copy), CreateSignalFunction (copy), DataStatus (copy), HttpService (copy), Text (copy), config (copy), ExperienceAvatarSupportTypeModule (copy), config1 (copy), readUnobservedAssetTypes (copy), config2 (copy)
	local Callback = p1 or defaultGetAsyncFullUrl
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Signal1, Signal2_1 = CreateSignalFunction(DataStatus.NotReady)
	local config3 = { data = Signal, status = Signal1 }
	local Flag = false
	
	return {
		getSupport = function()
			-- upvalues: config3 (copy)
			return config3
		end,
		fetch = function()
			-- upvalues: Flag (ref), HttpService (upval), Callback (copy), Text (upval), Signal2 (copy), config (upval), ExperienceAvatarSupportTypeModule (upval), config1 (upval), readUnobservedAssetTypes (upval), Signal2_1 (copy), DataStatus (upval), config2 (upval)
			if not Flag then
				Flag = true
				task.spawn(function()
					-- upvalues: HttpService (upval), Callback (upval), Text (upval), Signal2 (upval), config (upval), ExperienceAvatarSupportTypeModule (upval), config1 (upval), readUnobservedAssetTypes (upval), Signal2_1 (upval), DataStatus (upval), config2 (upval)
					local Success, Result = pcall(function()
						-- upvalues: HttpService (upval), Callback (upval), Text (upval)
						return HttpService:JSONDecode(Callback(Text))
					end)
					
					if Success and type(Result) == "table" then
						local IsLayeredClothingObserved = Result.isLayeredClothingObserved
						local IsFacialAnimationObserved = Result.isFacialAnimationObserved
						Signal2({
							supportType = config[Result.experienceAvatarSupportType] or ExperienceAvatarSupportTypeModule.UnknownSupport,
							forcedRigType = config1[Result.experienceAvatarType],
							unobservedAssetTypes = readUnobservedAssetTypes(Result.unobservedItemTypes),
							isLayeredClothingObserved = if type(IsLayeredClothingObserved) == "boolean" then IsLayeredClothingObserved else nil,
							isFacialAnimationObserved = if type(IsFacialAnimationObserved) == "boolean" then IsFacialAnimationObserved else nil
						})
						Signal2_1(DataStatus.Ready)
						
						return
					else
						warn("AvatarWorkshop: couldn't load the experience's avatar support:", Result)
						Signal2(config2)
						Signal2_1(DataStatus.Failed)
					end
				end)
				
				return
			end
		end
	}
end