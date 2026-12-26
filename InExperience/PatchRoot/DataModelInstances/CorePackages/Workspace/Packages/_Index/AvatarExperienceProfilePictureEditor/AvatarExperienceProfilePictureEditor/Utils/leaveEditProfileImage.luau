-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local EnumsModule = require(script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Common.Enums)
local CloseProfilePictureEditorModule = require(script.Parent.closeProfilePictureEditor)
local EntrySurfaceModule = require(script.Parent.entrySurface)

local function readCallback(p1) --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	if p1.getParam == nil then
		return nil
	else
		local CallbackParam = p1.getParam("callback")
		
		return if typeof(CallbackParam) == "string" and CallbackParam ~= "" then CallbackParam else nil
	end
end

return function(p1, Callback)
	-- upvalues: CloseProfilePictureEditorModule (copy), EnumsModule (copy), EntrySurfaceModule (copy), readCallback (copy)
	local ReadResult = readCallback(p1)
	if Callback == nil or ReadResult == nil then
		CloseProfilePictureEditorModule(p1)
		
		return
	end
	if p1.setParams ~= nil then
		p1.setParams({
			callback = "",
			mode = EnumsModule.EditProfileImageMode.Default
		})
	end
	EntrySurfaceModule.park(p1, (EntrySurfaceModule.resolve(p1)))
	
	if not Callback(ReadResult) then
		CloseProfilePictureEditorModule(p1)
	end
end