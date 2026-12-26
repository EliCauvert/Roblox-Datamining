-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local ReactModule = require(AvatarViewport.Parent.React)
local ConstantsModule = require(AvatarViewport.Constants)
local _ = require(AvatarViewport.Types)

local function bindCurrentCamera(Current, Current1) --[[ Line: 24 | Recovered 2 calls inlined by the compiler ]]
	if Current and Current1 then
		Current.CurrentCamera = Current1
	end
end

return function(p1)
	-- upvalues: ConstantsModule (copy), ReactModule (copy), bindCurrentCamera (copy)
	local Refs = p1.refs
	local InputHandlers = p1.inputHandlers
	local Lighting = p1.lighting or {
		ambient = ConstantsModule.DefaultAmbient,
		lightColor = ConstantsModule.DefaultLightColor,
		lightDirection = ConstantsModule.DefaultLightDirection
	}
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: Refs (copy), bindCurrentCamera (upval)
		Refs.viewportFrame.current = Current
		local Current1 = Refs.camera.current
		bindCurrentCamera(Current, Current1)
	end, { Refs })
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: Refs (copy), bindCurrentCamera (upval)
		Refs.camera.current = Current
		local Current1 = Refs.viewportFrame.current
		bindCurrentCamera(Current1, Current)
	end, { Refs })
	
	return ReactModule.createElement("ViewportFrame", {
		Size = p1.size,
		BackgroundColor3 = p1.backgroundColor3,
		BackgroundTransparency = p1.backgroundTransparency or 0,
		BorderSizePixel = 0,
		Ambient = Lighting.ambient,
		LightColor = Lighting.lightColor,
		LightDirection = Lighting.lightDirection,
		Active = InputHandlers ~= nil,
		Selectable = false,
		[ReactModule.Event.InputBegan] = InputHandlers and InputHandlers.onInputBegan,
		[ReactModule.Event.InputChanged] = InputHandlers and InputHandlers.onInputChanged,
		[ReactModule.Event.InputEnded] = InputHandlers and InputHandlers.onInputEnded,
		[ReactModule.Event.TouchPinch] = InputHandlers and InputHandlers.onTouchPinch,
		ref = UseResult
	}, {
		WorldModel = ReactModule.createElement("WorldModel", { ref = Refs.worldModel }),
		Camera = ReactModule.createElement("Camera", {
			CameraType = Enum.CameraType.Scriptable,
			ref = UseResult1
		})
	})
end