-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local function v0() end

local DevOnly = script:FindFirstChild("DevOnly")
local Flag = false
local v1 = nil

return {
	["jest.config"] = script["jest.config"],
	dumpInstanceTree = require(script.dumpInstanceTree),
	idFor = require(script.idFor),
	littleTraceback = require(script.littleTraceback),
	logTreeGraphviz = require(script.logTreeGraphviz),
	LogTree = require(script.LogTree),
	register = function()
		-- upvalues: DevOnly (copy), v0 (copy), Flag (ref), v1 (ref)
		if _G.ENVIRONMENT == "PRODUCTION" or DevOnly == nil then
			return v0
		elseif Flag then
			return v1 or v0
		else
			Flag = true
			local List = { (require(DevOnly.TagAnnotation.TagAnnotationSection)) }
			
			v1 = function()
				-- upvalues: List (copy), Flag (upval), v1 (upval)
				for _, Value in List do
					Value()
				end
				Flag = false
				v1 = nil
			end
			
			return v1
		end
	end
}