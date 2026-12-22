local TypedReactModule = require(script:FindFirstAncestor("AppShellDev").Parent.Parent.TypedReact.TypedReact)

return function()
	-- upvalues: TypedReactModule (copy)
	local Currents = {}
	local self = setmetatable({}, { __mode = "k" })
	
	local function _(Key)
		-- upvalues: self (copy), TypedReactModule (upval), Currents (copy)
		local SelfEntry = self[Key]
		
		if SelfEntry then
			return SelfEntry
		else
			local function CountedPage(p1)
				-- upvalues: TypedReactModule (upval), Currents (upval), Key (copy)
				local UseRefResult = TypedReactModule.useRef(nil)
				local Current = UseRefResult.current or { count = 0, name = p1.entry.name }
				UseRefResult.current = Current
				Current.count += 1
				local Key = p1.entry.key
				TypedReactModule.useEffect(function()
					-- upvalues: Currents (upval), Key (copy), Current (copy)
					Currents[Key] = Current
					
					return function()
						-- upvalues: Currents (upval), Key (upval), Current (upval)
						if Currents[Key] == Current then
							Currents[Key] = nil
						end
					end
				end, { Key, Current })
				
				return TypedReactModule.createElement(Key, p1)
			end
			
			self[Key] = CountedPage
			
			return CountedPage
		end
	end
	
	local _ = function(Tbl)
		-- upvalues: self (copy), TypedReactModule (upval), Currents (copy)
		if type(Tbl) == "table" and type(Tbl.react) == "function" then
			local React = Tbl.react
			local Copy = table.clone(Tbl)
			
			function Copy.react()
				-- upvalues: React (copy), self (upval), TypedReactModule (upval), Currents (upval)
				local v1 = React()
				local v2 = self[v1]
				
				if v2 then
					return v2
				else
					local function CountedPage(p1)
						-- upvalues: TypedReactModule (upval), Currents (upval), v1 (copy)
						local UseRefResult = TypedReactModule.useRef(nil)
						local Current = UseRefResult.current or { count = 0, name = p1.entry.name }
						UseRefResult.current = Current
						Current.count += 1
						local Key = p1.entry.key
						TypedReactModule.useEffect(function()
							-- upvalues: Currents (upval), Key (copy), Current (copy)
							Currents[Key] = Current
							
							return function()
								-- upvalues: Currents (upval), Key (upval), Current (upval)
								if Currents[Key] == Current then
									Currents[Key] = nil
								end
							end
						end, { Key, Current })
						
						return TypedReactModule.createElement(v1, p1)
					end
					
					self[v1] = CountedPage
					
					return CountedPage
				end
			end
			
			return Copy
		else
			return Tbl
		end
	end
	
	return {
		wrapRegistry = function(List)
			-- upvalues: self (copy), TypedReactModule (upval), Currents (copy)
			local t = {}
			
			for i, value in List do
				if type(value) == "table" and type(value.load) == "function" then
					local LoadFunction = value.load
					local Copy = table.clone(value)
					
					function Copy.load()
						-- upvalues: LoadFunction (copy), self (upval), TypedReactModule (upval), Currents (upval)
						local LoadResult = LoadFunction()
						
						if type(LoadResult) == "table" and type(LoadResult.react) == "function" then
							local ReactFunction = LoadResult.react
							local Copy = table.clone(LoadResult)
							
							function Copy.react()
								-- upvalues: ReactFunction (copy), self (upval), TypedReactModule (upval), Currents (upval)
								local v1 = ReactFunction()
								local v2 = self[v1]
								
								if v2 then
									return v2
								else
									local function CountedPage(p1)
										-- upvalues: TypedReactModule (upval), Currents (upval), v1 (copy)
										local UseRefResult = TypedReactModule.useRef(nil)
										local Current = UseRefResult.current or { count = 0, name = p1.entry.name }
										UseRefResult.current = Current
										Current.count += 1
										local Key = p1.entry.key
										TypedReactModule.useEffect(function()
											-- upvalues: Currents (upval), Key (copy), Current (copy)
											Currents[Key] = Current
											
											return function()
												-- upvalues: Currents (upval), Key (upval), Current (upval)
												if Currents[Key] == Current then
													Currents[Key] = nil
												end
											end
										end, { Key, Current })
										
										return TypedReactModule.createElement(v1, p1)
									end
									
									self[v1] = CountedPage
									
									return CountedPage
								end
							end
							
							return Copy
						else
							return LoadResult
						end
					end
					
					t[i] = Copy
				else
					t[i] = value
				end
			end
			return t
		end,
		renders = function(p1)
			-- upvalues: Currents (copy)
			local Current = Currents[p1]
			
			return if Current then Current.count else 0
		end,
		mounted = function()
			-- upvalues: Currents (copy)
			local Names = {}
			
			for i, current in Currents do
				Names[i] = current.name
			end
			return Names
		end
	}
end