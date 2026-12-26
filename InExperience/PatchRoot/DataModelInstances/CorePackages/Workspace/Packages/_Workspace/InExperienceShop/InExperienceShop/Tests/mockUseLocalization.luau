-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local Jest = require(Parent.Dev.JestGlobals).jest

return function()
	-- upvalues: Jest (copy), Parent (copy)
	Jest.mock(Parent.Localization, function()
		return {
			Hooks = {
				useLocalization = function(List)
					local T = {}
					
					for i, Value in List do
						if typeof(Value) == "table" then
							T[i] = Value[1]
						else
							T[i] = Value
						end
					end
					return T
				end
			},
			NumberLocalization = {
				localize = function(p1, _)
					return p1
				end
			}
		}
	end)
end