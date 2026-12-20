local HostFlagsModule = require(script:FindFirstAncestor("Adaptivity").Parent.PlatformFlags.hostFlags)
local BuildDisplayStoreModule = require(script.Parent.buildDisplayStore)
local CreateDisplaySizeModule = require(script.Parent.createDisplaySize)
local CreateScreenOrientationModule = require(script.Parent.createScreenOrientation)
local CreatePreferredTextSizeModule = require(script.Parent.createPreferredTextSize)
local CreateKeyboardHeightModule = require(script.Parent.createKeyboardHeight)
local CreateStatusBarHeightModule = require(script.Parent.createStatusBarHeight)
local CreateTextSizeOffsetModule = require(script.Parent.createTextSizeOffset)
local CreateTopbarInsetModule = require(script.Parent.createTopbarInset)
local CreateUIScaleModule = require(script.Parent.createUIScale)
local CreateViewportSizeModule = require(script.Parent.createViewportSize)

local function isVRAppBuild()
	-- upvalues: HostFlagsModule (copy)
	local IsVRAppBuild = game:GetService("VRService"):IsVRAppBuild()
	local IsVRAppBuild1 = nil
	
	if HostFlagsModule().FFlagDebugVRModeInStudio then
		IsVRAppBuild1 = IsVRAppBuild
		
		if not IsVRAppBuild1 then
			return (UserSettings():GetService("UserGameSettings"):InStudioMode())
		end
	else
		IsVRAppBuild1 = IsVRAppBuild
	end
	return IsVRAppBuild1
end

return function(p1)
	-- upvalues: BuildDisplayStoreModule (copy), CreateTopbarInsetModule (copy), CreateViewportSizeModule (copy), CreateScreenOrientationModule (copy), CreateDisplaySizeModule (copy), isVRAppBuild (copy), CreateUIScaleModule (copy), CreateTextSizeOffsetModule (copy), CreateStatusBarHeightModule (copy), CreateKeyboardHeightModule (copy), CreatePreferredTextSizeModule (copy)
	return BuildDisplayStoreModule({
		topbarInset = if p1 and p1.followsTopbarInset then CreateTopbarInsetModule else nil,
		viewport = CreateViewportSizeModule,
		orientation = function(p2)
			-- upvalues: CreateScreenOrientationModule (upval)
			return CreateScreenOrientationModule(p2, game:GetService("Players"))
		end,
		displaySize = function()
			-- upvalues: CreateDisplaySizeModule (upval)
			return CreateDisplaySizeModule(game:GetService("GuiService"))
		end,
		device = if isVRAppBuild() then "VR" elseif game:GetService("GuiService"):IsTenFootInterface() then "Console" else "Desktop",
		uiScale = CreateUIScaleModule(game:GetEngineFeature("EnableDisplaySize")),
		tokenScale = function(p2)
			return p2
		end,
		textSizeOffset = CreateTextSizeOffsetModule,
		statusBarHeight = function(p2)
			-- upvalues: CreateStatusBarHeightModule (upval)
			return CreateStatusBarHeightModule(game:GetService("UserInputService"), p2)
		end,
		keyboardHeight = function()
			-- upvalues: CreateKeyboardHeightModule (upval)
			return CreateKeyboardHeightModule(game:GetService("UserInputService"))
		end,
		preferredTextSize = function()
			-- upvalues: CreatePreferredTextSizeModule (upval)
			return CreatePreferredTextSizeModule(UserSettings():GetService("UserGameSettings"))
		end
	})
end