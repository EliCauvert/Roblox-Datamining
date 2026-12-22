local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateFunction = require(Parent.AppChromeContributions.headerWidgets).create
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
DescribeFunction("the inline search form", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateFunction (copy), ExpectFunction (copy), TokenScaleAtPreferenceModule (copy), SignalsModule (copy)
	for _, value in { 1, 1.5 } do
		ItFunction(`is one fixed width, 400 design pixels at token scale {value}, with no floor under it`, function()
			-- upvalues: Callback (upval), value (copy), CreateFunction (upval), ExpectFunction (upval), TokenScaleAtPreferenceModule (upval)
			local _, CallbackResult2 = Callback({ viewport = Vector2.new(1400, 800) }, {})
			CallbackResult2.setTokenScale(value)
			local Search = CreateFunction({ display = CallbackResult2 }).formsOf("search", false)
			ExpectFunction(Search[1].name).toBe("inline")
			ExpectFunction(Search[1].min).toBe(400 * TokenScaleAtPreferenceModule(value))
			ExpectFunction(Search[1].max).toBe(400 * TokenScaleAtPreferenceModule(value))
			CallbackResult2.destroy()
		end)
	end
	ItFunction("measures nothing, so a text size change leaves it as it was", function()
		-- upvalues: Callback (upval), CreateFunction (upval), SignalsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1400, 800) }, {})
		local CreateResult = CreateFunction({ display = CallbackResult2 })
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: CreateResult (copy), Count (ref)
			CreateResult.formsOf("search", p1)
			Count += 1
		end)
		local Count1: number = Count
		CallbackResult2.setTextSizeOffset(6)
		ExpectFunction(Count).toBe(Count1)
		Effect()
		CallbackResult2.destroy()
	end)
end)
DescribeFunction("the user badge's width", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateFunction (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("is derived again when the text size changes (the name is measured at the engine's text size)", function()
		-- upvalues: Callback (upval), CreateFunction (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1400, 800) }, {})
		CallbackResult.set.localUser({
			displayName = "Seven",
			username = "seven",
			isVerified = true,
			hasRobloxSubscription = false
		})
		local CreateResult = CreateFunction({ display = CallbackResult2 })
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: CreateResult (copy), Count (ref)
			CreateResult.formsOf("userInfo", p1)
			Count += 1
		end)
		local Count1: number = Count
		CallbackResult2.setTextSizeOffset(6)
		ExpectFunction(Count1 < Count).toBe(true)
		Effect()
		CallbackResult2.destroy()
	end)
end)