local SignalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Signals)

return function(p1, p2)
	-- upvalues: SignalsModule (copy)
	local Window = p2.window
	local BoundFunction = p2.bound
	
	local function _(p3, p4): boolean
		-- upvalues: BoundFunction (copy), Window (copy)
		if BoundFunction then
			if BoundFunction(p3, p4) then
				return true
			elseif Window == nil then
				return false
			end
		end
		return Window == nil or Window.first(p4) <= p3 and p3 <= Window.last(p4)
	end
	
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: p2 (copy), BoundFunction (copy), Window (copy)
		local IdentityFunction = p2.identity
		local Inputs = p2.inputs
		local List = {}
		local ItemsResult = p2.items(p3)
		
		for i = 1, ItemsResult.count do
			local NoWindow = nil
			if not p2.isEager then
				repeat
					if BoundFunction then
						if BoundFunction(i, p3) then
							NoWindow = true
							break
						end
						if Window == nil then
							NoWindow = false
							break
						end
					end
					NoWindow = Window == nil or Window.first(p3) <= i and i <= Window.last(p3)
				until true
				if not NoWindow then
					continue
				end
			end
			local AtResult = ItemsResult.at(i)
			table.insert(List, {
				item = AtResult,
				index = i,
				identity = IdentityFunction(AtResult, i),
				inputs = Inputs
			})
		end
		return List
	end)
	local Computed1 = SignalsModule.createComputed(function(p4)
		-- upvalues: Computed (copy)
		local Indexes = {}
		
		for _, value in Computed(p4) do
			Indexes[value.identity] = value.index
		end
		return Indexes
	end)
	local Children = p1.createChildren(Computed, {
		identity = function(p5)
			return p5.identity
		end,
		definition = function(p5)
			-- upvalues: p2 (copy)
			local DefinitionResult = p2.definition(false)
			
			return if typeof(DefinitionResult) == "function" then DefinitionResult(p5.item) else DefinitionResult
		end,
		inputs = function(Item)
			return Item.inputs(Item.item, Item.index)
		end,
		lazy = if p2.isEager then nil else "onAttach",
		attached = function(p5, p6): boolean
			-- upvalues: Computed1 (copy), BoundFunction (copy), Window (copy)
			local ComputedResultEntry = Computed1(p6)[p5]
			
			if ComputedResultEntry == nil then
				return false
			elseif BoundFunction then
				if BoundFunction(ComputedResultEntry, p6) then
					return true
				elseif Window == nil then
					return false
				end
			end
			return Window == nil or Window.first(p6) <= ComputedResultEntry and ComputedResultEntry <= Window.last(p6)
		end
	})
	
	return SignalsModule.createComputed(function(p5)
		-- upvalues: Computed1 (copy), Children (copy)
		local ViewModels = {}
		local ComputedResult = Computed1(p5)
		
		for _, value in Children(p5) do
			local ComputedResultEntry = ComputedResult[value.identity]
			
			if ComputedResultEntry ~= nil then
				ViewModels[ComputedResultEntry] = value.viewModel
			end
		end
		return ViewModels
	end)
end