local Parent = script:FindFirstAncestor("PageRuntime").Parent
local ViewModelTreeModule = require(script.Parent.ViewModelTree)
local APPVIEWMODELROOTModule = require(script.Parent.APP_VIEW_MODEL_ROOT)

local function _(p1, p2, p3)
	return if p1 then p2 else p3
end

local _ = function(p1)
	return if p1.key == p1.name or string.sub(p1.key, 1, #p1.name + 1) == p1.name .. ":" then p1.key else `{p1.name} [{p1.key}]`
end

local function formatValue(Callback, p1): string
	if type(Callback) == "string" then
		local Text: string = Callback
		
		if #Text > 60 then
			Text = string.sub(Text, 1, 60) .. "..."
		end
		return string.format("%q", Text)
	else
		if type(Callback) == "function" then
			return "<function>"
		end
		if type(Callback) ~= "table" then
			return (tostring(Callback))
		end
		local v1 = p1[Callback]
		
		if v1 ~= nil then
			return `-> {v1}`
		end
		local CountCallback = #Callback
		
		if CountCallback > 0 then
			return `\{{CountCallback} items}`
		end
		local List = {}
		
		for i in Callback do
			table.insert(List, (tostring(i)))
		end
		table.sort(List)
		local Joined = table.concat(List, ", ", 1, (math.min(#List, 4)))
		
		return if #List > 4 then `\{{Joined}, ...}` else `\{{Joined}}`
	end
end

local function appendValues(List, ViewModel, Repeated, p2)
	-- upvalues: formatValue (copy)
	local Success, Result = pcall(function()
		-- upvalues: ViewModel (copy)
		return require(script.Parent.viewModelProps).viewModelProps(ViewModel, false)
	end)
	
	if not Success then
		table.insert(List, `{Repeated}  ! values failed: {tostring(Result)}`)
		
		return
	end
	local List1 = {}
	
	for i in Result do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	for _, value in List1 do
		table.insert(List, `{Repeated}  . {value} = {if string.match(value, "^on%u") then "<action>" else formatValue(Result[value], p2)}`)
	end
end

local function collectNames(p3, Keys)
	-- upvalues: collectNames (copy)
	if p3.viewModel ~= nil then
		Keys[p3.viewModel] = if p3.key == p3.name or string.sub(p3.key, 1, #p3.name + 1) == p3.name .. ":" then p3.key else `{p3.name} [{p3.key}]`
	end
	for _, child in p3.children do
		collectNames(child, Keys)
	end
end

local function appendNode(List, p4, Count: number, p5, p6)
	-- upvalues: appendValues (copy), appendNode (copy)
	local Repeated = string.rep("  ", Count)
	local AttachedFunction = p4.attached
	local Text = Repeated .. (if p4.key == p4.name or string.sub(p4.key, 1, #p4.name + 1) == p4.name .. ":" then p4.key else `{p4.name} [{p4.key}]`)
	
	if AttachedFunction ~= nil then
		Text ..= "  " .. if AttachedFunction(false) then "attached" else "detached"
	end
	table.insert(List, Text)
	
	if p5.values and p4.viewModel ~= nil then
		appendValues(List, p4.viewModel, Repeated, p6)
	end
	for _, child in p4.children do
		appendNode(List, child, Count + 1, p5, p6)
	end
end

local function appendRoot(List, APPVIEWMODELROOTModule1, p7, p8, p9)
	-- upvalues: APPVIEWMODELROOTModule (copy), ViewModelTreeModule (copy), appendNode (copy)
	local APPVIEWMODELROOTModule2 = if APPVIEWMODELROOTModule1 == APPVIEWMODELROOTModule then APPVIEWMODELROOTModule else `entry {APPVIEWMODELROOTModule1}: {p7.name}`
	local ViewModel = p7.viewModel
	
	if ViewModel == nil then
		if APPVIEWMODELROOTModule1 ~= APPVIEWMODELROOTModule then
			APPVIEWMODELROOTModule2 ..= "  (no page ViewModel)"
		end
	else
		local EntryStateOfResult = ViewModelTreeModule.entryStateOf(ViewModel)
		
		if EntryStateOfResult ~= nil then
			APPVIEWMODELROOTModule2 = (APPVIEWMODELROOTModule2 .. "  " .. (if EntryStateOfResult.isActive(false) then "active" else "inactive")) .. "  " .. (if EntryStateOfResult.attached(false) then "attached" else "detached")
		end
	end
	table.insert(List, APPVIEWMODELROOTModule2)
	
	for _, child in p7.children do
		appendNode(List, child, 1, p8, p9)
	end
end

return function(p10): string
	-- upvalues: Parent (copy), ViewModelTreeModule (copy), APPVIEWMODELROOTModule (copy), collectNames (copy), appendRoot (copy)
	if not pcall(require(Parent.Host.RuntimeHost).getRuntimeHost) then
		return "dumpViewModelTree: no runtime host is set"
	end
	local P17 = p10 or {}
	local RootsResult = ViewModelTreeModule.get().roots()
	local List = {}
	
	for i in RootsResult do
		if P17.root == nil or P17.root == i then
			table.insert(List, i)
		end
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: APPVIEWMODELROOTModule (upval)
		return if A == APPVIEWMODELROOTModule == (B == APPVIEWMODELROOTModule) then A < B else B == APPVIEWMODELROOTModule
	end)
	local t = {}
	
	if P17.values then
		for _, value in List do
			collectNames(RootsResult[value], t)
		end
	end
	local List1 = { `ViewModel tree: {#List} roots` }
	
	for _, value1 in List do
		appendRoot(List1, value1, RootsResult[value1], P17, t)
	end
	return table.concat(List1, "\n")
end