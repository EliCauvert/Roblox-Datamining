-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local TModule = require(GenericAbuseReporting.Parent.t)
local BeduiDataTypeInterface = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes).BeduiDataTypeInterface

local function validateInterface(p1, p2)
	-- upvalues: TModule (copy)
	return TModule.interface(p2)(p1)
end

local function validateStepId(p1)
	local Flag = false
	local List = {}
	
	for _, Node in p1.nodes do
		if Node.stepId == p1.rootStepId then
			if Flag then
				return false, "Bedui data contains multiple steps with the same rootStepId"
			end
			Flag = true
		end
		if table.find(List, Node.stepId) then
			return false, "Bedui data contains duplicate stepId: " .. tostring(Node.stepId)
		end
		table.insert(List, Node.stepId)
	end
	if Flag then
		return true, nil
	else
		return false, "Bedui data does not contain a step with the rootStepId"
	end
end

return function(p2)
	-- upvalues: BeduiDataTypeInterface (copy), TModule (copy), validateStepId (copy)
	if p2 == nil then
		return false, "Bedui data is nil"
	elseif TModule.interface(BeduiDataTypeInterface)(p2) then
		return validateStepId(p2)
	else
		return false, "Bedui data does not conform to the expected structure"
	end
end