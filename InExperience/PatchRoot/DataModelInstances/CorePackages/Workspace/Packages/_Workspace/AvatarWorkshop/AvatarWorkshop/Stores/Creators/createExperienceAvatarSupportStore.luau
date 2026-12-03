local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local Url = require(Parent.Http).Url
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

local function defaultGetAsyncFullUrl(ApiUrl)
	-- upvalues: HttpRbxApiService (copy)
	return HttpRbxApiService:GetAsyncFullUrl(ApiUrl)
end

return function(p1)
	-- upvalues: defaultGetAsyncFullUrl (copy), CreateSignalFunction (copy), DataStatus (copy), HttpService (copy), Text (copy), config (copy), ExperienceAvatarSupportTypeModule (copy), config1 (copy), config2 (copy)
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
			-- upvalues: Flag (ref), HttpService (upval), Callback (copy), Text (upval), Signal2 (copy), config (upval), ExperienceAvatarSupportTypeModule (upval), config1 (upval), Signal2_1 (copy), DataStatus (upval), config2 (upval)
			if not Flag then
				Flag = true
				task.spawn(function()
					-- upvalues: HttpService (upval), Callback (upval), Text (upval), Signal2 (upval), config (upval), ExperienceAvatarSupportTypeModule (upval), config1 (upval), Signal2_1 (upval), DataStatus (upval), config2 (upval)
					local Success, Result = pcall(function()
						-- upvalues: HttpService (upval), Callback (upval), Text (upval)
						return HttpService:JSONDecode(Callback(Text))
					end)
					
					if Success and type(Result) == "table" then
						Signal2({
							supportType = config[Result.experienceAvatarSupportType] or ExperienceAvatarSupportTypeModule.UnknownSupport,
							forcedRigType = config1[Result.experienceAvatarType]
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