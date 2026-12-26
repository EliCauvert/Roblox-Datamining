-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local UserInputService = game:GetService("UserInputService")
local ReactUtilsModule = require(ReactSceneUnderstanding.Parent.ReactUtils)
local ReactModule = require(ReactSceneUnderstanding.Parent.React)
local EnumsModule = require(ReactSceneUnderstanding.enums)
local UseCurrentCameraModule = require(ReactSceneUnderstanding.useCurrentCamera)
local UseCallbackFunction = ReactModule.useCallback
local UseEffectFunction = ReactModule.useEffect
local UseRefFunction = ReactModule.useRef
local UseStateFunction = ReactModule.useState
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection

return function(p1)
	-- upvalues: UseCurrentCameraModule (copy), UseStateFunction (copy), EnumsModule (copy), UseRefFunction (copy), UseCallbackFunction (copy), UseEventConnectionFunction (copy), UserInputService (copy), UseEffectFunction (copy)
	local UseCurrentCameraModuleResult = UseCurrentCameraModule()
	local UseStateResult, UseStateResult2 = UseStateFunction(EnumsModule.CameraState.Idle)
	local UseRefResult = UseRefFunction(nil)
	local p2 = p1 or UseCurrentCameraModuleResult
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseStateResult2 (copy), EnumsModule (upval), UseRefResult (copy)
		UseStateResult2(function(Moving)
			-- upvalues: EnumsModule (upval)
			return if Moving == EnumsModule.CameraState.Moving then Moving else EnumsModule.CameraState.Moving
		end)
		
		if UseRefResult.current then
			task.cancel(UseRefResult.current)
		end
		UseRefResult.current = task.delay(0.2, function()
			-- upvalues: UseStateResult2 (upval), EnumsModule (upval)
			UseStateResult2(EnumsModule.CameraState.Idle)
		end)
	end, {})
	UseEventConnectionFunction(UserInputService.InputChanged, function(Input)
		-- upvalues: UseCallbackResult (copy)
		if Input.UserInputType == Enum.UserInputType.MouseWheel then
			UseCallbackResult()
		end
	end, { UseCallbackResult })
	UseEffectFunction(function()
		-- upvalues: p2 (copy), UseCallbackResult (copy)
		local Connection = p2:GetPropertyChangedSignal("CFrame"):Connect(UseCallbackResult)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, { p2, UseCallbackResult })
	
	return UseStateResult
end