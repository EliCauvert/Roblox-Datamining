local Parent = script:FindFirstAncestor("Host").Parent
local ShowCloseOnlyAlertModule = require(script.Parent.showCloseOnlyAlert)
local WebViewsSupportedModule = require(script.Parent.webViewsSupported)
local DefaultFlagsFunction = require(Parent.Dev.HostDev.Generated.defaultFlags).defaultFlags
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return {
			getDevice = function()
				-- upvalues: p1 (upval)
				return p1
			end
		}
	end
end

DescribeFunction("webViewsSupported", function()
	-- upvalues: JestGlobalsModule (copy), ItFunction (copy), Callback (copy), ExpectFunction (copy), WebViewsSupportedModule (copy), DefaultFlagsFunction (copy)
	local GetServiceFunction = game.GetService
	local Flag = false
	JestGlobalsModule.beforeAll(function()
		-- upvalues: JestGlobalsModule (upval), Flag (ref), GetServiceFunction (copy)
		JestGlobalsModule.jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
			-- upvalues: Flag (upval), GetServiceFunction (upval)
			return if p1 == "RunService" then {
				IsStudio = function()
					-- upvalues: Flag (upval)
					return Flag
				end
			} else GetServiceFunction(game, p1)
		end)
	end)
	JestGlobalsModule.afterAll(function()
		-- upvalues: JestGlobalsModule (upval)
		JestGlobalsModule.jest.restoreAllMocks()
	end)
	JestGlobalsModule.beforeEach(function()
		-- upvalues: Flag (ref)
		Flag = false
	end)
	ItFunction("follows the EnableWebViewSupport policy outside Studio", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), WebViewsSupportedModule (upval)
		Callback({ policies = { EnableWebViewSupport = true } })
		ExpectFunction(WebViewsSupportedModule(false)).toBe(true)
		local v1 = "Desktop"
		Callback({
			policies = { EnableWebViewSupport = false },
			createDisplayStore = function()
				-- upvalues: v1 (copy)
				return {
					getDevice = function()
						-- upvalues: v1 (upval)
						return v1
					end
				}
			end
		})
		ExpectFunction(WebViewsSupportedModule(false)).toBe(false)
	end)
	ItFunction("answers true when EnableWebViewSupport is unset, except on the VR build", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), WebViewsSupportedModule (upval)
		local v1 = "Desktop"
		Callback({
			createDisplayStore = function()
				-- upvalues: v1 (copy)
				return {
					getDevice = function()
						-- upvalues: v1 (upval)
						return v1
					end
				}
			end
		})
		ExpectFunction(WebViewsSupportedModule(false)).toBe(true)
		local v2 = "VR"
		Callback({
			createDisplayStore = function()
				-- upvalues: v2 (copy)
				return {
					getDevice = function()
						-- upvalues: v2 (upval)
						return v2
					end
				}
			end
		})
		ExpectFunction(WebViewsSupportedModule(false)).toBe(false)
	end)
	ItFunction("follows FFlagDisableWebViewSupportInStudio in Studio, whatever the policy", function()
		-- upvalues: Flag (ref), DefaultFlagsFunction (upval), Callback (upval), ExpectFunction (upval), WebViewsSupportedModule (upval)
		Flag = true
		local DefaultFlagsResult = DefaultFlagsFunction()
		DefaultFlagsResult.FFlagDisableWebViewSupportInStudio = false
		Callback({ flags = DefaultFlagsResult })
		ExpectFunction(WebViewsSupportedModule(false)).toBe(true)
		local DefaultFlagsResult1 = DefaultFlagsFunction()
		DefaultFlagsResult1.FFlagDisableWebViewSupportInStudio = true
		Callback({
			flags = DefaultFlagsResult1,
			policies = { EnableWebViewSupport = true }
		})
		ExpectFunction(WebViewsSupportedModule(false)).toBe(false)
	end)
end)
DescribeFunction("showCloseOnlyAlert", function()
	-- upvalues: ItFunction (copy), Callback (copy), ShowCloseOnlyAlertModule (copy), ExpectFunction (copy)
	local function _(p1): number
		local Count = 0
		
		for _, call in p1.calls do
			if call.method == "closeDialog" then
				Count += 1
			end
		end
		return Count
	end
	
	local _ = function(p2)
		for _, call in p2.calls do
			if call.method == "showDialog" then
				return call.arguments[1]
			end
		end
		error("no showDialog call")
	end
	
	ItFunction("shows one close button and the X, and every way out closes the Dialog", function()
		-- upvalues: Callback (upval), ShowCloseOnlyAlertModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		ShowCloseOnlyAlertModule({ title = "Title", body = "Body", button = "Close" })
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				ExpectFunction(Argument.title).toBe("Title")
				ExpectFunction(Argument.body).toBe("Body")
				ExpectFunction(#Argument.actions).toBe(1)
				ExpectFunction(Argument.actions[1].text).toBe("Close")
				ExpectFunction(Argument.showCloseButton).toBe(true)
				Argument.actions[1].onActivated()
				local Count = 0
				
				for _, call1 in CallbackResult.calls do
					if call1.method == "closeDialog" then
						Count += 1
					end
				end
				ExpectFunction(Count).toBe(1)
				Argument.onDismiss()
				local Count1 = 0
				
				for _, call2 in CallbackResult.calls do
					if call2.method == "closeDialog" then
						Count1 += 1
					end
				end
				ExpectFunction(Count1).toBe(2)
				
				return
			end
		end
		error("no showDialog call")
		Argument = nil
	end)
end)