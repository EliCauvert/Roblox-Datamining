-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script.Parent.Parent.Parent.Parent.React)
local SceneViewModule = require(script.Parent.Parent.SceneView)

return function(p1)
	-- upvalues: ReactModule (copy), SceneViewModule (copy)
	local State = p1.navigation.state
	local Descriptor = p1.descriptors[State.routes[State.index].key]
	
	return ReactModule.createElement(SceneViewModule, {
		component = Descriptor.getComponent(),
		navigation = Descriptor.navigation,
		screenProps = p1.screenProps
	})
end