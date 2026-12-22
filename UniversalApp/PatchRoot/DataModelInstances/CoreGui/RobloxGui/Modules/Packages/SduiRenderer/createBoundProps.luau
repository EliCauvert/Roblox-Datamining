local SignalsModule = require(script:FindFirstAncestor("SduiRenderer").Parent.Signals)

local function readSignals(p1, PropSignals, ExtraLocalPropSignals, Key, p2, p3)
	if ExtraLocalPropSignals then
		local Callback = ExtraLocalPropSignals[Key]
		
		if Callback then
			return true, Callback(p2)
		end
	end
	if p1 ~= nil and p1.read ~= nil then
		local ResolvedPropNames = p1.resolvedPropNames
		
		if ResolvedPropNames ~= nil and ResolvedPropNames[Key] then
			local ReadResult = p1:read(Key, p2, p3)
			
			if ReadResult == nil then
				return false, nil
			else
				return true, ReadResult.data
			end
		end
	end
	if PropSignals then
		local Callback1 = PropSignals[Key]
		
		if Callback1 then
			local CallbackResult = Callback1(p2)
			
			if CallbackResult ~= nil then
				return true, CallbackResult.data
			end
		end
	end
	return false, nil
end

local function _(p1, p2, p3, p4)
	-- upvalues: readSignals (copy)
	local ExtraLocalProps = p1.extraLocalProps
	
	if ExtraLocalProps and ExtraLocalProps[p2] ~= nil then
		return ExtraLocalProps[p2]
	else
		local Signals, Signals2 = readSignals(p1.config, p1.propSignals, p1.extraLocalPropSignals, p2, p3, p4)
		
		return if Signals then Signals2 elseif p1.props then p1.props[p2] else nil
	end
end

return {
	createBoundProps = function(Callback)
		-- upvalues: readSignals (copy), SignalsModule (copy)
		local t = {}
		local Reads = {}
		
		local function _(Key)
			-- upvalues: t (copy), SignalsModule (upval), Callback (copy), readSignals (upval)
			local Entry = t[Key]
			
			if Entry then
				return Entry
			else
				local v1 = nil
				local Computed = SignalsModule.createComputed(function(p1)
					-- upvalues: Callback (upval), Key (copy), readSignals (upval), v1 (ref)
					local v2 = Callback(p1)
					local Binding = if v2.bindings then v2.bindings[Key] else nil
					
					if Binding ~= nil then
						local ExtraLocalProps = v2.extraLocalProps
						local Prop = nil
						
						if ExtraLocalProps and ExtraLocalProps[Key] ~= nil then
							Prop = ExtraLocalProps[Key]
						else
							local v3, v4 = readSignals(v2.config, v2.propSignals, v2.extraLocalPropSignals, Key, p1, nil)
							Prop = if v3 then v4 elseif v2.props then v2.props[Key] else nil
						end
						if Prop ~= nil and not (Binding == "nonEmpty" and Prop == "") then
							v1 = Prop
						end
					end
					return v1
				end)
				t[Key] = Computed
				
				return Computed
			end
		end
		
		return {
			present = function(p1, p2, p3): boolean
				-- upvalues: Callback (copy), readSignals (upval)
				local CallbackResult = Callback(p2)
				local Binding = if CallbackResult.bindings then CallbackResult.bindings[p1] else nil
				
				if Binding == nil then
					return false
				end
				local ExtraLocalProps = CallbackResult.extraLocalProps
				local Signals1 = nil
				
				if ExtraLocalProps and ExtraLocalProps[p1] ~= nil then
					Signals1 = ExtraLocalProps[p1]
				else
					local Signals, Signals2 = readSignals(CallbackResult.config, CallbackResult.propSignals, CallbackResult.extraLocalPropSignals, p1, p2, p3)
					Signals1 = if Signals then Signals2 elseif CallbackResult.props then CallbackResult.props[p1] else nil
				end
				return Signals1 ~= nil and not (Binding == "nonEmpty" and Signals1 == "")
			end,
			value = function(Key)
				-- upvalues: Reads (copy), t (copy), SignalsModule (upval), Callback (copy), readSignals (upval)
				local Read = Reads[Key]
				
				if Read then
					return Read
				else
					local function read(p1)
						-- upvalues: Key (copy), t (upval), SignalsModule (upval), Callback (upval), readSignals (upval)
						local Entry = t[Key]
						local Callback1 = nil
						
						if Entry then
							Callback1 = Entry
						else
							local v1 = nil
							local Computed = SignalsModule.createComputed(function(p2)
								-- upvalues: Callback (upval), Key (copy), readSignals (upval), v1 (ref)
								local v2 = Callback(p2)
								local Binding = if v2.bindings then v2.bindings[Key] else nil
								
								if Binding ~= nil then
									local ExtraLocalProps = v2.extraLocalProps
									local Prop = nil
									
									if ExtraLocalProps and ExtraLocalProps[Key] ~= nil then
										Prop = ExtraLocalProps[Key]
									else
										local v3, v4 = readSignals(v2.config, v2.propSignals, v2.extraLocalPropSignals, Key, p2, nil)
										Prop = if v3 then v4 elseif v2.props then v2.props[Key] else nil
									end
									if Prop ~= nil and not (Binding == "nonEmpty" and Prop == "") then
										v1 = Prop
									end
								end
								return v1
							end)
							t[Key] = Computed
							Callback1 = Computed
						end
						return Callback1(p1)
					end
					
					Reads[Key] = read
					
					return read
				end
			end
		}
	end,
	isPresent = function(p1, p2): boolean
		return p2 ~= nil and not (p1 == "nonEmpty" and p2 == "")
	end,
	readSignals = readSignals
}