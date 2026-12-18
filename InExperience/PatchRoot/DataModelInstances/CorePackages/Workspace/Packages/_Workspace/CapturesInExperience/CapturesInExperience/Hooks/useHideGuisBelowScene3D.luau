local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CoreGui = game:GetService("CoreGui")
local ReactModule = require(Parent1.React)
local ConstantsModule = require(Parent1.InExperienceSideSheetStore.Constants)
local ConstantsModule1 = require(Parent.Constants)

return function()
	-- upvalues: ReactModule (copy), CoreGui (copy), ConstantsModule (copy), ConstantsModule1 (copy)
	ReactModule.useEffect(function()
		-- upvalues: CoreGui (upval), ConstantsModule (upval), ConstantsModule1 (upval)
		local List = {}
		local TopBarApp = CoreGui:FindFirstChild("TopBarApp")
		local TopBarApp1 = if TopBarApp == nil then nil else TopBarApp:FindFirstChild("TopBarApp")
		
		if TopBarApp1 ~= nil and TopBarApp1:IsA("ScreenGui") and TopBarApp1.Enabled then
			TopBarApp1.Enabled = false
			table.insert(List, function()
				-- upvalues: TopBarApp1 (copy)
				TopBarApp1.Enabled = true
			end)
		end
		local ExperienceChat = CoreGui:FindFirstChild("ExperienceChat")
		
		if ExperienceChat ~= nil and ExperienceChat:IsA("ScreenGui") and ExperienceChat.Enabled then
			ExperienceChat.Enabled = false
			table.insert(List, function()
				-- upvalues: ExperienceChat (copy)
				ExperienceChat.Enabled = true
			end)
		end
		local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
		local SettingsClippingShield = if RobloxGui == nil then nil else RobloxGui:FindFirstChild("SettingsClippingShield")
		
		if SettingsClippingShield ~= nil and SettingsClippingShield:IsA("GuiObject") and SettingsClippingShield.Visible then
			SettingsClippingShield.Visible = false
			table.insert(List, function()
				-- upvalues: SettingsClippingShield (copy)
				SettingsClippingShield.Visible = true
			end)
		end
		for _, ScreenGui in CoreGui:GetChildren() do
			if ScreenGui:IsA("ScreenGui") and ScreenGui.Enabled and ConstantsModule.SideSheetDisplayOrder <= ScreenGui.DisplayOrder and ScreenGui.DisplayOrder < ConstantsModule1.CarouselDisplayOrder then
				ScreenGui.Enabled = false
				table.insert(List, function()
					-- upvalues: ScreenGui (copy)
					ScreenGui.Enabled = true
				end)
			end
		end
		return function()
			-- upvalues: List (copy)
			for _, value in List do
				value()
			end
		end
	end, {})
end