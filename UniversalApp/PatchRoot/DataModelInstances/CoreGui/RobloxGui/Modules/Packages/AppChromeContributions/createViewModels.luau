local SignalsModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.Signals)

local function _(List, p1): boolean
	if #List ~= #p1 then
		return false
	end
	for i, value in List do
		if value ~= p1[i] then
			return false
		end
	end
	return true
end

local function sameLiveHeaders(List, p2): boolean
	if #List ~= #p2 then
		return false
	end
	local Flag = nil
	for i, value in List do
		local v1 = p2[i]
		
		if value.key == v1.key then
			local Actions = value.actions
			local Actions1 = v1.actions
			
			if #Actions == #Actions1 then
				Flag = true
				
				for i1, action in Actions do
					if action ~= Actions1[i1] then
						Flag = false
						break
					end
				end
			else
				Flag = false
			end
			if Flag then
				continue
			end
		end
		return false
	end
	return true
end

return function(p3)
	-- upvalues: SignalsModule (copy), sameLiveHeaders (copy)
	local ViewModelParent = p3.viewModelParent
	local ContextsFunction = p3.shell.state.contexts
	local Computed = SignalsModule.createComputed(function(p4)
		-- upvalues: ContextsFunction (copy), p3 (copy)
		local List = {}
		
		for _, value in ContextsFunction(p4) do
			for _, value1 in value.pageStack do
				if p3.barVisibleOf(value1.key)(p4) then
					table.insert(List, {
						key = value1.key,
						actions = p3.declaredActionsOf(value1.key)(p4)
					})
				end
			end
		end
		return List
	end, sameLiveHeaders)
	local t = {}
	local v2 = require(script.Parent.Generated.HeaderWidgets)({
		viewModelParent = ViewModelParent,
		liveHeadersOf = function(Value)
			-- upvalues: t (copy), SignalsModule (upval), Computed (copy)
			local Entry = t[Value]
			
			if Entry then
				return Entry
			else
				local Computed1 = SignalsModule.createComputed(function(p5)
					-- upvalues: Computed (upval), Value (copy)
					local List = {}
					
					for _, value in Computed(p5) do
						if table.find(value.actions, Value) then
							table.insert(List, value)
						end
					end
					return List
				end, function(List, p6): boolean
					if #List ~= #p6 then
						return false
					end
					for i, value in List do
						if value.key ~= p6[i].key then
							return false
						end
					end
					return true
				end)
				t[Value] = Computed1
				
				return Computed1
			end
		end,
		attached = function(p5, p6): boolean
			-- upvalues: p3 (copy)
			return p3.activeHeaderKey(p6) == p5 and p3.headerRatioOf(p5)(p6) > 0
		end,
		headerFitOf = p3.headerFitOf
	})
	ViewModelParent.scope.effect(function(p5)
		-- upvalues: Computed (copy), v2 (copy)
		local t = {}
		
		for _, value in Computed(p5) do
			t[value.key] = true
		end
		v2.forget(t)
	end)
	
	return v2.viewModelsOf
end