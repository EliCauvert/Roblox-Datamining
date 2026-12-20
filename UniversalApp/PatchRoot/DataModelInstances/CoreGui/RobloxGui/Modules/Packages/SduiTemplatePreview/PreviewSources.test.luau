local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local config = { environment = "production", ownerId = "" }

local function serve(Callback)
	-- upvalues: CreateTestRobloxAppHostModule (copy), SetRuntimeHostFunction (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({})
	local Count = 0
	TestRobloxAppHostModule.transport = {
		request = function(_, Callback1: (any) -> ())
			-- upvalues: Count (ref), Callback (copy)
			Count += 1
			Callback1(Callback(Count))
			
			return function() end
		end
	}
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	
	return function()
		-- upvalues: Count (ref)
		return Count
	end
end

AfterEachFunction(function()
	-- upvalues: SetRuntimeHostFunction (copy)
	SetRuntimeHostFunction(nil)
end)
DescribeFunction("PreviewSources", function()
	-- upvalues: ItFunction (copy), serve (copy), config (copy), ExpectFunction (copy)
	ItFunction("SHOULD follow the next page token and stop at the 40th page", function()
		-- upvalues: serve (upval), config (upval), ExpectFunction (upval)
		local ServeResult = serve(function()
			return {
				ok = true,
				status = 200,
				body = "{\"templates\":[{\"template\":{\"templateId\":\"t\",\"status\":\"ACTIVE\"}}],\"nextPageToken\":\"more\"}",
				headers = {}
			}
		end)
		local Flag = false
		require(script.Parent.PreviewSources).create().templates.load(config):finally(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		task.wait()
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(ServeResult()).toBe(40)
	end)
	ItFunction("SHOULD keep a failure's text when a repeated load only reads the cached failed entry", function()
		-- upvalues: serve (upval), config (upval), ExpectFunction (upval)
		local ServeResult = serve(function()
			return {
				ok = false,
				status = 500,
				body = "{\"message\":\"boom\"}",
				headers = {}
			}
		end)
		local CreateResult = require(script.Parent.PreviewSources).create()
		CreateResult.templates.load(config):catch(function() end)
		task.wait()
		local FailureResult = CreateResult.templates.failure(false, config)
		ExpectFunction(FailureResult).toContain("500")
		CreateResult.templates.load(config):catch(function() end)
		task.wait()
		ExpectFunction(ServeResult()).toBe(1)
		ExpectFunction(CreateResult.templates.failure(false, config)).toBe(FailureResult)
	end)
end)