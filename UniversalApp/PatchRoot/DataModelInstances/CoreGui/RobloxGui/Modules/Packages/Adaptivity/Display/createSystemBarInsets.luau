local Parent = script:FindFirstAncestor("Adaptivity").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

return function()
	-- upvalues: SignalsModule (copy), TypedTutilsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	
	local function _()
		-- upvalues: UserInputService (copy), GuiService (copy)
		local Y = UserInputService.BottomBarSize.Y
		local Bottom = GuiService:GetSafeZoneOffsets().bottom
		
		return {
			bottom = if Y == 0 then Bottom else Y,
			right = UserInputService.RightBarSize.X
		}
	end
	
	local Y = UserInputService.BottomBarSize.Y
	local Bottom = GuiService:GetSafeZoneOffsets().bottom
	local Signal, Signal2 = SignalsModule.createSignal({
		bottom = if Y == 0 then Bottom else Y,
		right = UserInputService.RightBarSize.X
	})
	
	local function update()
		-- upvalues: UserInputService (copy), GuiService (copy), TypedTutilsModule (upval), Signal (copy), Signal2 (copy)
		local Y = UserInputService.BottomBarSize.Y
		local Bottom = GuiService:GetSafeZoneOffsets().bottom
		local config = {
			bottom = if Y == 0 then Bottom else Y,
			right = UserInputService.RightBarSize.X
		}
		
		if not TypedTutilsModule.shallowEqual(Signal(false), config) then
			Signal2(config)
		end
	end
	
	local Connections = {
		UserInputService:GetPropertyChangedSignal("BottomBarSize"):Connect(update),
		UserInputService:GetPropertyChangedSignal("RightBarSize"):Connect(update),
		GuiService.SafeZoneOffsetsChanged:Connect(update)
	}
	
	return Signal, function()
		-- upvalues: Connections (copy)
		for _, connection in Connections do
			connection:Disconnect()
		end
	end
end