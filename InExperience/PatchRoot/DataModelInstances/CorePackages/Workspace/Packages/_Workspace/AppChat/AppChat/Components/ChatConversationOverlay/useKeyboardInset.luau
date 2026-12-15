local UserInputService = game:GetService("UserInputService")
local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local _Vector2 = Vector2.new(1024, 768)

local function _()
	-- upvalues: _Vector2 (copy)
	local CurrentCamera = workspace.CurrentCamera
	
	return if CurrentCamera then CurrentCamera.ViewportSize else _Vector2
end

return {
	useKeyboardInset = function()
		-- upvalues: ReactModule (copy), _Vector2 (copy), UserInputService (copy)
		local CurrentCamera = workspace.CurrentCamera
		local UseStateResult, UseStateResult2 = ReactModule.useState(if CurrentCamera then CurrentCamera.ViewportSize else _Vector2)
		local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
		ReactModule.useEffect(function()
			-- upvalues: _Vector2 (upval), UseStateResult2 (copy), UseStateResult2_1 (copy), UserInputService (upval)
			local function update()
				-- upvalues: _Vector2 (upval), UseStateResult2 (upval), UseStateResult2_1 (upval), UserInputService (upval)
				local CurrentCamera = workspace.CurrentCamera
				local ViewportSize = if CurrentCamera then CurrentCamera.ViewportSize else _Vector2
				UseStateResult2(ViewportSize)
				local config = {
					isKeyboardVisible = UserInputService.OnScreenKeyboardVisible,
					keyboardTop = UserInputService.OnScreenKeyboardPosition.Y,
					screenHeight = ViewportSize.Y
				}
				UseStateResult2_1(if config.isKeyboardVisible then math.max(0, config.screenHeight - config.keyboardTop) else 0)
			end
			
			update()
			local List = {
				UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(update),
				UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(update)
			}
			local CurrentCamera = workspace.CurrentCamera
			
			if CurrentCamera then
				table.insert(List, CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(update))
			end
			return function()
				-- upvalues: List (copy)
				for _, Connection in List do
					Connection:Disconnect()
				end
			end
		end, {})
		
		return {
			keyboardInset = UseStateResult1,
			screenSize = UseStateResult
		}
	end,
	computeKeyboardInset = function(p1): number
		return if p1.isKeyboardVisible then math.max(0, p1.screenHeight - p1.keyboardTop) else 0
	end
}