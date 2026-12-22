local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local SignalsModule = require(Parent.Signals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
local Callback1 = TestEntriesModule(AfterEach)

local function open(p1, p2, Enabled1, Enabled, p3)
	-- upvalues: Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy)
	local CallbackResult = Callback()
	CallbackResult.respond(function()
		-- upvalues: p1 (copy)
		return p1
	end)
	local HoldResult: () -> () = CallbackResult.hold()
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "SpotlightHold",
			layout = { composition = "none", content = p3 or "scroll" },
			data = {
				request = {
					name = "SpotlightHold",
					method = "GET",
					base = "apis",
					path = "/spotlight-hold/v1",
					encoding = "json"
				}
			}
		}),
		adapter = JsonAdapterModule
	})
	local Callback2 = nil
	Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), SignalsModule (upval), Enabled (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Page,
				create = function()
					-- upvalues: SignalsModule (upval), Enabled (upval)
					return {
						replacesBody = SignalsModule.createComputed(function(): boolean
							-- upvalues: Enabled (upval)
							return Enabled == true
						end)
					}
				end
			})
		end
	}, {
		presentation = "spotlightContained",
		waitsForData = function(): boolean
			-- upvalues: Enabled1 (copy)
			return Enabled1 ~= false
		end,
		holdReveal = function(p4)
			-- upvalues: Callback2 (ref)
			Callback2 = p4
			
			return function()
				-- upvalues: Callback2 (upval)
				Callback2 = nil
			end
		end
	})
	
	if p2 then
		HoldResult()
	end
	return function()
		-- upvalues: Callback2 (ref)
		return Callback2(false)
	end, Page, CallbackResult
end

ItFunction("SHOULD hold the panel's reveal while the data is in flight", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local OpenResult, OpenResult2 = open({ ok = true, status = 200, body = "{}", headers = {} }, false)
	ExpectFunction(OpenResult2.uiStatus(false)).toBe("Loading")
	ExpectFunction(OpenResult()).toBe(false)
end)
ItFunction("SHOULD release the reveal once the data lands, even when it holds nothing to show", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local OpenResult, OpenResult2 = open({ ok = true, status = 200, body = "{}", headers = {} }, true)
	ExpectFunction(OpenResult2.uiStatus(false)).toBe("Resolved")
	ExpectFunction(OpenResult()).toBe(true)
end)
ItFunction("SHOULD release the reveal when the request fails, so the panel shows its error", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local OpenResult, OpenResult2 = open({ ok = false, status = 500, body = "", headers = {} }, true)
	ExpectFunction(OpenResult2.uiStatus(false)).toBe("Error")
	ExpectFunction(OpenResult()).toBe(true)
end)
ItFunction("SHOULD release the reveal once the loading delay passes with the data still in flight", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local OpenResult, OpenResult2, OpenResult3 = open({ ok = true, status = 200, body = "{}", headers = {} }, false)
	ExpectFunction(OpenResult()).toBe(false)
	local Count = 0
	while not OpenResult() and Count < 5 do
		OpenResult3.advance(0.1)
		Count += 0.1
	end
	ExpectFunction(OpenResult()).toBe(true)
	ExpectFunction(OpenResult2.uiStatus(false)).toBe("Loading")
end)
ItFunction("SHOULD NOT hold the reveal for a surface that does not wait for data, whatever its presentation", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local OpenResult, OpenResult2 = open({ ok = true, status = 200, body = "{}", headers = {} }, false, false)
	ExpectFunction(OpenResult2.uiStatus(false)).toBe("Loading")
	ExpectFunction(OpenResult()).toBe(true)
end)
ItFunction("SHOULD NOT hold the reveal for a page that draws its own replacement while its data is in flight", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local OpenResult, OpenResult2 = open({ ok = true, status = 200, body = "{}", headers = {} }, false, true, true)
	ExpectFunction(OpenResult2.uiStatus(false)).toBe("Loading")
	ExpectFunction(OpenResult()).toBe(true)
end)
ItFunction("SHOULD still hold the reveal for a List page whose replacement the frame never draws", function()
	-- upvalues: open (copy), ExpectFunction (copy)
	local List, List2 = open({ ok = true, status = 200, body = "{}", headers = {} }, false, true, true, "list")
	ExpectFunction(List2.uiStatus(false)).toBe("Loading")
	ExpectFunction(List()).toBe(false)
end)