-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DashModule = require(script:FindFirstAncestor("ExperimentLayers").Parent.Dash)
local AppUserLayersModule = require(script.Parent.AppUserLayers)
local IxpNewLayersForRegistration = game:DefineFastString("IxpNewLayersForRegistration", "")

local function findNextKey(p1, Text)
	if not p1[Text] then
		p1[Text] = true
		
		return Text
	end
	local Text1 = nil
	for i = 2, 100 do
		Text1 = Text .. "_" .. i
		
		if not p1[Text1] then
			p1[Text1] = true
			
			return Text1
		end
	end
	error("Exceeded max index for next key search: " .. Text)
end

return function(p2)
	-- upvalues: IxpNewLayersForRegistration (copy), AppUserLayersModule (copy), DashModule (copy), findNextKey (copy)
	local Text = p2 or IxpNewLayersForRegistration
	
	if #Text == 0 then
		return AppUserLayersModule
	end
	local CopyResult = DashModule.copy(AppUserLayersModule)
	local T = {}
	local T1 = {}
	
	for i, Value in CopyResult do
		T[i] = true
		T1[Value] = true
	end
	for _, Value1 in DashModule.map(string.split(Text, ","), DashModule.trim) do
		if not T1[Value1] then
			T1[Value1] = true
			CopyResult[findNextKey(T, Value1)] = Value1
		end
	end
	return CopyResult
end