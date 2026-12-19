local function sameParameters(Parameters, Parameters1): boolean
	local Parameters2 = Parameters or {}
	local Parameters1_1 = Parameters1 or {}
	for i, value in Parameters2 do
		if Parameters1_1[i] ~= value then
			return false
		end
	end
	for i1 in Parameters1_1 do
		if Parameters2[i1] == nil then
			return false
		end
	end
	return true
end

local function parameterProblem(Parameters, Parameters1): string?
	local Parameters1_1 = Parameters1 or {}
	for i in Parameters1_1 do
		if Parameters == nil or Parameters[i] == nil then
			return `parameter "{i}" is not declared`
		end
	end
	local Parameters2 = Parameters or {}
	for i1, value in Parameters2 do
		local Parameter = Parameters1_1[i1]
		
		if Parameter == nil and value.isRequired then
			return `parameter "{i1}" ({value.type}) is required`
		elseif Parameter ~= nil and typeof(Parameter) ~= value.type then
			return `parameter "{i1}" must be a {value.type}`
		end
	end
	return nil
end

local function requiredProblem(Parameters): string?
	local Parameters1 = Parameters or {}
	for i, value in Parameters1 do
		if value.isRequired then
			return `parameter "{i}" is required, but a bar entry or view opens with none`
		end
	end
	return nil
end

local function pushedSubtabProblem(Parameters, p1, Parameters1): string?
	local Parameters1_1 = Parameters1 or {}
	local Parameters2 = Parameters or {}
	local Parameter = nil
	for i, value in Parameters2 do
		Parameter = Parameters1_1[i]
		
		if Parameter ~= nil and Parameter.type ~= value.type then
			return `parameter "{i}" is a {value.type}, but its container {p1} hands it a {Parameter.type}`
		elseif value.isRequired and (Parameter == nil or not Parameter.isRequired) then
			return `parameter "{i}" is required, but its container {p1} does not require it, and a subtab opens with its container's parameters`
		end
	end
	return nil
end

local list = {
	{
		id = "contextualParent",
		check = function(PromotesTo)
			return if PromotesTo.contextual and PromotesTo.hasParent then `route {PromotesTo.route} is contextual and declares a parent; a contextual page opens its own Screen Context and takes no "route.parent"` else nil
		end
	},
	{
		id = "rootParent",
		check = function(p2)
			return if p2.isRoot and p2.hasParent then `route {p2.route} is a view or a bar entry, the root of its chain; remove "route.parent"` else nil
		end
	},
	{
		id = "pushedSubtabParent",
		check = function(p2)
			return if p2.pushedSubtabOf == nil or not p2.hasParent then nil else `route {p2.route} is a subtab of {p2.pushedSubtabOf}, a page pushed with Back; its parent chain is its container's: remove "route.parent"`
		end
	},
	{
		id = "contextualPresentation",
		check = function(PromotesTo)
			return if PromotesTo.contextual and PromotesTo.presentation ~= nil then `route {PromotesTo.route}: a contextual page ("route.contextual": true) opens its own Screen Context; it takes no "route.presentation"` else nil
		end
	},
	{
		id = "promotesToContextual",
		check = function(p2)
			local PromotesTo = p2.promotesTo
			
			return if PromotesTo == nil or PromotesTo.contextual then nil else `route {p2.route}: "route.promotesTo" names {PromotesTo.route}, which is not a contextual page route ("contextual": true)`
		end
	},
	{
		id = "icon",
		check = function(p2)
			return if p2.icon == nil or string.match(p2.icon, "^%u%w*$") ~= nil then nil else `route {p2.route}: "icon" must be a Foundation IconName key (PascalCase, e.g. "House")`
		end
	}
}
local config = {
	patch = {
		version = "number",
		initial = "string",
		bar = "table",
		containers = "table",
		routes = "table",
		defaultSupport = "string"
	},
	bar = {
		id = "string",
		route = "string",
		labelKey = "string",
		icon = "string",
		parameters = "table",
		retap = "string",
		secondary = "boolean"
	},
	container = { subtabs = "table", initial = "string" },
	subtab = {
		id = "string",
		route = "string",
		labelKey = "string",
		navigationTti = "boolean"
	},
	role = { region = "string", contextual = "boolean" }
}

local function shapeProblem(List, p2, ContainersName): string?
	-- upvalues: config (copy)
	if typeof(List) ~= "table" then
		return `{ContainersName} is not an object`
	end
	local Entry = nil
	for i, value in List do
		Entry = config[p2][i]
		
		if Entry == nil then
			return `{ContainersName}.{i} is not a {p2} field`
		elseif typeof(value) ~= Entry then
			return `{ContainersName}.{i} must be a {Entry}`
		end
	end
	return nil
end

local config1 = { refresh = true, none = true }
local config2 = { content = true, support = true }

return table.freeze({
	VERSION = 1,
	ROUTE_RULES = list,
	routeProblem = function(Id, p3)
		-- upvalues: list (copy)
		for _, value in list do
			if value.id == Id then
				return value.check(p3)
			end
		end
		return `unknown route rule {Id}`
	end,
	decode = function(p4)
		-- upvalues: shapeProblem (copy), config1 (copy), config2 (copy)
		local v1 = nil
		
		local function _(p5)
			-- upvalues: v1 (ref)
			v1 = v1 or p5
		end
		
		local _ = function(p5, p6, p7)
			-- upvalues: shapeProblem (upval), v1 (ref)
			local ShapeProblemResult = shapeProblem(p5, p6, p7)
			
			if ShapeProblemResult then
				v1 = v1 or ShapeProblemResult
				
				return {}
			else
				return p5
			end
		end
		
		local _ = function(List, p5)
			-- upvalues: v1 (ref)
			local Count = 0
			
			for _ in List do
				Count += 1
			end
			if Count == #List then
				return List
			else
				local Message: string = `{p5} is not an array`
				v1 = v1 or Message
				
				return {}
			end
		end
		
		local _ = function(p6, p7, p8)
			-- upvalues: v1 (ref)
			if p6 == nil or p7[p6] then
				return p6
			else
				local Message: string = `{p8} is not one of its values`
				v1 = v1 or Message
				
				return nil
			end
		end
		
		local function parameters(Parameters, ParametersName)
			-- upvalues: v1 (ref)
			if Parameters == nil then
				return nil
			end
			local t = {}
			
			for i, parameter in Parameters do
				if typeof(parameter) == "table" then
					local Message: string = `{ParametersName}.{i} must be a string, number or boolean`
					v1 = v1 or Message
				else
					t[i] = parameter
				end
			end
			return t
		end
		
		local Patch = shapeProblem(p4, "patch", "override")
		local t = nil
		
		if Patch then
			v1 = v1 or Patch
			t = {}
		else
			t = p4
		end
		if t.version == nil then
			v1 = v1 or "override.version is missing"
		end
		local config = {
			version = t.version or 0,
			initial = t.initial,
			defaultSupport = t.defaultSupport
		}
		
		if t.bar ~= nil then
			local Bar = {}
			local Bar1 = t.bar
			local Count = 0
			
			for _ in Bar1 do
				Count += 1
			end
			local t1 = nil
			local v2 = nil
			local v3 = nil
			if Count == #Bar1 then
				t1 = Bar1
				v2 = nil
				v3 = nil
			else
				v1 = v1 or "override.bar is not an array"
				t1 = {}
				v2 = nil
				v3 = nil
			end
			for i, value in t1, v2, v3 do
				local OverrideName: string = `override.bar[{i}]`
				local Bar2 = shapeProblem(value, "bar", OverrideName)
				local t2 = nil
				
				if Bar2 then
					v1 = v1 or Bar2
					t2 = {}
				else
					t2 = value
				end
				local config3 = {
					id = t2.id or "",
					route = t2.route or "",
					labelKey = t2.labelKey or "",
					icon = t2.icon or "",
					parameters = parameters(t2.parameters, `{OverrideName}.parameters`)
				}
				local Retap = t2.retap
				local RetapName: string = `{OverrideName}.retap`
				local Retap1 = nil
				
				if Retap == nil or config1[Retap] then
					Retap1 = Retap
				else
					local Message: string = `{RetapName} is not one of its values`
					v1 = v1 or Message
					Retap1 = nil
				end
				config3.retap = Retap1
				config3.secondary = t2.secondary
				table.insert(Bar, config3)
			end
			config.bar = Bar
		end
		if t.containers ~= nil then
			local Containers = {}
			
			for i1, container in t.containers do
				local Container = shapeProblem(container, "container", `override.containers.{i1}`)
				local t3 = nil
				
				if Container then
					v1 = v1 or Container
					t3 = {}
				else
					t3 = container
				end
				local Subtabs = {}
				local Subtabs1 = t3.subtabs or {}
				local ContainersName: string = `override.containers.{i1}.subtabs`
				local Count = 0
				
				for _ in Subtabs1 do
					Count += 1
				end
				local v4 = nil
				local t4 = nil
				local v5 = nil
				if Count == #Subtabs1 then
					t4 = Subtabs1
					v4 = nil
					v5 = nil
				else
					local Message: string = `{ContainersName} is not an array`
					v1 = v1 or Message
					t4 = {}
					v4 = nil
					v5 = nil
				end
				for i2, value1 in t4, v4, v5 do
					local Subtab = shapeProblem(value1, "subtab", `override.containers.{i1}.subtabs[{i2}]`)
					local t5 = nil
					
					if Subtab then
						v1 = v1 or Subtab
						t5 = {}
					else
						t5 = value1
					end
					table.insert(Subtabs, {
						id = t5.id or "",
						route = t5.route or "",
						labelKey = t5.labelKey or "",
						navigationTti = t5.navigationTti
					})
				end
				Containers[i1] = { subtabs = Subtabs, initial = t3.initial or "" }
			end
			config.containers = Containers
		end
		if t.routes ~= nil then
			local Routes = {}
			
			for i3, route in t.routes do
				local Role = shapeProblem(route, "role", `override.routes.{i3}`)
				local t6 = nil
				
				if Role then
					v1 = v1 or Role
					t6 = {}
				else
					t6 = route
				end
				local t7 = {}
				local Region = t6.region
				local OverrideName: string = `override.routes.{i3}.region`
				local Region1 = nil
				
				if Region == nil or config2[Region] then
					Region1 = Region
				else
					local Message: string = `{OverrideName} is not one of its values`
					v1 = v1 or Message
					Region1 = nil
				end
				t7.region = Region1
				t7.contextual = t6.contextual
				Routes[i3] = t7
			end
			config.routes = Routes
		end
		if v1 then
			return nil, v1
		else
			return config, nil
		end
	end,
	merge = function(p6, p7)
		local Copy = table.clone(p6.routes)
		local Routes = p7.routes or {}
		for i, route in Routes do
			Copy[i] = route
		end
		local Bar = p7.bar
		
		if Bar ~= nil then
			local t = {}
			local Ids = {}
			
			for _, value in Bar do
				t[value.route] = (t[value.route] or 0) + 1
			end
			for _, value1 in p6.bar do
				if Ids[value1.route] == nil then
					Ids[value1.route] = value1.id
				end
			end
			local List = {}
			
			for _, value2 in Bar do
				if value2.id == "" and t[value2.route] == 1 then
					local Copy1 = table.clone(value2)
					Copy1.id = Ids[value2.route] or value2.route
					table.insert(List, Copy1)
				else
					table.insert(List, value2)
				end
			end
			Bar = List
		end
		local Containers = p7.containers
		
		if Containers ~= nil then
			local t = {}
			
			for i1, container in Containers do
				local Ids = {}
				local Container = p6.containers[i1]
				
				if Container ~= nil then
					for _, subtab in Container.subtabs do
						Ids[subtab.route] = subtab.id
					end
				end
				local List = {}
				
				for _, subtab1 in container.subtabs do
					if subtab1.id == "" then
						local Copy2 = table.clone(subtab1)
						Copy2.id = Ids[subtab1.route] or subtab1.route
						table.insert(List, Copy2)
					else
						table.insert(List, subtab1)
					end
				end
				t[i1] = { subtabs = List, initial = container.initial }
			end
			Containers = t
		end
		return {
			version = p7.version,
			initial = p7.initial or p6.initial,
			bar = Bar or p6.bar,
			containers = Containers or p6.containers,
			routes = Copy,
			defaultSupport = p7.defaultSupport or p6.defaultSupport
		}
	end,
	validate = function(p8, p9)
		-- upvalues: sameParameters (copy), requiredProblem (copy), parameterProblem (copy), pushedSubtabProblem (copy), list (copy)
		local List = {}
		
		local function _(p10)
			-- upvalues: List (copy)
			table.insert(List, p10)
		end
		
		local _ = function(p10, p11): boolean
			-- upvalues: p9 (copy), List (copy)
			if p9.routes[p10] == nil or p9.routes[p10].transient then
				table.insert(List, `{p11} names {p10}, which is not a navigable route in this app's registry`)
				
				return false
			else
				return true
			end
		end
		
		if p8.version ~= 1 then
			table.insert(List, `version {p8.version} is not {1}`)
			
			return { ok = false, problems = List }
		end
		local SubtabContainers = p9.subtabContainers
		
		if SubtabContainers == nil then
			table.insert(List, "the registry index has no subtabContainers: the shell's registryIndexOf must provide it (each pushed container's subtab a page's parent chain reaches -> that container)")
			
			return { ok = false, problems = List }
		end
		local t = {}
		local t8 = {}
		local t9 = {}
		local t10 = {}
		
		for _, value in p8.bar do
			t10[value.route] = (t10[value.route] or 0) + 1
		end
		for i, value1 in p8.bar do
			local Text: string = `bar[{i}]`
			local Id = value1.id
			local Entry = t9[value1.route]
			
			if (Id == nil or Id == "") and (t10[value1.route] or 0) > 1 then
				table.insert(List, `{Text} {value1.route} needs its id: several bar entries open it`)
			elseif Id == nil or Id == "" then
				table.insert(List, `{Text} {value1.route} needs its id`)
			elseif t8[Id] then
				table.insert(List, `{Text} lists id {Id} twice; an id is one bar entry`)
			else
				t8[Id] = true
			end
			if Entry == nil then
				t9[value1.route] = value1
			elseif (Entry.retap or "refresh") ~= (value1.retap or "refresh") or not sameParameters(Entry.parameters, value1.parameters) then
				table.insert(List, `{Text} {value1.id}: route {value1.route} is also entry {Entry.id}, with another retap or parameters`)
			end
			t[value1.route] = true
			local Route = value1.route
			local Flag = nil
			
			if p9.routes[Route] == nil or p9.routes[Route].transient then
				table.insert(List, `{Text} names {Route}, which is not a navigable route in this app's registry`)
				Flag = false
			else
				Flag = true
			end
			if Flag then
				local Parameters = p9.routes[value1.route].parameters
				local RequiredProblemResult = requiredProblem(Parameters) or parameterProblem(Parameters, value1.parameters)
				
				if RequiredProblemResult then
					table.insert(List, `{Text} {value1.route}: {RequiredProblemResult}`)
				end
			end
			if value1.labelKey == "" then
				table.insert(List, `{Text} {value1.route} needs its labelKey`)
			end
		end
		if #p8.bar == 0 then
			table.insert(List, "bar lists no entry")
		end
		if not t[p8.initial] then
			table.insert(List, `initial {p8.initial} is not a bar entry`)
		end
		local t11 = {}
		
		for i1, container in p8.containers do
			if #container.subtabs == 0 then
				table.insert(List, `containers.{i1} has no subtabs`)
			end
			local v6 = false
			local Routes = {}
			
			for _, subtab in container.subtabs do
				local ContainersName: string = `containers.{i1}`
				local Id = subtab.id
				
				if Id == nil or Id == "" then
					table.insert(List, `{ContainersName}: view {subtab.route} needs its id`)
				elseif Routes[Id] == nil then
					Routes[Id] = subtab.route
				else
					table.insert(List, `{ContainersName}: view {subtab.route}: id {Id} is also view {Routes[Id]}; an id is one subtab of its container`)
				end
				local Route1 = subtab.route
				local Flag1 = nil
				
				if p9.routes[Route1] == nil or p9.routes[Route1].transient then
					table.insert(List, `{ContainersName} names {Route1}, which is not a navigable route in this app's registry`)
					Flag1 = false
				else
					Flag1 = true
				end
				if Flag1 then
					local Route2 = p9.routes[i1]
					local RequiredProblemResult = if t[i1] then requiredProblem(p9.routes[subtab.route].parameters) else pushedSubtabProblem(p9.routes[subtab.route].parameters, i1, if Route2 == nil then nil else Route2.parameters)
					
					if RequiredProblemResult then
						table.insert(List, `{ContainersName}: view {subtab.route}: {RequiredProblemResult}`)
					end
				end
				if subtab.labelKey == "" then
					table.insert(List, `{ContainersName}: view {subtab.route} needs its labelKey`)
				end
				v6 = v6 or subtab.route == container.initial
				
				if t[subtab.route] then
					table.insert(List, `{ContainersName}: view {subtab.route} is a bar entry; a view is not a tab`)
				end
				if t11[subtab.route] ~= nil then
					table.insert(List, `{ContainersName}: view {subtab.route} is also a view of {t11[subtab.route]}`)
				end
				t11[subtab.route] = i1
			end
			if not v6 then
				table.insert(List, `containers.{i1}: initial {container.initial} is not one of its subtabs`)
			end
		end
		for container1 in p8.containers do
			local Route3 = p8.routes[container1]
			
			if not t[container1] then
				local ContainersName: string = `containers.{container1}`
				local Flag2 = nil
				
				if p9.routes[container1] == nil or p9.routes[container1].transient then
					table.insert(List, `{ContainersName} names {container1}, which is not a navigable route in this app's registry`)
					Flag2 = false
				else
					Flag2 = true
				end
				if Flag2 then
					if Route3 ~= nil and Route3.contextual then
						table.insert(List, `containers.{container1} is contextual; a container is a bar entry or a page pushed with Back`)
					elseif Route3 ~= nil and Route3.region == "support" then
						table.insert(List, `containers.{container1} is a support-region page; a container is a bar entry or a content page pushed with Back`)
					elseif t11[container1] ~= nil then
						table.insert(List, `containers.{container1} is a subtab of {t11[container1]}; a container's subtab is no container`)
					end
				end
			end
		end
		local DefaultSupport = p8.defaultSupport
		
		if DefaultSupport ~= nil then
			local Flag = nil
			if p9.routes[DefaultSupport] == nil or p9.routes[DefaultSupport].transient then
				table.insert(List, `defaultSupport names {DefaultSupport}, which is not a navigable route in this app's registry`)
				Flag = false
			else
				Flag = true
			end
			if Flag then
				local Route = p8.routes[DefaultSupport]
				local v7 = false
				local Parameters = p9.routes[DefaultSupport].parameters or {}
				for _, parameter in Parameters do
					v7 = v7 or parameter.isRequired == true
				end
				if Route == nil or Route.region ~= "support" then
					table.insert(List, `defaultSupport {DefaultSupport} is not a support-region page (routes.{DefaultSupport}.region "support")`)
				elseif t[DefaultSupport] or p8.containers[DefaultSupport] ~= nil or t11[DefaultSupport] ~= nil then
					table.insert(List, `defaultSupport {DefaultSupport} is a bar entry, container or subtab; it is a page the SupportRegion shows`)
				elseif v7 then
					table.insert(List, `defaultSupport {DefaultSupport} declares a required route parameter; the shell opens it with none`)
				end
			end
		end
		local _ = function(p10): boolean
			-- upvalues: t11 (copy), t (copy)
			local Entry = t11[p10]
			
			return t[p10] == true or Entry ~= nil and t[Entry] == true
		end
		
		for i3, route in p8.routes do
			local RoutesName: string = `routes.{i3}`
			local Flag = nil
			
			if p9.routes[i3] == nil or p9.routes[i3].transient then
				table.insert(List, `{RoutesName} names {i3}, which is not a navigable route in this app's registry`)
				Flag = false
			else
				Flag = true
			end
			if Flag and route.contextual then
				if t[i3] or t11[i3] ~= nil then
					table.insert(List, `routes.{i3} is contextual but is a bar entry or a view`)
				elseif p9.parents[i3] then
					table.insert(List, `routes.{i3} is contextual but is a page's parent; a parent chain holds pages, views and bar entries only`)
				end
			end
		end
		local t12 = {}
		
		local _ = function(Route)
			-- upvalues: t12 (copy)
			local Entry = t12[Route]
			
			if Entry == nil then
				local config = { route = Route }
				t12[Route] = config
				
				return config
			else
				return Entry
			end
		end
		
		for Route, route1 in p9.routes do
			local Entry = t12[Route]
			local Entry1 = nil
			
			if Entry == nil then
				local config1 = { route = Route }
				t12[Route] = config1
				Entry1 = config1
			else
				Entry1 = Entry
			end
			Entry1.hasParent = route1.hasParent
			Entry1.contextual = p8.routes[Route] ~= nil and p8.routes[Route].contextual == true
			Entry1.presentation = route1.presentation
			local Entry2 = t11[Route]
			Entry1.isRoot = t[Route] == true or Entry2 ~= nil and t[Entry2] == true
			Entry1.pushedSubtabOf = if t11[Route] == nil or t[t11[Route]] then nil else t11[Route]
			
			if route1.promotesTo ~= nil then
				local Route4 = p8.routes[route1.promotesTo]
				local Route5 = p9.routes[route1.promotesTo]
				Entry1.promotesTo = {
					route = route1.promotesTo,
					contextual = Route5 ~= nil and (not Route5.transient and (Route4 ~= nil and Route4.contextual == true))
				}
			end
		end
		local t13 = {}
		local config = nil
		local CheckResult = nil
		
		for _, value2 in p8.bar do
			config = { route = value2.route, icon = value2.icon }
			CheckResult = "unknown route rule icon"
			
			for _, value3 in list do
				if value3.id == "icon" then
					CheckResult = value3.check(config)
					break
				end
			end
			if CheckResult and not t13[CheckResult] then
				t13[CheckResult] = true
				table.insert(List, CheckResult)
			end
		end
		local List1 = {}
		
		for i4 in t12 do
			table.insert(List1, i4)
		end
		table.sort(List1)
		
		for _, value5 in List1 do
			for _, value6 in list do
				local CheckResult1 = value6.check(t12[value5])
				
				if CheckResult1 then
					table.insert(List, CheckResult1)
				end
			end
		end
		for i2, parentRoot in p9.parentRoots do
			local Entry = t11[parentRoot]
			
			if t[parentRoot] ~= true and (Entry == nil or t[Entry] ~= true) then
				table.insert(List, `{i2}'s parent root {parentRoot} is no longer a bar entry or a bar entry's subtab`)
			end
		end
		local List2 = {}
		
		for subtabContainer in SubtabContainers do
			table.insert(List2, subtabContainer)
		end
		table.sort(List2)
		
		for _, value4 in List2 do
			local SubtabContainer = SubtabContainers[value4]
			
			if t11[value4] ~= SubtabContainer or t[SubtabContainer] then
				table.insert(List, `{value4} is no longer a subtab of {SubtabContainer}: a page's parent chain runs through it up {SubtabContainer}'s chain (an override keeps every pushed container a chain passes through, with that subtab)`)
			end
		end
		return { ok = #List == 0, problems = List }
	end
})