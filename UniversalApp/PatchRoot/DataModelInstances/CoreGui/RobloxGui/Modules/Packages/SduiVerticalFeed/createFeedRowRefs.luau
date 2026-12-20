local _ = script:FindFirstAncestor("SduiVerticalFeed").Parent

local function _(Callback: (any) -> (), Current)
	if type(Callback) == "function" then
		Callback(Current)
		
		return
	end
	if type(Callback) == "table" then
		Callback.current = Current
	end
end

return function(p1)
	local Flag = false
	local t = {}
	local t1 = {}
	
	local function _(Current, p2)
		if p2.onFrame ~= nil then
			p2.onFrame(Current, true)
		end
		local DefaultFocusRefFunction: (any) -> () = p2.defaultFocusRef
		
		if type(DefaultFocusRefFunction) == "function" then
			DefaultFocusRefFunction(Current)
			
			return
		end
		if type(DefaultFocusRefFunction) == "table" then
			DefaultFocusRefFunction.current = Current
		end
	end
	
	local _ = function(p2, p3)
		if p3.onFrame ~= nil then
			p3.onFrame(p2, false)
		end
		local DefaultFocusRefFunction: (any) -> () = p3.defaultFocusRef
		
		if type(DefaultFocusRefFunction) == "function" then
			DefaultFocusRefFunction(nil)
			
			return
		end
		if type(DefaultFocusRefFunction) == "table" then
			DefaultFocusRefFunction.current = nil
		end
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: Flag (ref), t (copy)
		Flag = true
		
		for Current, value in t do
			if value.onFrame ~= nil then
				value.onFrame(Current, true)
			end
			local DefaultFocusRefFunction: (any) -> () = value.defaultFocusRef
			
			if type(DefaultFocusRefFunction) == "function" then
				DefaultFocusRefFunction(Current)
			elseif type(DefaultFocusRefFunction) == "table" then
				DefaultFocusRefFunction.current = Current
			end
		end
		p2.onDispose(function()
			-- upvalues: Flag (upval), t (upval)
			Flag = false
			
			for i, value in t do
				if value.onFrame ~= nil then
					value.onFrame(i, false)
				end
				local DefaultFocusRefFunction: (any) -> () = value.defaultFocusRef
				
				if type(DefaultFocusRefFunction) == "function" then
					DefaultFocusRefFunction(nil)
				elseif type(DefaultFocusRefFunction) == "table" then
					DefaultFocusRefFunction.current = nil
				end
			end
		end)
	end)
	
	local _ = function(p3, p4)
		-- upvalues: t (copy), Flag (ref)
		local config = {
			onFrame = p3.onFrame,
			defaultFocusRef = if p4 then nil else p3.defaultFocusRef
		}
		local v1 = nil
		
		return function(Current)
			-- upvalues: v1 (ref), t (upval), Flag (upval), config (copy)
			local v2 = v1
			v1 = Current
			
			if v2 ~= nil then
				t[v2] = nil
				
				if Flag then
					if config.onFrame ~= nil then
						config.onFrame(v2, false)
					end
					local DefaultFocusRefFunction: (any) -> () = config.defaultFocusRef
					
					if type(DefaultFocusRefFunction) == "function" then
						DefaultFocusRefFunction(nil)
					elseif type(DefaultFocusRefFunction) == "table" then
						DefaultFocusRefFunction.current = nil
					end
				end
			end
			if Current ~= nil then
				t[Current] = config
				
				if Flag then
					if config.onFrame ~= nil then
						config.onFrame(Current, true)
					end
					local DefaultFocusRefFunction1: (any) -> () = config.defaultFocusRef
					
					if type(DefaultFocusRefFunction1) == "function" then
						DefaultFocusRefFunction1(Current)
						
						return
					end
					if type(DefaultFocusRefFunction1) == "table" then
						DefaultFocusRefFunction1.current = Current
					end
				end
			end
		end
	end
	
	return {
		refOf = function(Definition, IsRow)
			-- upvalues: t1 (copy), t (copy), Flag (ref)
			local Entry = t1[Definition.key]
			local Definition1 = if Entry == nil then nil else Entry.definition
			
			if Entry == nil or Definition1 == nil or Entry.isRow ~= IsRow or Definition1.onFrame ~= Definition.onFrame or not IsRow and Definition1.defaultFocusRef ~= Definition.defaultFocusRef then
				local config = {
					onFrame = Definition.onFrame,
					defaultFocusRef = if IsRow then nil else Definition.defaultFocusRef
				}
				local v1 = nil
				
				local function Ref(Current)
					-- upvalues: v1 (ref), t (upval), Flag (upval), config (copy)
					local v2 = v1
					v1 = Current
					
					if v2 ~= nil then
						t[v2] = nil
						
						if Flag then
							if config.onFrame ~= nil then
								config.onFrame(v2, false)
							end
							local DefaultFocusRefFunction: (any) -> () = config.defaultFocusRef
							
							if type(DefaultFocusRefFunction) == "function" then
								DefaultFocusRefFunction(nil)
							elseif type(DefaultFocusRefFunction) == "table" then
								DefaultFocusRefFunction.current = nil
							end
						end
					end
					if Current ~= nil then
						t[Current] = config
						
						if Flag then
							if config.onFrame ~= nil then
								config.onFrame(Current, true)
							end
							local DefaultFocusRefFunction1: (any) -> () = config.defaultFocusRef
							
							if type(DefaultFocusRefFunction1) == "function" then
								DefaultFocusRefFunction1(Current)
								
								return
							end
							if type(DefaultFocusRefFunction1) == "table" then
								DefaultFocusRefFunction1.current = Current
							end
						end
					end
				end
				
				t1[Definition.key] = { definition = Definition, isRow = IsRow, ref = Ref }
				
				return Ref
			else
				return Entry.ref
			end
		end,
		keepOnly = function(Callback)
			-- upvalues: t1 (copy)
			for i in t1 do
				if not Callback(i) then
					t1[i] = nil
				end
			end
		end
	}
end