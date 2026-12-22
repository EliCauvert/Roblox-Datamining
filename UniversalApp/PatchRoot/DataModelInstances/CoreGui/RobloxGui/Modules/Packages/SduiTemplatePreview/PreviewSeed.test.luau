local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local SduiUsageAnalyticsModule = require(Parent.SduiBuilder.Analytics.SduiUsageAnalytics)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local ErrorCollectorModule = require(script.Parent.ErrorCollector)
local PreviewSeedModule = require(script.Parent.PreviewSeed)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1): number
	local Count = 0
	
	for _, call in p1.calls do
		if call.hostInterface == "analytics" and call.method ~= "reportError" then
			Count += 1
		end
	end
	return Count
end

local function emit()
	-- upvalues: GetSduiLoggerFunction (copy), SduiUsageAnalyticsModule (copy)
	GetSduiLoggerFunction().reportCounter("preview", nil, true)
	GetSduiLoggerFunction().reportSduiV2FeedStats({ topic = { itemCount = 1, position = 1 } }, "Page", nil, nil, nil)
	SduiUsageAnalyticsModule.sendTypeUsageEvent({
		page = "Page",
		version = "v2",
		componentTypes = { Text = true },
		actionTypes = {}
	})
	SduiUsageAnalyticsModule.sendParameterUsageEvent({
		page = "Page",
		version = "v2",
		props = { ["Text.text"] = true },
		actionParameters = {}
	})
end

DescribeFunction("PreviewSeed.install", function()
	-- upvalues: ItFunction (copy), Callback (copy), PreviewSeedModule (copy), ErrorCollectorModule (copy), emit (copy), ExpectFunction (copy)
	ItFunction("SHOULD send no SDUI telemetry while installed and the logger's own after", function()
		-- upvalues: Callback (upval), PreviewSeedModule (upval), ErrorCollectorModule (upval), emit (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local InstallResult: () -> () = PreviewSeedModule.install(ErrorCollectorModule.create(function() end), function() end)
		emit()
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "analytics" and call.method ~= "reportError" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		InstallResult()
		emit()
		local Count1 = 0
		
		for _, call1 in CallbackResult.calls do
			if call1.hostInterface == "analytics" and call1.method ~= "reportError" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBeGreaterThan(0)
	end)
end)

local function printedWhile(Callback: () -> ()): string
	-- upvalues: WaitUntilModule (copy)
	local List = {}
	local MessageOutConnection = game:GetService("LogService").MessageOut:Connect(function(Message)
		-- upvalues: List (copy)
		table.insert(List, Message)
	end)
	Callback()
	WaitUntilModule(function(): boolean
		-- upvalues: List (copy)
		return string.find(table.concat(List, "\n"), "[SduiTemplatePreview] FailedToFindTemplate", 1, true) ~= nil
	end, "the log service delivers the printed error", 100)
	MessageOutConnection:Disconnect()
	
	return table.concat(List, "\n")
end

DescribeFunction("the preview's error logger", function()
	-- upvalues: AfterEachFunction (copy), ItFunction (copy), ErrorCollectorModule (copy), PreviewSeedModule (copy), printedWhile (copy), ExpectFunction (copy), Callback (copy), GetSduiLoggerFunction (copy)
	local InstallResult = nil
	AfterEachFunction(function()
		-- upvalues: InstallResult (ref)
		if InstallResult ~= nil then
			InstallResult()
			InstallResult = nil
		end
	end)
	ItFunction("SHOULD print a reported error to the Output, as lua-apps' preview logger does", function()
		-- upvalues: ErrorCollectorModule (upval), PreviewSeedModule (upval), printedWhile (upval), ExpectFunction (upval)
		local Logger = PreviewSeedModule.createDependencies((ErrorCollectorModule.create(function() end))).logger
		ExpectFunction(string.find(printedWhile(function()
			-- upvalues: Logger (copy)
			Logger.reportError("FailedToFindTemplate", { name = "Row" }, "Page")
		end), "[SduiTemplatePreview] FailedToFindTemplate", 1, true) ~= nil).toBe(true)
	end)
	ItFunction("SHOULD print an error the builder's own logger reports while installed", function()
		-- upvalues: Callback (upval), InstallResult (ref), PreviewSeedModule (upval), ErrorCollectorModule (upval), printedWhile (upval), GetSduiLoggerFunction (upval), ExpectFunction (upval)
		Callback()
		InstallResult = PreviewSeedModule.install(ErrorCollectorModule.create(function() end), function() end)
		ExpectFunction(string.find(printedWhile(function()
			-- upvalues: GetSduiLoggerFunction (upval)
			GetSduiLoggerFunction().reportError("FailedToFindTemplate", { name = "Row" }, "Page")
		end), "[SduiTemplatePreview] FailedToFindTemplate", 1, true) ~= nil).toBe(true)
	end)
end)