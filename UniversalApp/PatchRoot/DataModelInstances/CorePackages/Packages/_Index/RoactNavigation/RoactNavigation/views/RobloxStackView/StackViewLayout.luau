-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent.Parent
local Object = require(Parent2.LuauPolyfill).Object
local ReactModule = require(Parent2.React)
local StackPresentationStyleModule = require(Parent.StackPresentationStyle)
local StackViewTransitionConfigsModule = require(Parent.StackViewTransitionConfigs)
local StackViewOverlayFrameModule = require(Parent.StackViewOverlayFrame)
local StackViewCardModule = require(Parent.StackViewCard)
local SceneViewModule = require(Parent1.SceneView)
local Tbl = {
	absorbInput = true,
	absorbInputSelectable = true,
	overlayEnabled = false,
	overlayTransparency = 0.7,
	transparent = false,
	overlayColor3 = Color3.new(0, 0, 0),
	renderOverlay = function(NavigationOptions, InitialTransitionValue, TransitionChangedSignal)
		-- upvalues: ReactModule (copy), StackViewOverlayFrameModule (copy)
		return ReactModule.createElement(StackViewOverlayFrameModule, {
			navigationOptions = NavigationOptions,
			initialTransitionValue = InitialTransitionValue,
			transitionChangedSignal = TransitionChangedSignal
		})
	end
}

local function calculateTransitionValue(Index, PositionLastValue: number): number --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
	return (math.max(math.min(1 + PositionLastValue - Index, 1), 0))
end

local StackViewLayout = ReactModule.Component:extend("StackViewLayout")

function StackViewLayout.init(p1)
	-- upvalues: calculateTransitionValue (copy)
	p1:setState({})
	local Index = p1.props.transitionProps.navigation.state.index
	p1._isMounted = false
	p1._positionLastValue = Index
	
	function p1._renderScene(p2)
		-- upvalues: p1 (copy)
		return p1:_renderInnerScene(p2)
	end
	
	function p1._subscribeToOverlayUpdates(Callback)
		-- upvalues: p1 (copy), calculateTransitionValue (upval)
		local Index = p1.props.transitionProps.scene.index
		
		return p1.props.transitionProps.position:onStep(function(A: number)
			-- upvalues: Callback (copy), Index (copy), calculateTransitionValue (upval)
			Callback(calculateTransitionValue(Index, A))
		end)
	end
end

function StackViewLayout._renderCard(p1, Scene, AssignResult)
	-- upvalues: Object (copy), ReactModule (copy), StackViewCardModule (copy)
	local TransitionProps = p1.props.transitionProps
	local LastTransitionProps = p1.props.lastTransitionProps
	local CardColor3 = AssignResult.cardColor3
	local OverlayEnabled = AssignResult.overlayEnabled
	local Transparent = AssignResult.transparent
	local Index = if LastTransitionProps then LastTransitionProps.scene.index else TransitionProps.scene.index
	local T = {}
	local ScreenInterpolatorFunction = p1.state.transitionConfig.screenInterpolator
	
	if ScreenInterpolatorFunction then
		T = ScreenInterpolatorFunction(Object.assign(table.clone(TransitionProps), { initialPositionValue = Index, scene = Scene }))
	end
	return ReactModule.createElement(StackViewCardModule, Object.assign(table.clone(TransitionProps), T, {
		key = "card_" .. tostring(Scene.key),
		scene = Scene,
		renderScene = p1._renderScene,
		cardColor3 = if OverlayEnabled or Transparent then nil else CardColor3
	}))
end

function StackViewLayout._renderInnerScene(p1, p2)
	-- upvalues: ReactModule (copy), SceneViewModule (copy)
	return ReactModule.createElement(SceneViewModule, {
		screenProps = p1.props.screenProps,
		navigation = p2.descriptor.navigation,
		component = p2.descriptor.getComponent()
	})
end

function StackViewLayout.render(p1)
	-- upvalues: Object (copy), Tbl (copy), ReactModule (copy), calculateTransitionValue (copy)
	local TopMostOpaqueSceneIndex = p1.state.topMostOpaqueSceneIndex
	local Elements = {}
	
	for _, Scene in p1.props.transitionProps.scenes do
		local NoIsActive: boolean = Scene.index < TopMostOpaqueSceneIndex and not Scene.isActive
		local AssignResult = if Scene.descriptor.options then Object.assign(table.clone(Tbl), Scene.descriptor.options) else table.clone(Tbl)
		local AbsorbInput = AssignResult.absorbInput
		local AbsorbInputSelectable = AssignResult.absorbInputSelectable
		local RenderOverlayFunction = AssignResult.renderOverlay
		local Frame = if AssignResult.overlayEnabled then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			BorderSizePixel = 0,
			ZIndex = 1,
			Size = UDim2.new(1, 0, 1, 0)
		}, {
			Overlay = RenderOverlayFunction(AssignResult, calculateTransitionValue(Scene.index, p1._positionLastValue), p1._subscribeToOverlayUpdates)
		}) else nil
		local TextButton = if NoIsActive or not AbsorbInput then nil else ReactModule.createElement("TextButton", {
			Active = true,
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = " ",
			Selectable = AbsorbInputSelectable,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 2 * Scene.index - 1
		})
		Elements[tostring(Scene.key)] = ReactModule.createElement(ReactModule.Fragment, {}, {
			AbsorbInput = TextButton,
			[tostring(Scene.index)] = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClipsDescendants = false,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 2 * Scene.index,
				Visible = not NoIsActive
			}, {
				StationaryContent = Frame,
				DynamicContent = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ClipsDescendants = false,
					BorderSizePixel = 0,
					ZIndex = 2,
					Size = UDim2.new(1, 0, 1, 0)
				}, {
					["card_" .. Scene.key] = p1:_renderCard(Scene, AssignResult)
				})
			})
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		ClipsDescendants = false,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0)
	}, Elements)
end

function StackViewLayout.getDerivedStateFromProps(p2, _)
	-- upvalues: StackPresentationStyleModule (copy), Object (copy), Tbl (copy), StackViewTransitionConfigsModule (copy)
	local TransitionProps = p2.transitionProps
	local Scenes = TransitionProps.scenes
	local IsTransitioning = TransitionProps.navigation.state.isTransitioning
	local CountScenes = #Scenes
	local IsModeMatch: boolean = p2.mode == StackPresentationStyleModule.Modal or p2.mode == StackPresentationStyleModule.Overlay
	local TopMostOpaqueSceneIndex = 0
	
	for i = CountScenes, 1, -1 do
		local Scene = Scenes[i]
		local AssignResult = if Scene.descriptor.options then Object.assign(table.clone(Tbl), Scene.descriptor.options) else table.clone(Tbl)
		
		if AssignResult.transparent or IsModeMatch and AssignResult.overlayEnabled or IsTransitioning and i == CountScenes then
			continue
		end
		TopMostOpaqueSceneIndex = i
		break
	end
	return {
		topMostOpaqueSceneIndex = TopMostOpaqueSceneIndex,
		transitionConfig = StackViewTransitionConfigsModule.getTransitionConfig(p2.transitionConfig, p2.transitionProps, p2.lastTransitionProps, p2.mode)
	}
end

function StackViewLayout.didMount(p3)
	p3._isMounted = true
	p3._positionDisconnector = p3.props.transitionProps.position:onStep(function(...)
		-- upvalues: p3 (copy)
		p3:_onPositionStep(...)
	end)
end

function StackViewLayout.willUnmount(p3)
	p3._isMounted = false
	
	if p3._positionDisconnector then
		p3._positionDisconnector()
		p3._positionDisconnector = nil
	end
end

function StackViewLayout.didUpdate(p3, p4)
	local Position = p3.props.transitionProps.position
	
	if Position ~= p4.transitionProps.position then
		p3._positionDisconnector()
		p3._positionDisconnector = Position:onStep(function(...)
			-- upvalues: p3 (copy)
			p3:_onPositionStep(...)
		end)
	end
end

function StackViewLayout._onPositionStep(p3, _positionLastValue)
	if p3._isMounted then
		p3._positionLastValue = _positionLastValue
	end
end

return StackViewLayout