local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function pageDefinition(Name)
	return (table.freeze({
		name = Name,
		data = {
			request = {
				method = "GET",
				base = "apis",
				encoding = "json",
				name = Name,
				path = `/{Name}/v1`
			}
		}
	}))
end

local function _(p1, Body)
	p1.respond(function()
		-- upvalues: Body (copy)
		return { ok = true, status = 200, body = Body, headers = {} }
	end)
end

local function pageWithOther(Name, p1)
	-- upvalues: JsonAdapterModule (copy), PromiseModule (copy), CreatePageFunction (copy), pageDefinition (copy)
	local config = { isReady = false, begins = {} }
	local v1 = nil
	config.page = CreatePageFunction({
		definition = pageDefinition(Name),
		adapter = table.freeze({
			encoding = "json",
			decode = JsonAdapterModule.decode,
			apply = JsonAdapterModule.apply,
			applyWith = table.freeze({
				begin = function(Cause, Input, IsForced)
					-- upvalues: config (copy), p1 (copy), PromiseModule (upval), v1 (ref)
					table.insert(config.begins, { cause = Cause, input = Input, isForced = IsForced })
					
					if p1 then
						error("begin failed")
					end
					return PromiseModule.new(function(p2)
						-- upvalues: v1 (upval)
						v1 = p2
					end)
				end,
				isReady = function()
					-- upvalues: config (copy)
					return config.isReady
				end
			})
		})
	})
	
	function config.settleOther(IsReady)
		-- upvalues: config (copy), v1 (ref)
		config.isReady = IsReady
		local Callback: () -> () = v1
		v1 = nil
		
		if Callback then
			Callback()
		end
	end
	
	return config
end

DescribeFunction("ResponseAdapter.applyWith", function()
	-- upvalues: ItFunction (copy), Callback (copy), pageWithOther (copy), ExpectFunction (copy)
	ItFunction("SHOULD apply the page's response only once the other resource's send settled with data", function()
		-- upvalues: Callback (upval), pageWithOther (upval), ExpectFunction (upval)
		local Body = "{\"message\":\"hi\"}"
		Callback().respond(function()
			-- upvalues: Body (copy)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		local WithOther = pageWithOther("withOther")
		WithOther.page.load()
		ExpectFunction(WithOther.begins).toEqual({ { cause = "mount", isForced = false } })
		ExpectFunction(WithOther.page.uiStatus(false)).toBe("Loading")
		WithOther.settleOther(true)
		ExpectFunction(WithOther.page.uiStatus(false)).toBe("Resolved")
		ExpectFunction(WithOther.page.data(false)).toEqual({ message = "hi" })
		WithOther.page.refresh({ cause = "pull", input = { intent = "manual" } })
		ExpectFunction(WithOther.begins[2]).toEqual({
			cause = "pull",
			isForced = true,
			input = { intent = "manual" }
		})
	end)
	ItFunction("SHOULD fail the send when the other resource settled with no data", function()
		-- upvalues: Callback (upval), pageWithOther (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Body = "{\"message\":\"hi\"}"
		CallbackResult.respond(function()
			-- upvalues: Body (copy)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		local OtherFails = pageWithOther("otherFails")
		OtherFails.page.load()
		OtherFails.settleOther(false)
		ExpectFunction(OtherFails.page.uiStatus(false)).toBe("Error")
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("SHOULD report a begin that throws and still apply once its own response is in", function()
		-- upvalues: Callback (upval), pageWithOther (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Body = "{\"message\":\"hi\"}"
		CallbackResult.respond(function()
			-- upvalues: Body (copy)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		local BeginThrows = pageWithOther("beginThrows", true)
		BeginThrows.isReady = true
		BeginThrows.page.load()
		ExpectFunction(BeginThrows.page.uiStatus(false)).toBe("Resolved")
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	end)
end)