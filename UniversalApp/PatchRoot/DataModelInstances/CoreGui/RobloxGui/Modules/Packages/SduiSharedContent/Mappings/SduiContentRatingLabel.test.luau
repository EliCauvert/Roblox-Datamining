local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SduiContentRatingLabelModule = require(script.Parent.SduiContentRatingLabel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function UNTRACKED(_)
	return function() end
end

local function _(p1)
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end
	}
end

local function host(FFlagSduiContentRatingLabelIarcSupport2, Device)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateTestDisplayStoreModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagSduiContentRatingLabelIarcSupport2 = FFlagSduiContentRatingLabelIarcSupport2
	DefaultHostFlagsModuleResult.FFlagDisableLuaAppConsoleScale = false
	Callback({
		flags = DefaultHostFlagsModuleResult,
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval), Device (copy)
			return CreateTestDisplayStoreModule({ device = Device })
		end
	})
end

DescribeFunction("SduiContentRatingLabel mapping", function()
	-- upvalues: ItFunction (copy), host (copy), ExpectFunction (copy), SduiContentRatingLabelModule (copy), UNTRACKED (copy), GetRuntimeHostFunction (copy)
	ItFunction("SHOULD be the legacy label while the IARC flag is off, whatever the IARC fields", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval)
		host(false)
		local config = { title = "Ages 13+" }
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe("legacy")
		local t = {}
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: t (copy)
				return t
			end
		}, UNTRACKED)).toBe("legacy")
	end)
	ItFunction("SHOULD be the IARC label when the flag is on and the server sent a title or a description", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval)
		host(true)
		local config = { title = "Ages 13+" }
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe("iarc")
		local config1 = { descriptors = { "Violence" } }
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: config1 (copy)
				return config1
			end
		}, UNTRACKED)).toBe("iarc")
		local config2 = { interactiveElements = { "Chat" } }
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: config2 (copy)
				return config2
			end
		}, UNTRACKED)).toBe("iarc")
	end)
	ItFunction("SHOULD draw nothing when the flag is on and the server sent neither a title nor a description", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval)
		host(true)
		local config = { displayText = "Rated Teen" }
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe("none")
		local config1 = {
			title = "",
			descriptors = { "" },
			interactiveElements = {}
		}
		ExpectFunction(SduiContentRatingLabelModule.mode({
			props = function()
				-- upvalues: config1 (copy)
				return config1
			end
		}, UNTRACKED)).toBe("none")
	end)
	ItFunction("SHOULD build no description in legacy mode, which draws none", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval)
		host(false)
		local config = { descriptors = { "Violence" } }
		ExpectFunction(SduiContentRatingLabelModule.description({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBeNil()
	end)
	ItFunction("SHOULD join the descriptors then the interactive elements, dropping empty ones", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval)
		host(true)
		local config = {
			descriptors = { "Violence", "", "Blood" },
			interactiveElements = { "Chat" }
		}
		ExpectFunction(SduiContentRatingLabelModule.description({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe("Violence, Blood, Chat")
		local config1 = { descriptors = { "" } }
		ExpectFunction(SduiContentRatingLabelModule.description({
			props = function()
				-- upvalues: config1 (copy)
				return config1
			end
		}, UNTRACKED)).toBeNil()
	end)
	ItFunction("SHOULD not read the lists again while the lists and the separator are the ones it joined", function()
		-- upvalues: host (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval), ExpectFunction (upval)
		host(true)
		local Count = 0
		local self = setmetatable({ "Violence", "Blood" }, {
			__iter = function(p1)
				-- upvalues: Count (ref)
				Count += 1
				
				return next, p1
			end
		})
		local InteractiveElements = { "Chat" }
		local config = {
			title = "A",
			descriptors = self,
			interactiveElements = InteractiveElements
		}
		local DescriptionResult = SduiContentRatingLabelModule.description({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)
		local Count1: number = Count
		local config1 = {
			title = "B",
			descriptors = self,
			interactiveElements = InteractiveElements
		}
		local DescriptionResult1 = SduiContentRatingLabelModule.description({
			props = function()
				-- upvalues: config1 (copy)
				return config1
			end
		}, UNTRACKED)
		ExpectFunction(DescriptionResult).toBe("Violence, Blood, Chat")
		ExpectFunction(Count1).toBeGreaterThan(0)
		ExpectFunction(DescriptionResult1).toBe(DescriptionResult)
		ExpectFunction(Count).toBe(Count1)
	end)
	ItFunction("SHOULD join the text again when the descriptors, the interactive elements or the separator change", function()
		-- upvalues: host (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval), ExpectFunction (upval)
		host(true)
		local Descriptors = { "Violence" }
		
		local function text(p1)
			-- upvalues: SduiContentRatingLabelModule (upval), UNTRACKED (upval)
			return SduiContentRatingLabelModule.description({
				props = function()
					-- upvalues: p1 (copy)
					return p1
				end
			}, UNTRACKED)
		end
		
		ExpectFunction(text({
			descriptors = Descriptors,
			interactiveElements = { "Chat" }
		})).toBe("Violence, Chat")
		local InteractiveElements = { "Voice" }
		ExpectFunction(text({
			descriptors = Descriptors,
			interactiveElements = InteractiveElements
		})).toBe("Violence, Voice")
		ExpectFunction(text({
			descriptionSeparator = "/",
			descriptors = Descriptors,
			interactiveElements = InteractiveElements
		})).toBe("Violence/Voice")
		ExpectFunction(text({ descriptionSeparator = "/", descriptors = Descriptors })).toBe("Violence")
		ExpectFunction(text({ descriptionSeparator = "/", descriptors = { "Blood" } })).toBe("Blood")
	end)
	ItFunction("SHOULD join with the separator the server gives", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval)
		host(true)
		local config = {
			descriptionSeparator = " | ",
			descriptors = { "Violence" },
			interactiveElements = { "Chat" }
		}
		ExpectFunction(SduiContentRatingLabelModule.description({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe("Violence | Chat")
	end)
	ItFunction("SHOULD cap the width at 450, or the server's width, times the platform scale", function()
		-- upvalues: host (upval), ExpectFunction (upval), SduiContentRatingLabelModule (upval), UNTRACKED (upval), GetRuntimeHostFunction (upval)
		host(false, "Desktop")
		local t = {}
		ExpectFunction(SduiContentRatingLabelModule.width({
			props = function()
				-- upvalues: t (copy)
				return t
			end
		}, UNTRACKED)).toBe(450)
		host(false, "Console")
		local PlatformScale: number = GetRuntimeHostFunction().getDisplayStore().getPlatformScale(UNTRACKED)
		local t1 = {}
		ExpectFunction(SduiContentRatingLabelModule.width({
			props = function()
				-- upvalues: t1 (copy)
				return t1
			end
		}, UNTRACKED)).toBe(450 * PlatformScale)
		local config = { width = 100 }
		ExpectFunction(SduiContentRatingLabelModule.width({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe(100 * PlatformScale)
	end)
end)