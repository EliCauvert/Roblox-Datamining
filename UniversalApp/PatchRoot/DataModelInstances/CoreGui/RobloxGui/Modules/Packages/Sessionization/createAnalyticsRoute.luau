local Parent = script:FindFirstAncestor("Sessionization").Parent
local SignalsModule = require(Parent.Signals)
local Sessionization = require(Parent.Host.createLogger)("Sessionization")

local function _(p1, p2)
	local ByParameter = p1.byParameter
	
	if ByParameter ~= nil then
		local RouteParameter = p2.routeParameters[ByParameter.parameter]
		local Identity = if type(RouteParameter) == "string" then ByParameter.identities[RouteParameter] else nil
		
		if Identity ~= nil then
			return Identity
		end
	end
	return p1
end

local _ = function(p1, p2)
	local Detail = p1.detail
	
	if Detail == nil then
		return nil
	else
		local RouteParameter = p2.routeParameters[Detail]
		
		return if RouteParameter == nil then nil else tostring(RouteParameter)
	end
end

local function isSameRoute(p1, List): boolean
	if #p1 ~= #List then
		return false
	end
	for i, value in List do
		local v1 = p1[i]
		
		if v1.key ~= value.key or v1.identity ~= value.identity or v1.detail ~= value.detail then
			return false
		end
	end
	return true
end

return function(p2, List, p3)
	-- upvalues: Sessionization (copy), SignalsModule (copy), isSameRoute (copy)
	local Flag = true
	
	for _ in List do
		Flag = false
		break
	end
	local t = {}
	
	local function project(List1, p4)
		-- upvalues: List (copy), t (copy), Flag (ref), p3 (copy), Sessionization (upval)
		local Entry = List[p4.name]
		
		if Entry == nil then
			if p4.kind ~= "transient" then
				local Entry1 = t[p4.name]
				
				if Entry1 == nil then
					local config = { name = p4.name }
					table.freeze(config)
					Entry1 = config
					t[p4.name] = config
					
					if not Flag then
						local Success, Result = pcall(p3.onUnmapped, p4.name)
						
						if not Success then
							Sessionization.warning(`analyticsUnmapped {p4.name}: {tostring(Result)}`, { name = p4.name })
						end
					end
				end
				table.insert(List1, { key = p4.key, route = p4.name, identity = Entry1 })
			end
			return
		else
			local config = { key = p4.key, route = p4.name }
			local ByParameter = Entry.byParameter
			local Identity1 = nil
			repeat
				if ByParameter ~= nil then
					local RouteParameter = p4.routeParameters[ByParameter.parameter]
					local Identity = if type(RouteParameter) == "string" then ByParameter.identities[RouteParameter] else nil
					
					if Identity ~= nil then
						Identity1 = Identity
						break
					end
				end
				Identity1 = Entry
			until true
			config.identity = Identity1
			local Detail = Entry.detail
			local Detail1 = nil
			
			if Detail == nil then
				Detail1 = nil
			else
				local RouteParameter = p4.routeParameters[Detail]
				Detail1 = if RouteParameter == nil then nil else tostring(RouteParameter)
			end
			config.detail = Detail1
			table.insert(List1, config)
		end
	end
	
	return SignalsModule.createComputed(function(p4)
		-- upvalues: p2 (copy), project (copy)
		local t = {}
		
		for _, value in p2.routeStack(p4) do
			project(t, value)
		end
		for _, value1 in p2.transients(p4) do
			project(t, value1)
		end
		return t
	end, isSameRoute)
end