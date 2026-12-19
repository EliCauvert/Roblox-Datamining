local SignalsModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.Signals)

local function sameLiveHeaders(List, p1): boolean
	if #List ~= #p1 then
		return false
	end
	for i, value in List do
		if value.key ~= p1[i].key then
			return false
		end
	end
	return true
end

return function(p2)
	-- upvalues: SignalsModule (copy), sameLiveHeaders (copy)
	local ViewModelParent = p2.viewModelParent
	local ContextsFunction = p2.shell.state.contexts
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: ContextsFunction (copy), p2 (copy)
		local List = {}
		
		for _, value in ContextsFunction(p3) do
			for _, value1 in value.pageStack do
				if p2.barVisibleOf(value1.key)(p3) then
					table.insert(List, { key = value1.key })
				end
			end
		end
		return List
	end, sameLiveHeaders)
	local v1 = require(script.Parent.Generated.HeaderWidgets)({
		viewModelParent = ViewModelParent,
		liveHeaders = Computed,
		attached = function(p4, p5): boolean
			-- upvalues: p2 (copy)
			return p2.activeHeaderKey(p5) == p4 and p2.headerRatioOf(p4)(p5) > 0
		end,
		headerFitOf = p2.headerFitOf,
		presses = require(script.Parent.createHeaderActionsViewModel)()
	})
	ViewModelParent.scope.effect(function(p4)
		-- upvalues: Computed (copy), v1 (copy)
		local t = {}
		
		for _, value in Computed(p4) do
			t[value.key] = true
		end
		v1.forget(t)
	end)
	
	return v1.viewModelsOf
end