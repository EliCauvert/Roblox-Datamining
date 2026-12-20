local Parent = script.Parent
local Parent1 = Parent.Parent
local DefaultHostFlagsModule = require(Parent1.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent1.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent1.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PlayableLabelModule = require(Parent.playableLabel)
local Tbl = {}
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local list = {
	"FFlagLuaAppIconPlayButton", "FFlagLuaAppIconTextPlayButton",
	"FFlagLuaAppJoinTextPlayableButton", "FFlagLuaAppTextOnlyPlayButton",
	"FFlagLuaAppUnifyPlayButtonAllSurfacesIxp5", "FFlagLuaAppUpdatePlayButtonText"
}

local function label(p1, p2)
	-- upvalues: DefaultHostFlagsModule (copy), list (copy), Tbl (copy), Callback (copy), PlayableLabelModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	
	for _, value in list do
		DefaultHostFlagsModuleResult[value] = false
	end
	for i, value1 in Tbl do
		DefaultHostFlagsModuleResult[i] = value1
	end
	Callback({ flags = DefaultHostFlagsModuleResult })
	
	return PlayableLabelModule(p1, p2)
end

AfterEachFunction(function()
	-- upvalues: Tbl (copy)
	table.clear(Tbl)
end)
DescribeFunction("playableLabel", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), label (copy), Tbl (copy)
	ItFunction("SHOULD show the play icon and no text with every flag off", function()
		-- upvalues: ExpectFunction (upval), label (upval)
		ExpectFunction(label(false, false)).toEqual({ textKey = nil, icon = "play" })
	end)
	ItFunction("SHOULD show the extra large icon with IconPlayButton", function()
		-- upvalues: Tbl (upval), ExpectFunction (upval), label (upval)
		Tbl.FFlagLuaAppIconPlayButton = true
		ExpectFunction(label(false, false)).toEqual({ textKey = nil, icon = "playXLarge" })
	end)
	ItFunction("SHOULD show Join, or Play with UpdatePlayButtonText, and the icon only with IconText", function()
		-- upvalues: Tbl (upval), ExpectFunction (upval), label (upval)
		Tbl.FFlagLuaAppTextOnlyPlayButton = true
		ExpectFunction(label(false, false)).toEqual({ textKey = "join", icon = nil })
		Tbl.FFlagLuaAppUpdatePlayButtonText = true
		ExpectFunction(label(false, false)).toEqual({ textKey = "play", icon = nil })
		Tbl.FFlagLuaAppIconTextPlayButton = true
		ExpectFunction(label(false, false)).toEqual({ textKey = "play", icon = "playXLarge" })
	end)
	ItFunction("SHOULD force the label with JoinTextPlayableButton only when the user's IXP allows it under Unify", function()
		-- upvalues: Tbl (upval), ExpectFunction (upval), label (upval)
		Tbl.FFlagLuaAppJoinTextPlayableButton = true
		ExpectFunction(label(false, false).textKey).toBe("join")
		Tbl.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 = true
		ExpectFunction(label(false, false).textKey).toBeNil()
		ExpectFunction(label(false, true).textKey).toBe("join")
	end)
	ItFunction("SHOULD keep the compact tile's own text and no icon", function()
		-- upvalues: Tbl (upval), ExpectFunction (upval), label (upval)
		Tbl.FFlagLuaAppIconTextPlayButton = true
		ExpectFunction(label(true, false)).toEqual({ textKey = "compactPlay", icon = nil })
	end)
end)