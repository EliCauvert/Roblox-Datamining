local GuiService = game:GetService("GuiService")
local Flag = false
local Flag1 = false
local v1 = false

local function _()
	-- upvalues: GuiService (copy)
	local GameOptions = settings():FindFirstChild("Game Options")
	
	return {
		MenuClosed = GuiService.MenuClosed,
		MenuOpened = GuiService.MenuOpened,
		VideoRecordingChangeRequest = if GameOptions then GameOptions.VideoRecordingChangeRequest else nil
	}
end

return {
	start = function(GuiService1)
		-- upvalues: Flag (ref), GuiService (copy), Flag1 (ref), v1 (ref)
		if Flag then return end
		Flag = true
		local EngineSources = GuiService1
		
		if not EngineSources then
			local GameOptions = settings():FindFirstChild("Game Options")
			EngineSources = {
				MenuClosed = GuiService.MenuClosed,
				MenuOpened = GuiService.MenuOpened,
				VideoRecordingChangeRequest = if GameOptions then GameOptions.VideoRecordingChangeRequest else nil
			}
		end
		EngineSources.MenuOpened:Connect(function()
			-- upvalues: Flag1 (upval)
			Flag1 = true
		end)
		EngineSources.MenuClosed:Connect(function()
			-- upvalues: Flag1 (upval)
			Flag1 = false
		end)
		
		if EngineSources.VideoRecordingChangeRequest then
			EngineSources.VideoRecordingChangeRequest:Connect(function(Recording)
				-- upvalues: v1 (upval)
				v1 = Recording
			end)
		end
	end,
	getIsSystemMenuOpen = function()
		-- upvalues: Flag1 (ref)
		return Flag1
	end,
	getIsLegacyVideoRecording = function()
		-- upvalues: v1 (ref)
		return v1
	end
}