local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
local CreateLayoutModeModule = require(script.Parent.createLayoutMode)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local SplitPanePolicy = {
	name = "collapsed",
	isDefaultOpen = false,
	shouldAutoExpandOnSupportOpen = false,
	isSupportSlotEligible = true,
	isSupportPaneAlwaysExpanded = false
}

local function setup(p1, p2, p3)
	-- upvalues: CreateTestDisplayStoreModule (copy), TokenScaleAtPreferenceModule (copy), CreateLayoutModeModule (copy)
	local P1 = p2 or 1
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({
		viewport = Vector2.new(p1 / P1 * TokenScaleAtPreferenceModule(P1), 720)
	})
	
	if p2 then
		TestDisplayStoreModule.setTokenScale(p2)
	end
	return CreateLayoutModeModule({
		display = TestDisplayStoreModule,
		splitPanePolicy = if p3 then p3.splitPanePolicy else nil,
		collapsedPreference = if p3 then p3.collapsedPreference else nil
	}), TestDisplayStoreModule
end

local function _(SplitPaneCollapsedPreference)
	-- upvalues: v1 (ref), CreatePersistedValueModule (copy)
	v1.storageValues.SplitPaneCollapsedPreference = SplitPaneCollapsedPreference
	
	return CreatePersistedValueModule(v1, {
		key = "SplitPaneCollapsedPreference",
		backend = "appStorage",
		format = "text",
		identity = "keep"
	})
end

local function size(X): Vector2
	return Vector2.new(X, 720)
end

DescribeFunction("splitAvailable", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), size (copy)
	ItFunction("needs landscape (display store orientation) and a design-space width of at least 800", function()
		-- upvalues: setup (upval), ExpectFunction (upval), size (upval)
		local SetupResult, SetupResult2 = setup(800)
		ExpectFunction(SetupResult.splitAvailable(false)).toBe(true)
		SetupResult2.setViewportSize(size(799))
		ExpectFunction(SetupResult.splitAvailable(false)).toBe(false)
		SetupResult2.setViewportSize(size(1280))
		ExpectFunction(SetupResult.splitAvailable(false)).toBe(true)
		SetupResult2.setViewportSize(Vector2.new(1280, 1400))
		ExpectFunction(SetupResult.splitAvailable(false)).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("remembers for the session that split was available (stack fallback)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), size (upval)
		local SetupResult, SetupResult2 = setup(700)
		ExpectFunction(SetupResult.didHaveSplitAvailable(false)).toBe(false)
		SetupResult2.setViewportSize(size(1280))
		SetupResult2.setViewportSize(size(700))
		ExpectFunction({
			SetupResult.splitAvailable(false),
			SetupResult.didHaveSplitAvailable(false)
		}).toEqual({ false, true })
		SetupResult.destroy()
	end)
	ItFunction("measures width in design space (Foundation token scale 1.5)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(1100, 1.5)
		ExpectFunction(SetupResult.splitAvailable(false)).toBe(false)
		SetupResult.destroy()
	end)
end)
DescribeFunction("requestedSupportPaneMode", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), size (copy)
	ItFunction("defaults to collapsed below Breakpoint.Large and normal from Large up", function()
		-- upvalues: setup (upval), ExpectFunction (upval), size (upval)
		local SetupResult, SetupResult2 = setup(1000)
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult2.setViewportSize(size(1280))
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("normal")
		SetupResult.destroy()
	end)
	ItFunction("keeps the user's choice until the default flips", function()
		-- upvalues: setup (upval), size (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(1280)
		SetupResult.setSupportPaneMode("collapsed")
		SetupResult2.setViewportSize(size(1400))
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult2.setViewportSize(size(1000))
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult2.setViewportSize(size(1280))
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("normal")
		SetupResult.destroy()
	end)
end)
DescribeFunction("split-pane policy and persisted preference", function()
	-- upvalues: ItFunction (copy), setup (copy), SplitPanePolicy (copy), ExpectFunction (copy), v1 (ref), CreatePersistedValueModule (copy)
	ItFunction("starts collapsed at every width in a split-pane policy that is not default-open", function()
		-- upvalues: setup (upval), SplitPanePolicy (upval), ExpectFunction (upval)
		local SetupResult = setup(1500, nil, { splitPanePolicy = SplitPanePolicy })
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult.destroy()
	end)
	ItFunction("applies the persisted collapse preference over the default", function()
		-- upvalues: setup (upval), v1 (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
		v1.storageValues.SplitPaneCollapsedPreference = "true"
		local SetupResult = setup(1500, nil, {
			collapsedPreference = CreatePersistedValueModule(v1, {
				key = "SplitPaneCollapsedPreference",
				backend = "appStorage",
				format = "text",
				identity = "keep"
			})
		})
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult.destroy()
		v1.storageValues.SplitPaneCollapsedPreference = "false"
		local SetupResult1 = setup(1000, nil, {
			collapsedPreference = CreatePersistedValueModule(v1, {
				key = "SplitPaneCollapsedPreference",
				backend = "appStorage",
				format = "text",
				identity = "keep"
			})
		})
		ExpectFunction(SetupResult1.requestedSupportPaneMode(false)).toBe("normal")
		SetupResult1.destroy()
		v1.storageValues.SplitPaneCollapsedPreference = "yes"
		local SetupResult2 = setup(1000, nil, {
			collapsedPreference = CreatePersistedValueModule(v1, {
				key = "SplitPaneCollapsedPreference",
				backend = "appStorage",
				format = "text",
				identity = "keep"
			})
		})
		ExpectFunction(SetupResult2.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult2.destroy()
	end)
	ItFunction("persists collapse and open toggles, not expand", function()
		-- upvalues: v1 (upval), setup (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
		local StorageValues = v1.storageValues
		v1.storageValues.SplitPaneCollapsedPreference = nil
		local SetupResult = setup(1500, nil, {
			collapsedPreference = CreatePersistedValueModule(v1, {
				key = "SplitPaneCollapsedPreference",
				backend = "appStorage",
				format = "text",
				identity = "keep"
			})
		})
		SetupResult.toggleSupportPaneMode("collapsed")
		ExpectFunction({
			SetupResult.requestedSupportPaneMode(false),
			StorageValues.SplitPaneCollapsedPreference
		}).toEqual({ "collapsed", "true" })
		SetupResult.toggleSupportPaneMode("collapsed")
		ExpectFunction({
			SetupResult.requestedSupportPaneMode(false),
			StorageValues.SplitPaneCollapsedPreference
		}).toEqual({ "normal", "false" })
		SetupResult.toggleSupportPaneMode("expanded")
		ExpectFunction({
			SetupResult.requestedSupportPaneMode(false),
			StorageValues.SplitPaneCollapsedPreference
		}).toEqual({ "expanded", "false" })
		SetupResult.toggleSupportPaneMode("expanded")
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("normal")
		SetupResult.destroy()
		v1.storageValues.SplitPaneCollapsedPreference = "true"
		local SetupResult1 = setup(1500, nil, {
			collapsedPreference = CreatePersistedValueModule(v1, {
				key = "SplitPaneCollapsedPreference",
				backend = "appStorage",
				format = "text",
				identity = "keep"
			})
		})
		ExpectFunction(SetupResult1.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult1.destroy()
	end)
	ItFunction("lets the temporary mode win, and a toggle replace it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(1500)
		SetupResult.setSupportPaneMode("collapsed")
		SetupResult.setTemporarySupportPaneMode("normal")
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("normal")
		SetupResult.toggleSupportPaneMode("expanded")
		ExpectFunction({
			SetupResult.requestedSupportPaneMode(false),
			SetupResult.temporarySupportPaneMode(false)
		}).toEqual({ "expanded", "expanded" })
		SetupResult.setTemporarySupportPaneMode(nil)
		ExpectFunction(SetupResult.requestedSupportPaneMode(false)).toBe("collapsed")
		SetupResult.destroy()
	end)
end)
DescribeFunction("supportWidth", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), size (copy), TokenScaleAtPreferenceModule (copy)
	ItFunction("is a third of the viewport, never below the SupportRegion minimum", function()
		-- upvalues: setup (upval), ExpectFunction (upval), size (upval)
		local SetupResult, SetupResult2 = setup(1500)
		ExpectFunction(SetupResult.supportWidth(false)).toBe(495)
		SetupResult2.setViewportSize(size(900))
		ExpectFunction(SetupResult.supportWidth(false)).toBe(355)
		SetupResult.destroy()
	end)
	ItFunction("stores a resized width in design space, clamped to the minimum", function()
		-- upvalues: setup (upval), ExpectFunction (upval), TokenScaleAtPreferenceModule (upval)
		local SetupResult = setup(1920, 1.5)
		SetupResult.setSupportWidth(900)
		ExpectFunction(SetupResult.supportWidth(false)).toBe(900 / TokenScaleAtPreferenceModule(1.5))
		SetupResult.setSupportWidth(300)
		ExpectFunction(SetupResult.supportWidth(false)).toBe(355)
		SetupResult.resetSupportWidth()
		ExpectFunction(SetupResult.supportWidth(false)).toBe(422.40000000000003)
		SetupResult.destroy()
	end)
end)