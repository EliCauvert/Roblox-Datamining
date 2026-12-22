local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local LogService = game:GetService("LogService")
local FFlagDebugSquadLogsEnabled = false
Jest.mock(Parent.PlatformFlags.hostFlags, function()
	-- upvalues: FFlagDebugSquadLogsEnabled (ref)
	return function()
		-- upvalues: FFlagDebugSquadLogsEnabled (upval)
		return { FFlagDebugSquadLogsEnabled = FFlagDebugSquadLogsEnabled }
	end
end)
local LogModule = require(Squads.Log)

local function printed(Callback: () -> ())
	-- upvalues: LogService (copy)
	local List = {}
	local MessageOutConnection = LogService.MessageOut:Connect(function(Text: string, MessageType)
		-- upvalues: List (copy)
		if MessageType == Enum.MessageType.MessageOutput and string.sub(Text, 1, 8) == "[Squads]" then
			table.insert(List, Text)
		end
	end)
	Callback()
	task.wait()
	MessageOutConnection:Disconnect()
	
	return List
end

local config = { responseCode = 500, errorMessage = "HTTP 500" }
DescribeFunction("Log", function()
	-- upvalues: ItFunction (copy), FFlagDebugSquadLogsEnabled (ref), ExpectFunction (copy), printed (copy), LogModule (copy), config (copy), TryJsonDecodeFunction (copy)
	ItFunction("prints no debug line and keeps the short error text with the flag off", function()
		-- upvalues: FFlagDebugSquadLogsEnabled (upval), ExpectFunction (upval), printed (upval), LogModule (upval), config (upval)
		FFlagDebugSquadLogsEnabled = false
		ExpectFunction((printed(function()
			-- upvalues: LogModule (upval)
			LogModule.debug("hidden")
		end))).toEqual({})
		ExpectFunction(LogModule.httpError(config)).toBe("500")
	end)
	ItFunction("prints debug lines and the whole error as JSON with the flag on", function()
		-- upvalues: FFlagDebugSquadLogsEnabled (upval), ExpectFunction (upval), printed (upval), LogModule (upval), TryJsonDecodeFunction (upval), config (upval)
		FFlagDebugSquadLogsEnabled = true
		ExpectFunction((printed(function()
			-- upvalues: LogModule (upval)
			LogModule.debug(`Detail: {LogModule.serialize({ a = 1 })}`)
		end))).toEqual({ "[Squads] Detail: {\"a\":1}" })
		ExpectFunction((TryJsonDecodeFunction(LogModule.httpError(config)))).toEqual(config)
	end)
end)