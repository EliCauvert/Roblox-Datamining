-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local DataConsumerModule = require(script.Parent.Parent.Parent.Components.DataConsumer)
local NetworkViewModule = require(script.Parent.NetworkView)
local ServerNetwork = RoactModule.Component:extend("ServerNetwork")

function ServerNetwork.init(p1, _)
	p1.state = { targetNetworkData = p1.props.ServerNetworkData }
end

function ServerNetwork.render(p1)
	-- upvalues: RoactModule (copy), NetworkViewModule (copy)
	return RoactModule.createElement(NetworkViewModule, {
		size = p1.props.size,
		searchTerm = p1.props.searchTerm,
		layoutOrder = p1.props.layoutOrder,
		targetNetworkData = p1.state.targetNetworkData
	})
end

return DataConsumerModule(ServerNetwork, "ServerNetworkData")