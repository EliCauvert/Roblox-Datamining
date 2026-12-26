-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RoactModule = require(script:FindFirstAncestor("AppChat").Parent.Roact)
local EmptyConversationPageModule = require(script.Parent.EmptyConversationPage)
local EmptyConversationScreen = RoactModule.PureComponent:extend("EmptyConversationScreen")
EmptyConversationScreen.defaultProps = { navigation = nil }

function EmptyConversationScreen.render(p1)
	-- upvalues: RoactModule (copy), EmptyConversationPageModule (copy)
	local Navigation = p1.props.navigation
	assert(type(Navigation) ~= "nil", "ChatConversationScreen should be wrapped with Roact Navigation")
	
	return RoactModule.createElement(EmptyConversationPageModule, {
		topBarHeight = Navigation.getScreenProps("topBarHeight", 0)
	})
end

return EmptyConversationScreen