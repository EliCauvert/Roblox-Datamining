-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local ConfigModule = require(script.Parent.Config)

local function trimTrailingNewline(Text: string): string
	if Text:sub(-1, -1) == "\n" then
		return Text:sub(1, -2)
	else
		return Text
	end
end

return function(Callback, p1: string, p2)
	-- upvalues: ConfigModule (copy)
	if typeof(p1) ~= "string" then
		error("Bad argument #2 - expected a string for the name of the library")
	end
	if typeof(p2) ~= "table" then
		error("Bad argument #3 - expected a default config table for the library")
	end
	local T = {}
	local NewConfig = ConfigModule.new(p2)
	
	function T.init(p3)
		-- upvalues: T (copy), NewConfig (copy), Callback (copy), p1 (copy)
		setmetatable(T, nil)
		
		if p3 then
			NewConfig.set(p3)
		end
		T.Config = NewConfig.get()
		local CallbackResult = Callback(T.Config)
		
		for i, Value in pairs(CallbackResult) do
			T[i] = Value
		end
		local Traceback: string = debug.traceback()
		local Segment = if Traceback:sub(-1, -1) == "\n" then Traceback:sub(1, -2) else Traceback
		
		function T.init(p4)
			-- upvalues: p3 (copy), p1 (upval), Segment (copy)
			if p4 ~= p3 then
				local Traceback: string = debug.traceback()
				warn(string.format("%s has already been configured\nFirst init traceback:\n%s\nCurrent init traceback:\n%s", p1, Segment, if Traceback:sub(-1, -1) == "\n" then Traceback:sub(1, -2) else Traceback))
			end
		end
		
		return if _G.__UIBLOX_TRACK_USAGE__ then setmetatable(T, (getmetatable(CallbackResult))) else setmetatable(T, {
			__index = function(_, p4)
				-- upvalues: p1 (upval)
				error(("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), p1), 2)
			end,
			__newindex = function(_, p4, _)
				-- upvalues: p1 (upval)
				error(("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), p1), 2)
			end
		})
	end
	
	return (setmetatable(T, {
		__index = function(_, _)
			-- upvalues: p1 (copy)
			error(("You must call %s.init(config) before using it!"):format(p1), 2)
		end,
		__newindex = function(_, _, _)
			-- upvalues: p1 (copy)
			error(("You must call %s.init(config) before using it!"):format(p1), 2)
		end
	}))
end