-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local LuauModule = require("@std/luau")
local FsModule = require("@std/fs")
local JsonModule = require("@std/json")
local NetModule = require("@std/net")
local ProcessModule = require("@std/process")

local function parentDir(Arg) --[[ Line: 32 | Recovered 3 calls inlined by the compiler ]]
	return Arg:match("^(.*)/[^/]+$") or "."
end

local function isModuleDir(Text) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FsModule (copy)
	return FsModule.exists(Text .. "/init.lua") or FsModule.exists(Text .. "/init.luau")
end

local ParentDirResult = parentDir(ProcessModule.args[1])
local ParentDirResult1 = parentDir(parentDir(ParentDirResult))
local Text = ParentDirResult1 .. "/sentry-sdk/src"
local Arg = ProcessModule.args[2] or ProcessModule.env.SENTRY_DSN

if not Arg or Arg == "" then
	print("ERROR: no DSN provided.")
	print("  lute TestErrorReporter.lua \"<your-sentry-dsn>\"")
	print("  or set SENTRY_DSN in the environment")
	ProcessModule.exit(1)
end
for _, Value in {
	ParentDirResult .. "/Sentry/SentryReporter.lua",
	Text .. "/Client.lua"
} do
	if not FsModule.exists(Value) then
		print(`ERROR: cannot find {Value}`)
		ProcessModule.exit(1)
	end
end
local Methods = {
	JSONEncode = function(_, p1)
		-- upvalues: JsonModule (copy)
		return JsonModule.serialize(p1)
	end,
	JSONDecode = function(_, p1)
		-- upvalues: JsonModule (copy)
		return JsonModule.deserialize(p1)
	end,
	RequestInternal = function(_, p1)
		-- upvalues: NetModule (copy)
		return {
			Start = function(_, Callback: (any, any) -> ())
				-- upvalues: NetModule (upval), p1 (copy)
				local Success, Result = pcall(function()
					-- upvalues: NetModule (upval), p1 (upval)
					return NetModule.request(p1.Url, { method = p1.Method, headers = p1.Headers, body = p1.Body })
				end)
				
				if Success then
					Callback(true, {
						Success = Result.ok,
						StatusCode = Result.status,
						Body = Result.body,
						Headers = Result.headers
					})
				else
					Callback(false, (tostring(Result)))
				end
			end
		}
	end
}
local Data = {
	HttpService = Methods,
	RunService = {
		renderStepped = {
			Connect = function()
				return { Disconnect = function() end }
			end
		},
		IsStudio = function(_): boolean
			return false
		end,
		GetRobloxVersion = function(_): string
			return "version-9.999.0.9999999"
		end
	}
}
local Meta = setmetatable({ PlaceId = 0, JobId = "lute-test-job" }, {})

function Meta:GetService(p1)
	-- upvalues: Data (copy)
	return Data[p1]
end

function Meta:DefineFastFlag(p1, p2)
	return p1 == "SentryReportBreadcrumbs" or p2
end

function Meta:DefineFastInt(_, p1)
	return p1
end

local Data1 = {
	Dictionary = {
		join = function(...)
			local T = {}
			
			for i = 1, select("#", ...) do
				local Selected = select(i, ...)
				
				if type(Selected) == "table" then
					for i1, Value in pairs(Selected) do
						T[i1] = Value
					end
				end
			end
			return T
		end
	}
}
local Meta1 = setmetatable({}, {
	__index = function()
		return function()
			return function(): boolean
				return true
			end
		end
	end
})
local Data2 = {
	print = print,
	warn = print,
	error = error,
	assert = assert,
	pcall = pcall,
	xpcall = xpcall,
	type = type,
	typeof = typeof,
	tostring = tostring,
	tonumber = tonumber,
	next = next,
	pairs = pairs,
	ipairs = ipairs,
	select = select,
	unpack = unpack,
	setmetatable = setmetatable,
	getmetatable = getmetatable,
	rawget = rawget,
	rawset = rawset,
	rawequal = rawequal,
	rawlen = rawlen,
	string = string,
	table = table,
	math = math,
	os = os,
	coroutine = coroutine,
	bit32 = bit32,
	utf8 = utf8,
	buffer = buffer,
	tick = os.clock,
	game = Meta
}
local T = {}
local T1 = {}
local v1 = nil
local _ = nil

local function makeNode(p1, p2, p3) --[[ Line: 215 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (ref)
	return (setmetatable({ __path = p1, __name = p2, __parent = p3 }, v1))
end

v1 = {
	__index = function(p1, Text: string)
		-- upvalues: v1 (ref), makeNode (copy)
		if type(Text) == "string" and Text:sub(1, 2) == "__" then
			return (rawget(p1, Text))
		elseif Text == "Parent" then
			return p1.__parent
		elseif Text == "Name" then
			return p1.__name
		elseif Text == "FindFirstAncestor" then
			return function(_, Name)
				-- upvalues: p1 (copy)
				local Parent = p1.__parent
				while Parent ~= nil do
					if Parent.__name == Name then
						return Parent
					end
					Parent = Parent.__parent
				end
				return nil
			end
		else
			local Override = p1.__overrides and p1.__overrides[Text]
			
			return if Override == nil then makeNode(p1.__path .. "/" .. Text, Text, p1) else Override
		end
	end
}

local function getValue(ErrorReport)
	-- upvalues: FsModule (copy), T1 (copy), LuauModule (copy), getValue (ref), T (copy), Data2 (copy), isModuleDir (copy)
	assert(type(ErrorReport) == "table" and ErrorReport.__path, "custom require expects a module node")
	
	if ErrorReport.__value ~= nil then
		return ErrorReport.__value
	end
	local Path = ErrorReport.__path
	
	if isModuleDir(Path) then
		Path ..= "/init"
	end
	if T1[Path] ~= nil then
		return T1[Path]
	end
	local Text = Path .. ".lua"
	
	if not FsModule.exists(Text) then
		Text = Path .. ".luau"
	end
	local CompileResult = LuauModule.compile((FsModule.readFileToString(Text)))
	local v2 = LuauModule.load(CompileResult, Text, (setmetatable({ script = ErrorReport, require = getValue, _G = T }, { __index = Data2 })))()
	T1[Path] = v2
	
	return v2
end

local Meta2 = setmetatable({
	__name = "Packages",
	__parent = nil,
	__path = ParentDirResult1
}, v1)
local Meta21 = setmetatable({
	__name = "ErrorReporters",
	__path = ParentDirResult,
	__parent = Meta2
}, v1)
Meta2.__overrides = {
	ErrorReporters = Meta21,
	SentrySdk = setmetatable({ __name = "SentrySdk", __path = Text, __parent = Meta2 }, v1),
	Cryo = setmetatable({
		__name = "Cryo",
		__path = ParentDirResult1 .. "/Cryo",
		__parent = Meta2
	}, v1),
	t = setmetatable({
		__name = "t",
		__path = ParentDirResult1 .. "/t",
		__parent = Meta2
	}, v1)
}
Meta2.__overrides.Cryo.__value = Data1
Meta2.__overrides.t.__value = Meta1
local Value = getValue(Meta21.Sentry.SentryReporter)
local Value1 = getValue(Meta21.Sentry.ErrorReport)
local v2 = Arg:match("@([^/]+)") or "?"
local TestingTestErrorReporter = nil

local function summarizeBreadcrumbs(): string
	-- upvalues: TestingTestErrorReporter (ref)
	local List = {}
	
	for i, Breadcrumb in TestingTestErrorReporter.breadcrumbs do
		table.insert(List, string.format("      #%d [%s/%s] %s", i, tostring(Breadcrumb.type), tostring(Breadcrumb.category), (tostring(Breadcrumb.message))))
	end
	return table.concat(List, "\n")
end

local NewValue = Value.new({
	environment = "development",
	release = "error-reporter-test",
	httpService = Methods,
	dsn = Arg,
	sentryClientSuccessCallback = function()
		-- upvalues: v2 (copy), TestingTestErrorReporter (ref), Methods (copy), summarizeBreadcrumbs (copy)
		print("---- Sentry report accepted ----")
		print("  environment:", "development")
		print("  release:", "error-reporter-test")
		print("  dsn host:", v2)
		print("  level:", (tostring(TestingTestErrorReporter.level)))
		print("  message:", (tostring(TestingTestErrorReporter.message)))
		print("  attributes:", Methods:JSONEncode(TestingTestErrorReporter.attributes))
		print("  customMetadata:", Methods:JSONEncode(TestingTestErrorReporter.customMetadata))
		print("  breadcrumbs:", #TestingTestErrorReporter.breadcrumbs)
		
		if #TestingTestErrorReporter.breadcrumbs > 0 then
			print(summarizeBreadcrumbs())
		end
		print("--------------------------------")
	end,
	sentryClientFailureCallback = function(p2)
		print("[callback] sentryClientFailureCallback fired:", (tostring(p2)))
	end
})
TestingTestErrorReporter = Value1.fromMessageAndStack("Testing TestErrorReporter", "Script 'CartService', Line 142 - submitOrder\nScript 'PurchaseFlow', Line 88 - startCheckout", "error")
TestingTestErrorReporter:addAttributes({
	appVersion = "1.2.3",
	baseOs = "iOS",
	systemVersion = "17.5",
	deviceName = "iPhone 15",
	networkType = "wifi"
})
TestingTestErrorReporter:addCustomMetadata({ checkout = { cart_id = "cart_abc123", item_count = 3 } })
TestingTestErrorReporter:addBreadcrumb({
	type = "navigation",
	category = "navigation",
	message = "Opened Avatar editor",
	data = { from = "/home", to = "/avatar" },
	timestamp = os.time() - 10
})
TestingTestErrorReporter:addBreadcrumb({
	type = "ui",
	category = "ui.click",
	message = "Tapped Buy",
	level = "info"
})
print("Report breadcrumbs:", #TestingTestErrorReporter.breadcrumbs)
print("Sending error report to Sentry (context + threads + breadcrumbs)...")
NewValue:sendErrorReport(TestingTestErrorReporter)
NewValue:stop()
print("Done. Check the Sentry issue for the breadcrumb trail.")