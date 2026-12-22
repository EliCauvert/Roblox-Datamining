local Home = script:FindFirstAncestor("Home")
local EncodeJsonModule = require(Home.Parent.HttpClient.encodeJson)
local HomeRequestInputModule = require(Home.HomeRequestInput)
local HomeRequestIntentModule = require(Home.HomeRequestIntent)
local config = {
	cpuCoreCount = "cpucore",
	manufacturer = "manufacturer",
	is64bit = "if_64bit",
	maxMemory = "deviceram",
	systemVersion = "osversion",
	networkType = "networktype",
	cpuMake = "cpu_make",
	cpuSpeed = "cpu_speed",
	GPU = "gpu_adapter",
	availRAM = "avail_ram"
}

local function _(p1): boolean
	return p1 ~= nil and p1 ~= ""
end

return function(p1, KidsAccountHasResetToDefaultTheme, p2, List)
	-- upvalues: config (copy), EncodeJsonModule (copy), HomeRequestInputModule (copy), HomeRequestIntentModule (copy)
	local t = {}
	
	for i, value in config do
		local v1 = p1[i]
		
		if v1 ~= nil and v1 ~= "" then
			t[value] = tostring(v1)
		end
	end
	local MaxResolution: string = p1.maxResolution
	local Screenwidth = nil
	local Screenheight = nil
	
	if typeof(MaxResolution) == "string" then
		Screenwidth, Screenheight = string.match(MaxResolution, "^(%d+)x(%d+)$")
	end
	if Screenwidth and Screenheight then
		t.screenwidth = Screenwidth
		t.screenheight = Screenheight
	end
	if KidsAccountHasResetToDefaultTheme ~= nil and KidsAccountHasResetToDefaultTheme ~= "" then
		t.prompt_client_attributes = EncodeJsonModule({
			KidsAccountHasResetToDefaultTheme = KidsAccountHasResetToDefaultTheme
		})
	end
	local ManualRefresh = nil
	
	if List then
		for i1, value1 in List do
			if i1 == HomeRequestInputModule.RequestIntent then
				ManualRefresh = value1
			elseif i1 ~= HomeRequestInputModule.TopicId and typeof(i1) == "string" and value1 ~= nil then
				t[i1] = tostring(value1)
			end
		end
	end
	if typeof(ManualRefresh) ~= "string" or ManualRefresh == "" then
		ManualRefresh = if p2 then HomeRequestIntentModule.ManualRefresh else HomeRequestIntentModule.LogIn
	end
	t.request_intent = ManualRefresh
	
	return t
end