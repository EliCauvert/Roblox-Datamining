-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserInputService = game:GetService("UserInputService")
local Data = {
	_initialized = false,
	_isKeyboardJustOff = false,
	getInstance = function(p1)
		if not p1._initialized then
			p1:initialize()
			p1._initialized = true
		end
		return p1
	end,
	initialize = function(p1)
		-- upvalues: UserInputService (copy)
		p1._isKeyboardJustOff = false
		UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(function()
			-- upvalues: UserInputService (upval), p1 (copy)
			if not UserInputService.OnScreenKeyboardVisible then
				p1._isKeyboardJustOff = true
			end
		end)
		UserInputService.InputEnded:Connect(function(_)
			-- upvalues: p1 (copy)
			if p1._isKeyboardJustOff then
				p1._isKeyboardJustOff = false
			end
		end)
	end,
	isKeyboardJustOff = function(p1)
		return p1._isKeyboardJustOff
	end
}

return {
	getInstance = function()
		-- upvalues: Data (copy)
		return Data:getInstance()
	end
}