-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ConstantsModule = require(ModelViewport.Constants)
local _ = require(ModelViewport.Types)

local function bindCurrentCamera(Current, Current1) --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
	if Current and Current1 then
		Current.CurrentCamera = Current1
	end
end

local function notifySceneChanged(SceneRefs) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	local Current: () -> () = SceneRefs.onSceneChanged and SceneRefs.onSceneChanged.current
	
	if Current then
		Current()
	end
end

return function(Frame)
	-- upvalues: ConstantsModule (copy), ReactModule (copy), FoundationModule (copy), bindCurrentCamera (copy), notifySceneChanged (copy)
	local SceneRefs = Frame.sceneRefs
	local InputHandlers = Frame.inputHandlers
	local Lighting = Frame.lighting or ConstantsModule.DefaultLighting
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: SceneRefs (copy), bindCurrentCamera (upval), notifySceneChanged (upval)
		SceneRefs.viewportFrame.current = Current
		local Current1 = SceneRefs.camera.current
		bindCurrentCamera(Current, Current1)
		notifySceneChanged(SceneRefs)
	end, { SceneRefs })
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: SceneRefs (copy), bindCurrentCamera (upval), notifySceneChanged (upval)
		SceneRefs.camera.current = Current
		local Current1 = SceneRefs.viewportFrame.current
		bindCurrentCamera(Current1, Current)
		notifySceneChanged(SceneRefs)
	end, { SceneRefs })
	
	return ReactModule.createElement(FoundationModule.View, {
		Size = Frame.Size,
		tag = { ["size-full"] = Frame.Size == nil },
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, {
		Viewport = ReactModule.createElement("ViewportFrame", {
			Size = UDim2.fromScale(1, 1),
			ZIndex = 1,
			BackgroundColor3 = Frame.backgroundColor3,
			BackgroundTransparency = Frame.backgroundTransparency or 1,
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
			WorldModel = ReactModule.createElement("WorldModel", { ref = SceneRefs.worldModel }),
			Camera = ReactModule.createElement("Camera", {
				CameraType = Enum.CameraType.Scriptable,
				ref = UseResult1
			})
		}),
		Overlay = if Frame.children then ReactModule.createElement(FoundationModule.View, { tag = "size-full", ZIndex = 2 }, Frame.children) else nil
	})
end