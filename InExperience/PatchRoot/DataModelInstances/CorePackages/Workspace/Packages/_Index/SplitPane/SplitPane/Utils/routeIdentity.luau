-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local _ = require(Parent.Navigation)
local AppNavigationRegistry = require(Parent.RobloxAppNavigation).AppNavigationRegistry

local function readNavState(p1)
	-- upvalues: FFlagSignalsNavP3Dispatch (copy), AppNavigationRegistry (copy)
	if not FFlagSignalsNavP3Dispatch then
		local Navigation = p1:getState().Navigation
		
		return if Navigation == nil then nil else Navigation.roactNavigationState
	elseif AppNavigationRegistry.isRegistered() then
		return AppNavigationRegistry.get().getState(false)
	else
		return nil
	end
end

local function matchesIdentity(p1, p2): boolean
	if p1.routeName == p2.name then
		local Params = p1.params
		
		return tostring(if Params == nil then nil else Params.detail) == tostring(p2.detail)
	else
		return false
	end
end

local function findOnFocusedPath(State, Callback)
	local State1 = State
	while State1 ~= nil do
		if Callback(State1) then
			return State1
		end
		local Routes = State1.routes
		
		if Routes == nil then
			return nil
		end
		State1 = Routes[State1.index]
	end
	return nil
end

return {
	findOnFocusedPath = findOnFocusedPath,
	findOpenRouteIdentity = function(p1, p2)
		-- upvalues: findOnFocusedPath (copy), FFlagSignalsNavP3Dispatch (copy), AppNavigationRegistry (copy)
		local State = nil
		if FFlagSignalsNavP3Dispatch then
			State = if AppNavigationRegistry.isRegistered() then AppNavigationRegistry.get().getState(false) else nil
		else
			local Navigation = p1:getState().Navigation
			State = if Navigation == nil then nil else Navigation.roactNavigationState
		end
		return (findOnFocusedPath(State, function(p3): boolean
			-- upvalues: p2 (copy)
			if p3.routeName == p2.name then
				local Params = p3.params
				
				return tostring(if Params == nil then nil else Params.detail) == tostring(p2.detail)
			else
				return false
			end
		end))
	end,
	snapshotRouteKeys = function(p1)
		-- upvalues: FFlagSignalsNavP3Dispatch (copy), AppNavigationRegistry (copy)
		local T = {}
		
		local function visit(p2)
			-- upvalues: T (copy), visit (copy)
			if p2 == nil then return end
			if p2.key ~= nil then
				T[p2.key] = true
			end
			if p2.routes ~= nil then
				for _, Route in p2.routes do
					visit(Route)
				end
			end
		end
		local State = nil
		
		if FFlagSignalsNavP3Dispatch then
			State = if AppNavigationRegistry.isRegistered() then AppNavigationRegistry.get().getState(false) else nil
		else
			local Navigation = p1:getState().Navigation
			State = if Navigation == nil then nil else Navigation.roactNavigationState
		end
		if State == nil then
			return T
		end
		if State.key ~= nil then
			T[State.key] = true
		end
		if State.routes ~= nil then
			for _, Route in State.routes do
				visit(Route)
			end
		end
		return T
	end
}