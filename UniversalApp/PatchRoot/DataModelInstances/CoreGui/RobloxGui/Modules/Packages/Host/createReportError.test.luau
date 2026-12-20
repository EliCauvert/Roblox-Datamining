local Parent = script:FindFirstAncestor("Host").Parent
local CreateReportErrorModule = require(Parent.Host.createReportError)
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("suppresses muted sources at call time, throws when unmuted, passes other calls through", function()
	-- upvalues: CreateFakeHostModule (copy), CreateReportErrorModule (copy), ExpectFunction (copy)
	local Copy = table.clone(CreateFakeHostModule().flags)
	local List = {}
	local ReportErrorModule: (any, any) -> () = CreateReportErrorModule({
		report = function(Err, Context)
			-- upvalues: List (copy)
			table.insert(List, { err = Err, context = Context })
		end,
		getFlags = function()
			-- upvalues: Copy (copy)
			return Copy
		end
	})
	Copy.FStringSuppressMutedErrorKeys = "Other,GameTileBadge"
	ReportErrorModule("suppressed", { source = "GameTileBadge", muted = true })
	ReportErrorModule("not an exact match", { source = "GameTile", muted = true, position = "Top" })
	ReportErrorModule("not muted", { source = "GameTileBadge" })
	ReportErrorModule("unkeyed", { muted = true })
	Copy.FStringSuppressMutedErrorKeys = "GameTileBadge"
	Copy.FFlagDebugUnmuteLuaErrors = true
	ExpectFunction(function()
		-- upvalues: ReportErrorModule (copy)
		ReportErrorModule("unmuted", { source = "GameTile", muted = true })
	end).toThrow("unmuted")
	ExpectFunction(function()
		-- upvalues: ReportErrorModule (copy)
		ReportErrorModule("unmuted and unkeyed", { muted = true })
	end).toThrow("unmuted and unkeyed")
	ExpectFunction(function()
		-- upvalues: ReportErrorModule (copy)
		ReportErrorModule("suppressed", { source = "GameTileBadge", muted = true })
	end).never.toThrow()
	ReportErrorModule("not muted", nil)
	ExpectFunction(List).toEqual({
		{
			err = "not an exact match",
			context = {
				source = "GameTile",
				position = "Top",
				stack = ExpectFunction.any("string")
			}
		},
		{
			err = "not muted",
			context = { source = "GameTileBadge" }
		},
		{
			err = "unkeyed",
			context = { stack = ExpectFunction.any("string") }
		},
		{ err = "not muted", context = nil }
	})
end)