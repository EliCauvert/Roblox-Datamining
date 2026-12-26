-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ImmutableModule = require(script.Parent.Parent.Immutable)
local DataContextModule = require(script.Parent.Parent.Components.DataContext)

return function(p1, ...)
	-- upvalues: RoactModule (copy), ImmutableModule (copy), DataContextModule (copy)
	if not p1 then
		error("Expected component to be passed to connection, got nil.")
	end
	local T = {}
	
	for i = 1, select("#", ...) do
		T[i] = select(i, ...)
	end
	local ExtendResult = RoactModule.Component:extend((string.format("Consumer(%s)_DependsOn_%s", tostring(p1), T[1])))
	
	function ExtendResult.init(p2)
		-- upvalues: T (copy)
		local DevConsoles = {}
		
		for _, Value in pairs(T) do
			local DevConsole = p2.props.DevConsoleData[Value]
			
			if not DevConsole then
				error((string.format("%s %s", tostring(Value), "could not be found. Make sure DataProvider is above this consumer")))
				
				return
			end
			DevConsoles[Value] = DevConsole
		end
		p2:setState(DevConsoles)
	end
	
	function ExtendResult.render(p3)
		-- upvalues: ImmutableModule (upval), RoactModule (upval), p1 (copy)
		return RoactModule.createElement(p1, (ImmutableModule.JoinDictionaries(p3.props.componentProps, p3.state)))
	end
	
	return function(ComponentProps)
		-- upvalues: RoactModule (upval), DataContextModule (upval), ExtendResult (copy)
		return RoactModule.createElement(DataContextModule.Consumer, {
			render = function(DevConsoleData)
				-- upvalues: RoactModule (upval), ExtendResult (upval), ComponentProps (copy)
				return RoactModule.createElement(ExtendResult, {
					componentProps = ComponentProps,
					DevConsoleData = DevConsoleData
				})
			end
		})
	end
end