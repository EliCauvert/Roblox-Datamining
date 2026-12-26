-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local EventConnection = require(game:GetService("CorePackages").Packages.Roact).Component:extend("EventConnection")

function EventConnection.init(p1)
	p1.connection = nil
end

function EventConnection.didMount(p1)
	p1.connection = p1.props.event:Connect(p1.props.callback)
end

function EventConnection:render()
	return nil
end

function EventConnection.didUpdate(p1, p2)
	if p1.props.event ~= p2.event or p1.props.callback ~= p2.callback then
		p1.connection:Disconnect()
		p1.connection = p1.props.event:Connect(p1.props.callback)
	end
end

function EventConnection.willUnmount(p1)
	if p1.connection then
		p1.connection:Disconnect()
		p1.connection = nil
	end
end

return EventConnection