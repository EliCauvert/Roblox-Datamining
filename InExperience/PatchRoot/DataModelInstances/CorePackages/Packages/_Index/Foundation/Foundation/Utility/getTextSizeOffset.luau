-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local TextService = require(Foundation.Utility.Wrappers).Services.TextService
local NoYieldModule = require(Foundation.Utility.noYield)

return function()
	-- upvalues: NoYieldModule (copy), TextService (copy)
	return NoYieldModule(function(p1, p2)
		-- upvalues: TextService (upval)
		local p3 = p1 or 0
		local p4 = p2 or Font.fromEnum(Enum.Font.BuilderSans)
		local Success, Result = pcall(function()
			-- upvalues: TextService (upval), p3 (ref), p4 (ref)
			return TextService:GetTextSizeOffsetAsync(p3, p4)
		end)
		
		return if Success then Result else nil
	end)
end