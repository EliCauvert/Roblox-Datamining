-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = require(script.Parent.types)

local function createMockRouteState(Key, Params, Routes, IsTransitioning)
	local Data = {
		key = Key,
		routeName = Key,
		params = Params,
		isTransitioning = IsTransitioning
	}
	
	if Routes ~= nil then
		Data.routes = Routes
		Data.index = #Routes
	end
	return Data
end

return {
	createMockStackState = function(Key, Routes)
		local Data = {
			params = nil,
			isTransitioning = false,
			key = Key,
			routeName = Key
		}
		
		if Routes ~= nil then
			Data.routes = Routes
			Data.index = #Routes
		end
		return Data
	end,
	createMockSwitchState = function(Key, Routes)
		local Data = {
			params = nil,
			isTransitioning = nil,
			key = Key,
			routeName = Key
		}
		
		if Routes ~= nil then
			Data.routes = Routes
			Data.index = #Routes
		end
		return Data
	end,
	createMockScreenState = function(Key, Params)
		return {
			isTransitioning = nil,
			key = Key,
			routeName = Key,
			params = Params
		}
	end,
	createMockNavigationObject = function(State)
		return {
			state = State,
			dispatch = function(): boolean
				return true
			end,
			getParam = function(...) end,
			addListener = function(_, _)
				return { remove = function() end }
			end,
			isFocused = function() end,
			getChildNavigation = function(_)
				return nil
			end,
			router = {
				getScreenOptions = function(_, _)
					return {}
				end,
				getStateForAction = function(_, p1)
					return p1
				end,
				getComponentForRouteName = function(_)
					return function()
						return nil
					end
				end,
				getActionCreators = function()
					return {}
				end,
				childRouters = {}
			},
			_dangerouslyGetParent = function()
				return nil
			end
		}
	end
}