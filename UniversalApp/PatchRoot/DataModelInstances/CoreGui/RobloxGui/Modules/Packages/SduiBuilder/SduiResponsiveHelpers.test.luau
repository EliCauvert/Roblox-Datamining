local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local GetServiceFunction = game.GetService
local High = Enum.DeviceLevel.High
local v1 = 2
JestGlobalsModule.beforeAll(function()
	-- upvalues: Jest (copy), High (ref), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: High (upval), v1 (upval), GetServiceFunction (upval)
		return if p1 == "UserInputService" then {
			GetDeviceLevel = function()
				-- upvalues: High (upval)
				return High
			end
		} elseif p1 == "GuiService" then {
			GetResolutionScale = function()
				-- upvalues: v1 (upval)
				return v1
			end
		} else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function adapt(Medium, p1, ...)
	-- upvalues: High (ref), v1 (ref), Jest (copy), Callback (copy), Parent (copy), SduiBuilder (copy)
	High = Medium
	v1 = p1
	local AdaptThumbnailDimensions = nil
	Jest.isolateModules(function()
		-- upvalues: Callback (upval), Parent (upval), AdaptThumbnailDimensions (ref), SduiBuilder (upval)
		Callback(nil, require(Parent.Host.RuntimeHost))
		AdaptThumbnailDimensions = require(SduiBuilder.SduiResponsiveHelpers).adaptThumbnailDimensions
	end)
	
	return AdaptThumbnailDimensions(...)
end

DescribeFunction("adaptThumbnailDimensions", function()
	-- upvalues: ItFunction (copy), adapt (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep the requested size on a high-quality device", function()
		-- upvalues: adapt (upval), ExpectFunction (upval)
		local GameThumbnail, GameThumbnail2 = adapt(Enum.DeviceLevel.High, 2, 768, 432, 100, 100, "GameThumbnail")
		ExpectFunction(GameThumbnail).toBe(768)
		ExpectFunction(GameThumbnail2).toBe(432)
	end)
	ItFunction("SHOULD ask for the minimum size on a low-performance device", function()
		-- upvalues: adapt (upval), ExpectFunction (upval)
		local GameThumbnail, GameThumbnail2 = adapt(Enum.DeviceLevel.Low, 2, 768, 432, 100, 60, "GameThumbnail")
		ExpectFunction(GameThumbnail).toBe(100)
		ExpectFunction(GameThumbnail2).toBe(60)
	end)
	ItFunction("SHOULD drop a supported size to the smaller thumbnail on a medium device", function()
		-- upvalues: adapt (upval), ExpectFunction (upval)
		local GameThumbnail, GameThumbnail2 = adapt(Enum.DeviceLevel.Medium, 2, 768, 432, 100, 100, "GameThumbnail")
		ExpectFunction(GameThumbnail).toBe(384)
		ExpectFunction(GameThumbnail2).toBe(216)
	end)
	ItFunction("SHOULD drop sizes on a high-performance device with a resolution scale under 2", function()
		-- upvalues: adapt (upval), ExpectFunction (upval)
		local GameIcon, GameIcon2 = adapt(Enum.DeviceLevel.High, 1, 512, 512, 100, 100, "GameIcon")
		ExpectFunction(GameIcon).toBe(256)
		ExpectFunction(GameIcon2).toBe(256)
	end)
	ItFunction("SHOULD keep the size when the minimum is larger than the smaller thumbnail, or the type does not match", function()
		-- upvalues: adapt (upval), ExpectFunction (upval)
		local GameThumbnail, GameThumbnail2 = adapt(Enum.DeviceLevel.Medium, 2, 768, 432, 400, 100, "GameThumbnail")
		ExpectFunction(GameThumbnail).toBe(768)
		ExpectFunction(GameThumbnail2).toBe(432)
		local Asset, Asset2 = adapt(Enum.DeviceLevel.Medium, 2, 512, 512, 100, 100, "Asset")
		ExpectFunction(Asset).toBe(512)
		ExpectFunction(Asset2).toBe(512)
	end)
end)