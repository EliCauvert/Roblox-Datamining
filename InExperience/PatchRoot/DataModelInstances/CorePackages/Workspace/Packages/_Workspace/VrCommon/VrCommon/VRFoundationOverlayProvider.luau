local Parent = script:FindFirstAncestor("VrCommon").Parent
local CoreGui = game:GetService("CoreGui")
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseIsSpatialFunction = require(Parent.Responsive).useIsSpatial

local function _()
	-- upvalues: CoreGui (copy)
	local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
	local MainAppScreenSurfaceGui = if LuaAppScreenGui then LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui") else nil
	
	return if MainAppScreenSurfaceGui and MainAppScreenSurfaceGui:IsA("SurfaceGui") then MainAppScreenSurfaceGui else nil
end

local _ = function(LayerCollector)
	return LayerCollector ~= nil and (LayerCollector:IsA("LayerCollector") and LayerCollector.Enabled)
end

local function createStyledOverlay()
	local VRFoundationStyledOverlay = Instance.new("Frame")
	VRFoundationStyledOverlay.Name = "VRFoundationStyledOverlay"
	VRFoundationStyledOverlay.BackgroundTransparency = 1
	VRFoundationStyledOverlay.BorderSizePixel = 0
	VRFoundationStyledOverlay.Size = UDim2.fromScale(1, 1)
	VRFoundationStyledOverlay.ZIndex = 1000
	local StyleLink = Instance.new("StyleLink")
	StyleLink.Parent = VRFoundationStyledOverlay
	
	return { frame = VRFoundationStyledOverlay, styleLink = StyleLink }
end

local _ = function(p1, StyleSheet)
	p1.styleLink.StyleSheet = StyleSheet
end

local _ = function(p1, Parent)
	p1.frame.Parent = Parent
end

return function(p1)
	-- upvalues: UseIsSpatialFunction (copy), FoundationModule (copy), ReactModule (copy), CoreGui (copy), createStyledOverlay (copy)
	local UseIsSpatialResult = UseIsSpatialFunction()
	local UseStyleSheetResult = FoundationModule.Hooks.useStyleSheet()
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: UseIsSpatialResult (copy), CoreGui (upval)
		if UseIsSpatialResult then
			local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
			local MainAppScreenSurfaceGui = if LuaAppScreenGui then LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui") else nil
			
			return if MainAppScreenSurfaceGui and MainAppScreenSurfaceGui:IsA("SurfaceGui") then MainAppScreenSurfaceGui else nil
		else
			return nil
		end
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseIsSpatialResult (copy), UseStateResult2 (copy), CoreGui (upval)
		if not UseIsSpatialResult then
			UseStateResult2(nil)
			
			return
		end
		local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
		local MainAppScreenSurfaceGui = if LuaAppScreenGui then LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui") else nil
		local MainAppScreenSurfaceGui1 = if MainAppScreenSurfaceGui and MainAppScreenSurfaceGui:IsA("SurfaceGui") then MainAppScreenSurfaceGui else nil
		
		if MainAppScreenSurfaceGui1 then
			UseStateResult2(MainAppScreenSurfaceGui1)
			
			return
		end
		local SpawnedThread = task.spawn(function()
			-- upvalues: CoreGui (upval), UseStateResult2 (upval)
			local LuaAppScreenGui = CoreGui:WaitForChild("LuaAppScreenGui")
			local MainAppScreenSurfaceGui = if LuaAppScreenGui then LuaAppScreenGui:WaitForChild("MainAppScreen_SurfaceGui") else nil
			
			if MainAppScreenSurfaceGui and MainAppScreenSurfaceGui:IsA("SurfaceGui") then
				UseStateResult2(MainAppScreenSurfaceGui)
			end
		end)
		
		return function()
			-- upvalues: SpawnedThread (copy)
			task.cancel(SpawnedThread)
		end
	end, { UseIsSpatialResult })
	local UseStateResult1 = ReactModule.useState(function()
		-- upvalues: p1 (copy), UseStateResult (copy), createStyledOverlay (upval)
		if p1.linkStyleSheet and (UseStateResult ~= nil and (UseStateResult:IsA("LayerCollector") and UseStateResult.Enabled)) then
			return (createStyledOverlay())
		else
			return nil
		end
	end)
	local UseStateResult3, UseStateResult2_1 = ReactModule.useState(nil)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult1 (copy), UseStyleSheetResult (copy)
		if UseStateResult1 then
			UseStateResult1.styleLink.StyleSheet = UseStyleSheetResult
		end
	end, { UseStateResult1, UseStyleSheetResult })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult1 (copy), UseIsSpatialResult (copy), UseStateResult (copy), UseStateResult2_1 (copy)
		if UseStateResult1 ~= nil then
			local UseStateResult2 = if UseIsSpatialResult then UseStateResult else nil
			UseStateResult1.frame.Parent = UseStateResult2
			UseStateResult2_1(UseStateResult2)
			
			return
		end
	end, { UseStateResult1, UseIsSpatialResult, UseStateResult })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy)
		return function()
			-- upvalues: UseStateResult1 (upval)
			if UseStateResult1 then
				UseStateResult1.frame:Destroy()
			end
		end
	end, { UseStateResult1 })
	
	return if UseIsSpatialResult and UseStateResult1 then if UseStateResult3 then ReactModule.createElement(FoundationModule.OverlayProvider, { gui = UseStateResult1.frame }, {
		Children = ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
	}) else nil elseif UseIsSpatialResult and p1.linkStyleSheet and UseStateResult1 == nil then ReactModule.createElement(FoundationModule.OverlayProvider, nil, {
		Children = ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
	}) elseif UseIsSpatialResult then ReactModule.createElement(FoundationModule.OverlayProvider, { gui = UseStateResult }, {
		Children = ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
	}) else ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
end