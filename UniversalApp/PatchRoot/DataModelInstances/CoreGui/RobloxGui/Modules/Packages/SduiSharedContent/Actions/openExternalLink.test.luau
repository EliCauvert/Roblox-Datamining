local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local SduiOpenExternalLinkActionModule = require(SduiSharedContent.Generated.Actions.SduiOpenExternalLinkAction)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback({})
	FnResult = Jest.fn()
end)

local function run(ActionParams)
	-- upvalues: FnResult (ref), SduiOpenExternalLinkActionModule (copy)
	SduiOpenExternalLinkActionModule.handler({ actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	}, nil)
end

local function dialogRequests()
	-- upvalues: v1 (ref)
	local Arguments = {}
	
	for _, call in v1.calls do
		if call.method == "showDialog" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

local function _(): number
	-- upvalues: v1 (ref)
	local Count = 0
	
	for _, call in v1.calls do
		if call.method == "closeDialog" then
			Count += 1
		end
	end
	return Count
end

DescribeFunction("OpenExternalLink", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), dialogRequests (copy), v1 (ref)
	ItFunction("SHOULD report a missing actionParams and open no Dialog", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), dialogRequests (upval)
		run(nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenExternalLink",
			message = "Missing actionParams"
		}, "Home")
		ExpectFunction(#dialogRequests()).toBe(0)
	end)
	ItFunction("SHOULD report a non-string or empty url and open no Dialog", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), dialogRequests (upval)
		run({ url = 5 })
		run({ url = "" })
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenExternalLink",
			message = "Invalid or missing url: 5",
			propName = "url"
		}, "Home")
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenExternalLink",
			message = "Invalid or missing url: ",
			propName = "url"
		}, "Home")
		ExpectFunction(#dialogRequests()).toBe(0)
	end)
	ItFunction("SHOULD open no Dialog and not run onContinue when skipLeaveConfirmation is set", function()
		-- upvalues: run (upval), ExpectFunction (upval), dialogRequests (upval), FnResult (upval)
		local Count = 0
		run({
			url = "https://example.com",
			skipLeaveConfirmation = true,
			onContinue = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		ExpectFunction(#dialogRequests()).toBe(0)
		ExpectFunction(Count).toBe(0)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD ask first, with Cancel then Continue", function()
		-- upvalues: run (upval), dialogRequests (upval), ExpectFunction (upval)
		run({ url = "https://example.com" })
		local DialogRequestsResult = dialogRequests()
		ExpectFunction(#DialogRequestsResult).toBe(1)
		ExpectFunction(DialogRequestsResult[1].title).toBe("Feature.GameDetails.Message.LeavingRobloxTitle")
		ExpectFunction(DialogRequestsResult[1].body).toBe("Feature.GameDetails.Message.ExternalLinkWarning")
		ExpectFunction(DialogRequestsResult[1].actions[1].text).toBe("Feature.GamePage.LabelCancelField")
		ExpectFunction(DialogRequestsResult[1].actions[1].variant).toBe("Standard")
		ExpectFunction(DialogRequestsResult[1].actions[2].text).toBe("Feature.GameDetails.Action.Continue")
		ExpectFunction(DialogRequestsResult[1].actions[2].variant).toBe("Emphasis")
	end)
	ItFunction("SHOULD close the Dialog on Cancel and run nothing", function()
		-- upvalues: run (upval), dialogRequests (upval), ExpectFunction (upval), v1 (upval)
		local Count = 0
		run({
			url = "https://example.com",
			onContinue = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		dialogRequests()[1].actions[1].onActivated()
		ExpectFunction(Count).toBe(0)
		local Count1 = 0
		
		for _, call in v1.calls do
			if call.method == "closeDialog" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end)
	ItFunction("SHOULD close the Dialog on Continue, then run onContinue", function()
		-- upvalues: run (upval), dialogRequests (upval), ExpectFunction (upval), v1 (upval), FnResult (upval)
		local Count = 0
		run({
			url = "https://example.com",
			onContinue = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		dialogRequests()[1].actions[2].onActivated()
		ExpectFunction(Count).toBe(1)
		local Count1 = 0
		
		for _, call in v1.calls do
			if call.method == "closeDialog" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report a throwing onContinue as FailedToExecuteAction", function()
		-- upvalues: run (upval), dialogRequests (upval), ExpectFunction (upval), FnResult (upval)
		run({
			url = "https://example.com",
			onContinue = function()
				error("boom", 0)
			end
		})
		dialogRequests()[1].actions[2].onActivated()
		ExpectFunction(FnResult).toHaveBeenCalledWith("FailedToExecuteAction", {
			name = "OpenExternalLink",
			message = "onContinue failed: boom"
		}, "Home")
	end)
end)