-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local Frozen = table.freeze({
	BodyColors = true,
	AvatarType = true,
	Scales = true,
	Assets = true,
	Emotes = true
})

return function(p1)
	-- upvalues: AvatarEditorService (copy), Frozen (copy), FFlagAvatarWorkshopTelemetryModule (copy)
	local Success, Result, Result3 = pcall(function()
		-- upvalues: AvatarEditorService (upval), p1 (copy), Frozen (upval)
		local function startSave()
			-- upvalues: AvatarEditorService (upval), p1 (upval), Frozen (upval)
			return AvatarEditorService:NoPromptSaveAvatar(p1.humanoidDescription, p1.rigType, Frozen, p1.gearId)
		end
		while not AvatarEditorService:NoPromptSaveAvatar(p1.humanoidDescription, p1.rigType, Frozen, p1.gearId) do
			AvatarEditorService.PromptSaveAvatarCompleted:Wait()
		end
		return AvatarEditorService.PromptSaveAvatarCompleted:Wait()
	end)
	
	if not Success then
		warn("AvatarWorkshop: couldn't save the avatar:", Result)
		
		if FFlagAvatarWorkshopTelemetryModule then
			return false, nil, "Error"
		else
			return false, nil
		end
	elseif Result == Enum.AvatarPromptResult.Success then
		return true, Result3
	else
		warn("AvatarWorkshop: the avatar wasn't saved:", Result)
		
		if not FFlagAvatarWorkshopTelemetryModule then
			return false, Result3
		end
		local Enabled = false
		
		if Result then
			return Enabled, Result3, Result.Name
		else
			return Enabled, Result3, "Error"
		end
	end
end