local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local SignalsModule = require(Parent.Signals)

local function _(p1, p2)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(p3)
		-- upvalues: p1 (copy), p2 (copy)
		for _, value in p1(p3) do
			if value.identity == p2 then
				return value.viewModel
			end
		end
		return nil
	end)
end

return function(p3)
	-- upvalues: Parent (copy), SignalsModule (copy)
	local ViewModelParent = p3.viewModelParent
	local t = {}
	local Children = ViewModelParent.createChildren(p3.liveHeaders, {
		identity = function(p4)
			return p4.key
		end,
		definition = require(Parent.UserInfoHeaderWidget.Components.UserInfoHeaderWidget).definition,
		inputs = function(p4)
			-- upvalues: t (copy), p3 (copy)
			local Key = p4.key
			local Entry = t[Key]
			
			if Entry then
				return Entry
			else
				local HeaderFitOfResult = p3.headerFitOf(Key)
				local config = {
					form = function(p5)
						-- upvalues: HeaderFitOfResult (copy)
						return HeaderFitOfResult.formOf("userInfo", p5)
					end
				}
				t[Key] = config
				
				return config
			end
		end,
		attached = p3.attached
	})
	local t1 = {}
	local Children1 = ViewModelParent.createChildren(p3.liveHeaders, {
		identity = function(p4)
			return p4.key
		end,
		definition = require(Parent.SearchHeaderWidget.Components.SearchHeaderWidget).definition,
		inputs = function(p4)
			-- upvalues: t1 (copy), p3 (copy)
			local Key = p4.key
			local Entry = t1[Key]
			
			if Entry then
				return Entry
			else
				local HeaderFitOfResult = p3.headerFitOf(Key)
				local config = {
					form = function(p5)
						-- upvalues: HeaderFitOfResult (copy)
						return HeaderFitOfResult.formOf("search", p5)
					end
				}
				t1[Key] = config
				
				return config
			end
		end,
		attached = p3.attached
	})
	local t2 = {}
	
	return {
		viewModelsOf = function(Identity)
			-- upvalues: t2 (copy), Children (copy), SignalsModule (upval), Children1 (copy), p3 (copy)
			local Entry = t2[Identity]
			
			if Entry then
				return Entry
			else
				local config = {
					userInfo = SignalsModule.createComputed(function(p4)
						-- upvalues: Children (copy), Identity (copy)
						for _, value in Children(p4) do
							if value.identity == Identity then
								return value.viewModel
							end
						end
						return nil
					end),
					search = SignalsModule.createComputed(function(p5)
						-- upvalues: Children1 (copy), Identity (copy)
						for _, value in Children1(p5) do
							if value.identity == Identity then
								return value.viewModel
							end
						end
						return nil
					end),
					notifications = p3.presses.notifications,
					buyRobux = p3.presses.buyRobux
				}
				t2[Identity] = config
				
				return config
			end
		end,
		forget = function(p4)
			-- upvalues: t2 (copy), t (copy), t1 (copy)
			for i in t2 do
				if not p4[i] then
					t2[i] = nil
				end
			end
			for i1 in t do
				if not p4[i1] then
					t[i1] = nil
				end
			end
			for i2 in t1 do
				if not p4[i2] then
					t1[i2] = nil
				end
			end
		end
	}
end