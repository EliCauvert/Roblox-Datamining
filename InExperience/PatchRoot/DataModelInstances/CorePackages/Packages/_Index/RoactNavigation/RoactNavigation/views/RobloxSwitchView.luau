-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local Object = require(Parent1.LuauPolyfill).Object
local ReactModule = require(Parent1.React)
local SceneViewModule = require(Parent.SceneView)
local Flags = { keepVisitedScreensMounted = false }
local RobloxSwitchView = ReactModule.Component:extend("RobloxSwitchView")

function RobloxSwitchView.getDerivedStateFromProps(p1, p2)
	-- upvalues: Object (copy), Flags (copy)
	local State = p1.navigation.state
	local Key = State.routes[State.index].key
	local Descriptors = p1.descriptors
	local Map = { [Key] = true }
	
	if Object.assign(table.clone(Flags), p1.navigationConfig or {}).keepVisitedScreensMounted and p2.visitedScreenKeys then
		for VisitedScreenKey in p2.visitedScreenKeys do
			if Descriptors[VisitedScreenKey] ~= nil then
				Map[VisitedScreenKey] = true
			end
		end
	end
	return { visitedScreenKeys = Map }
end

function RobloxSwitchView.init(p3)
	p3.state = {}
end

function RobloxSwitchView.render(p3)
	-- upvalues: ReactModule (copy), SceneViewModule (copy)
	local State = p3.props.navigation.state
	local ScreenProps = p3.props.screenProps
	local VisitedScreenKeys = p3.state.visitedScreenKeys
	local Key = State.routes[State.index].key
	local Frames = {}
	
	for i, Descriptor in p3.props.descriptors do
		local IsKeyMatch = i == Key
		
		if VisitedScreenKeys[i] == true then
			Frames["card_" .. i] = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ClipsDescendants = false,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, 0),
				Visible = IsKeyMatch
			}, {
				Content = ReactModule.createElement(SceneViewModule, {
					component = Descriptor.getComponent(),
					navigation = Descriptor.navigation,
					screenProps = ScreenProps
				})
			})
		end
	end
	return ReactModule.createElement("Folder", nil, Frames)
end

return RobloxSwitchView