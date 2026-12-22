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
	local Children = ViewModelParent.createChildren(p3.liveHeadersOf("userInfo"), {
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
	local Children1 = ViewModelParent.createChildren(p3.liveHeadersOf("search"), {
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
	local Children2 = ViewModelParent.createChildren(p3.liveHeadersOf("notifications"), {
		identity = function(p4)
			return p4.key
		end,
		definition = require(Parent.NotificationsHeaderWidget.Components.NotificationsHeaderWidget).definition,
		inputs = function(p4)
			-- upvalues: t2 (copy)
			local Key = p4.key
			local Entry = t2[Key]
			
			if Entry then
				return Entry
			else
				local t = {}
				t2[Key] = t
				
				return t
			end
		end,
		attached = p3.attached
	})
	local t3 = {}
	local Children3 = ViewModelParent.createChildren(p3.liveHeadersOf("buyRobux"), {
		identity = function(p4)
			return p4.key
		end,
		definition = require(Parent.BuyRobuxHeaderWidget.Components.BuyRobuxHeaderWidget).definition,
		inputs = function(p4)
			-- upvalues: t3 (copy)
			local Key = p4.key
			local Entry = t3[Key]
			
			if Entry then
				return Entry
			else
				local t = {}
				t3[Key] = t
				
				return t
			end
		end,
		attached = p3.attached
	})
	local t4 = {}
	
	return {
		viewModelsOf = function(Identity)
			-- upvalues: t4 (copy), Children (copy), SignalsModule (upval), Children1 (copy), Children2 (copy), Children3 (copy)
			local Entry = t4[Identity]
			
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
					notifications = SignalsModule.createComputed(function(p6)
						-- upvalues: Children2 (copy), Identity (copy)
						for _, value in Children2(p6) do
							if value.identity == Identity then
								return value.viewModel
							end
						end
						return nil
					end),
					buyRobux = SignalsModule.createComputed(function(p7)
						-- upvalues: Children3 (copy), Identity (copy)
						for _, value in Children3(p7) do
							if value.identity == Identity then
								return value.viewModel
							end
						end
						return nil
					end)
				}
				t4[Identity] = config
				
				return config
			end
		end,
		forget = function(p6)
			-- upvalues: t4 (copy), t (copy), t1 (copy), t2 (copy), t3 (copy)
			for i in t4 do
				if not p6[i] then
					t4[i] = nil
				end
			end
			for i1 in t do
				if not p6[i1] then
					t[i1] = nil
				end
			end
			for i2 in t1 do
				if not p6[i2] then
					t1[i2] = nil
				end
			end
			for i3 in t2 do
				if not p6[i3] then
					t2[i3] = nil
				end
			end
			for i4 in t3 do
				if not p6[i4] then
					t3[i4] = nil
				end
			end
		end
	}
end