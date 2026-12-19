local DeclaredChainOfModule = require(script.Parent.declaredChainOf)
local ReportShellErrorModule = require(script.Parent.reportShellError)
local StructureLookupOfModule = require(script.Parent.structureLookupOf)

local function copyParameters(Parameters)
	if Parameters == nil then
		return nil
	end
	local t = {}
	
	for i, parameter in Parameters do
		t[i] = { type = parameter.type, isRequired = parameter.isRequired }
	end
	return t
end

return function(p1, p2)
	-- upvalues: StructureLookupOfModule (copy), ReportShellErrorModule (copy), copyParameters (copy), DeclaredChainOfModule (copy)
	local t = {}
	local StructureLookupOfModuleResult = StructureLookupOfModule(p2)
	
	for _, value in p2.bar do
		t[value.route] = true
	end
	for i, container in p2.containers do
		if StructureLookupOfModuleResult.bar[i] ~= nil then
			for _, subtab in container.subtabs do
				t[subtab.route] = true
			end
		end
	end
	local t1 = {}
	
	local function reportCycle(p3)
		-- upvalues: t1 (copy), ReportShellErrorModule (upval)
		if p3 == nil then return end
		local MoveResult = table.move(p3, 1, #p3 - 1, 1, {})
		local v1 = 1
		
		for i, value in MoveResult do
			if value < MoveResult[v1] then
				v1 = i
			end
		end
		local List = {}
		
		for i1 = 0, #MoveResult - 1 do
			table.insert(List, MoveResult[(v1 + i1 - 1) % #MoveResult + 1])
		end
		table.insert(List, List[1])
		local Joined = table.concat(List, " -> ")
		
		if not t1[Joined] then
			t1[Joined] = true
			ReportShellErrorModule(if #MoveResult == 1 then `{List[1]}'s parent chain runs through its own subtab; a page under it records no tree root` else `the parent chains of {Joined} run through each other's subtabs; a page under them records no tree root`, { source = "AppShell", route = List[1] })
			
			return
		end
	end
	
	local Routes = {}
	local ParentRoots = {}
	local SubtabContainers = {}
	
	local function _(List)
		-- upvalues: SubtabContainers (copy)
		for i, value in List do
			SubtabContainers[i] = value
		end
	end
	
	local Parents = {}
	
	for _, page in p1.pages do
		Routes[page.name] = {
			transient = false,
			promotesTo = nil,
			parameters = copyParameters(page.options.parameters),
			hasParent = page.options.parent ~= nil,
			presentation = page.options.presentation
		}
		local DeclaredChainOfModuleResult, DeclaredChainOfModuleResult2, DeclaredChainOfModuleResult3 = DeclaredChainOfModule(p1, StructureLookupOfModuleResult, page.name, nil)
		reportCycle(DeclaredChainOfModuleResult2)
		
		for i1, value1 in DeclaredChainOfModuleResult3 do
			SubtabContainers[i1] = value1
		end
		local DeclaredChainOfModuleResultEntry = DeclaredChainOfModuleResult[1]
		
		for _, value2 in DeclaredChainOfModuleResult do
			Parents[value2] = true
		end
		if DeclaredChainOfModuleResultEntry ~= nil and t[DeclaredChainOfModuleResultEntry] then
			ParentRoots[page.name] = DeclaredChainOfModuleResultEntry
		end
		local Parent = page.options.parent
		
		if Parent ~= nil and typeof(Parent) ~= "string" then
			for route in Parent.routes do
				local DeclaredChainOfModuleResult1, DeclaredChainOfModuleResult2_1, DeclaredChainOfModuleResult3_1 = DeclaredChainOfModule(p1, StructureLookupOfModuleResult, page.name, { [Parent.parameter] = route })
				reportCycle(DeclaredChainOfModuleResult2_1)
				
				for i2, value3 in DeclaredChainOfModuleResult3_1 do
					SubtabContainers[i2] = value3
				end
				local DeclaredChainOfModuleResultEntry1 = DeclaredChainOfModuleResult1[1]
				
				for _, value4 in DeclaredChainOfModuleResult1 do
					Parents[value4] = true
				end
				if DeclaredChainOfModuleResultEntry1 ~= nil and t[DeclaredChainOfModuleResultEntry1] then
					ParentRoots[`{page.name} ({Parent.parameter}={route})`] = DeclaredChainOfModuleResultEntry1
				end
			end
		end
	end
	for _, transient in p1.transients do
		Routes[transient.name] = {
			transient = true,
			hasParent = false,
			presentation = nil,
			parameters = copyParameters(transient.options.parameters),
			promotesTo = transient.options.promotesTo
		}
	end
	return {
		routes = Routes,
		parentRoots = ParentRoots,
		parents = Parents,
		subtabContainers = SubtabContainers
	}
end