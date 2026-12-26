-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local RoactModule = require(Parent.Roact)
local OtterModule = require(Parent.Otter)
local TModule = require(Parent.t)
local AnimatedComponent = RoactModule.PureComponent:extend("AnimatedComponent")
AnimatedComponent.validateProps = TModule.strictInterface({
	values = TModule.table,
	render = TModule.callback,
	options = TModule.optional(TModule.table)
})

function AnimatedComponent.update(p1, Values)
	-- upvalues: RoactModule (copy)
	local Nones = {}
	
	for i, Value in pairs(Values) do
		if type(i) == "function" then
			i(Value)
		else
			Nones[i] = Value
		end
	end
	for i, _ in pairs(p1.state) do
		if not Values[i] then
			Nones[i] = RoactModule.None
		end
	end
	if next(Nones) ~= nil then
		p1:setState(Nones)
	end
end

function AnimatedComponent.init(p2)
	-- upvalues: OtterModule (copy)
	p2:update(p2.props.values)
	p2.motor = OtterModule.createGroupMotor(p2.props.values)
	p2.motor:onStep(function(p3)
		-- upvalues: p2 (copy)
		p2:update(p3)
	end)
end

function AnimatedComponent.didUpdate(p2, p3)
	-- upvalues: OtterModule (copy)
	local Values = p2.props.values
	local Options = p2.props.options
	local IsNotOptionsMatch = Options ~= p3.options
	
	if Values ~= p3.values or IsNotOptionsMatch then
		local SpringResults = {}
		
		for i, Value in pairs(Values) do
			SpringResults[i] = OtterModule.spring(Value, Options)
		end
		p2.motor:setGoal(SpringResults)
	end
end

function AnimatedComponent.render(p4)
	return p4.props.render(p4.state)
end

function AnimatedComponent.willUnmount(p4)
	if p4.motor then
		p4.motor:destroy()
		p4.motor = nil
	end
end

return function(Values, Render, Options)
	-- upvalues: RoactModule (copy), AnimatedComponent (copy)
	return RoactModule.createElement(AnimatedComponent, { values = Values, options = Options, render = Render })
end