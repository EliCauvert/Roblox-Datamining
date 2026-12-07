local config = {
	self = "usage: /typing self on|off",
	motion = "usage: /typing motion reduced|normal|default",
	slot = "usage: /typing slot footer|reserved",
	stabilize = "usage: /typing stabilize on|off",
	trace = "usage: /typing trace on|off",
	fake = `usage: /typing fake <0-{12}|unknown>`,
	gap = `usage: /typing gap <0-{100}>`,
	hold = `usage: /typing hold <0-{10} seconds>`,
	collapse = `usage: /typing collapse <0-{1000} ms>`,
	expand = `usage: /typing expand <0-{1000} ms>`,
	mintransition = `usage: /typing mintransition <0-{2000} ms>`,
	flicker = `usage: /typing flicker <{100}-{10000} ms> [typers 1-{12}] | flicker off`
}

local function _(Text: string, p1, p2)
	if Text == nil or string.match(Text, "^%d+$") == nil then
		return nil
	else
		local Number: number? = tonumber(Text)
		
		return if Number == nil or p1 < Number or Number < (p2 or 0) then nil else Number
	end
end

local _ = function(Text: string, p1)
	if Text == nil or string.match(Text, "^%d+%.?%d*$") == nil then
		return nil
	else
		local Number: number? = tonumber(Text)
		
		return if Number == nil or p1 < Number then nil else Number
	end
end

local _ = function(p1)
	-- upvalues: config (copy)
	return { kind = "error", message = config[p1] }
end

return {
	MAX_FAKE_TYPERS = 12,
	MAX_GAP = 100,
	MAX_HOLD_SECONDS = 10,
	MAX_COLLAPSE_MS = 1000,
	MAX_EXPAND_MS = 1000,
	MAX_MIN_TRANSITION_MS = 2000,
	MIN_FLICKER_MS = 100,
	MAX_FLICKER_MS = 10000,
	parse = function(Text1: string)
		-- upvalues: config (copy)
		local List = {}
		
		for i in string.gmatch(string.lower(Text1), "%S+") do
			table.insert(List, i)
		end
		local Text: string = List[1]
		
		if Text == nil or string.sub(Text, 1, 7) ~= "/typing" then
			return nil
		end
		if Text ~= "/typing" then
			return {
				kind = "error",
				message = "/typing fake <n>|fake unknown|self on|off|motion reduced|normal|default|slot footer|reserved|gap <px>|flicker <ms> [n]|flicker off|stabilize on|off|hold <s>|collapse <ms>|expand <ms>|mintransition <ms>|trace on|off|clear|reset|state"
			}
		end
		local Entry = List[2]
		local Text2: string = List[3]
		
		if Entry == nil or Entry == "help" then
			return {
				kind = "help",
				message = "/typing fake <n>|fake unknown|self on|off|motion reduced|normal|default|slot footer|reserved|gap <px>|flicker <ms> [n]|flicker off|stabilize on|off|hold <s>|collapse <ms>|expand <ms>|mintransition <ms>|trace on|off|clear|reset|state"
			}
		end
		if Entry == "fake" then
			if Text2 == "unknown" then
				return { kind = "fakeUnknown" }
			end
			local Count = nil
			if Text2 == nil or string.match(Text2, "^%d+$") == nil then
				Count = nil
			else
				local Number: number? = tonumber(Text2)
				Count = if Number == nil or Number > 12 or Number < 0 then nil else Number
			end
			return if Count == nil then { kind = "error", message = config[Entry] } else { kind = "fake", count = Count }
		else
			if Entry == "self" then
				return if Text2 == "on" or Text2 == "off" then { kind = "self", enabled = Text2 == "on" } else { kind = "error", message = config[Entry] }
			end
			if Entry == "motion" then
				return if Text2 == "reduced" then { kind = "motion", reducedMotion = true } elseif Text2 == "normal" then { kind = "motion", reducedMotion = false } elseif Text2 == "default" then { kind = "motion" } else { kind = "error", message = config[Entry] }
			end
			if Entry == "slot" then
				return if Text2 == "footer" or Text2 == "reserved" then { kind = "slot", slot = Text2 } else { kind = "error", message = config[Entry] }
			end
			if Entry == "gap" then
				local Gap = nil
				if Text2 == nil or string.match(Text2, "^%d+$") == nil then
					Gap = nil
				else
					local Number: number? = tonumber(Text2)
					Gap = if Number == nil or Number > 100 or Number < 0 then nil else Number
				end
				return if Gap == nil then { kind = "error", message = config[Entry] } else { kind = "gap", gap = Gap }
			elseif Entry == "flicker" then
				if Text2 == "off" then
					return { kind = "flickerOff" }
				end
				local IntervalMs = nil
				if Text2 == nil or string.match(Text2, "^%d+$") == nil then
					IntervalMs = nil
				else
					local Number: number? = tonumber(Text2)
					IntervalMs = if Number == nil or Number > 10000 or Number < 100 then nil else Number
				end
				if IntervalMs == nil then
					return { kind = "error", message = config[Entry] }
				end
				local Count = 1
				
				if List[4] ~= nil then
					local Text3: string = List[4]
					local v1 = nil
					
					if Text3 == nil or string.match(Text3, "^%d+$") == nil then
						v1 = nil
					else
						local Number: number? = tonumber(Text3)
						v1 = if Number == nil or Number > 12 or Number < 1 then nil else Number
					end
					if v1 == nil then
						return { kind = "error", message = config[Entry] }
					end
					Count = v1
				end
				return { kind = "flicker", intervalMs = IntervalMs, count = Count }
			else
				if Entry == "stabilize" then
					return if Text2 == "on" or Text2 == "off" then { kind = "stabilize", enabled = Text2 == "on" } else { kind = "error", message = config[Entry] }
				end
				if Entry == "hold" then
					local Seconds = nil
					if Text2 == nil or string.match(Text2, "^%d+%.?%d*$") == nil then
						Seconds = nil
					else
						local Number: number? = tonumber(Text2)
						Seconds = if Number == nil or Number > 10 then nil else Number
					end
					return if Seconds == nil then { kind = "error", message = config[Entry] } else { kind = "hold", seconds = Seconds }
				elseif Entry == "collapse" then
					local Ms = nil
					if Text2 == nil or string.match(Text2, "^%d+$") == nil then
						Ms = nil
					else
						local Number: number? = tonumber(Text2)
						Ms = if Number == nil or Number > 1000 or Number < 0 then nil else Number
					end
					return if Ms == nil then { kind = "error", message = config[Entry] } else { kind = "collapse", ms = Ms }
				elseif Entry == "expand" then
					local Number1 = nil
					if Text2 == nil or string.match(Text2, "^%d+$") == nil then
						Number1 = nil
					else
						local Number: number? = tonumber(Text2)
						Number1 = if Number == nil or Number > 1000 or Number < 0 then nil else Number
					end
					return if Number1 == nil then { kind = "error", message = config[Entry] } else { kind = "expand", ms = Number1 }
				else
					if Entry ~= "mintransition" then
						return if Entry == "trace" then if Text2 == "on" or Text2 == "off" then { kind = "trace", enabled = Text2 == "on" } else { kind = "error", message = config[Entry] } elseif Entry == "clear" or Entry == "reset" or Entry == "state" then { kind = Entry } else {
							kind = "error",
							message = `unknown subcommand '{Entry}', try /typing help`
						}
					end
					local Number2 = nil
					if Text2 == nil or string.match(Text2, "^%d+$") == nil then
						Number2 = nil
					else
						local Number: number? = tonumber(Text2)
						Number2 = if Number == nil or Number > 2000 or Number < 0 then nil else Number
					end
					return if Number2 == nil then { kind = "error", message = config[Entry] } else { kind = "mintransition", ms = Number2 }
				end
			end
		end
	end
}