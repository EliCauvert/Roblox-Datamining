-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1, p2, p3, XOffset, p4, Enabled)
	-- upvalues: UseTokensModule (copy), ReactModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local v1 = p4 == nil or p4
	
	return {
		dividerRevealSize = ReactModule.useMemo(function()
			-- upvalues: p1 (copy), p2 (copy), v1 (copy), UseTokensModuleResult (copy)
			if p1 == nil or p2 == nil then
				return nil
			else
				local NewSize = if v1 then UseTokensModuleResult.Size.Size_200 * 2 + UseTokensModuleResult.Stroke.Standard else UseTokensModuleResult.Stroke.Standard
				
				return p1:map(function(Scale): UDim2
					-- upvalues: NewSize (copy)
					return UDim2.new(1, 0, 0, NewSize * Scale)
				end)
			end
		end, { p1, v1, p2, UseTokensModuleResult }),
		incomingTransparency = ReactModule.useMemo(function()
			-- upvalues: p1 (copy)
			if p1 == nil then
				return nil
			else
				return p1:map(function(A: number): number
					return 1 - A
				end)
			end
		end, { p1 }),
		sectionPadding = ReactModule.useMemo(function()
			-- upvalues: p1 (copy), Enabled (copy), UseTokensModuleResult (copy)
			if p1 == nil then
				return nil
			else
				local Small = if Enabled == true then UseTokensModuleResult.Padding.Small else UseTokensModuleResult.Padding.XXSmall
				local Small1 = if Enabled == true then 0 else UseTokensModuleResult.Padding.Small
				
				return {
					bottom = p1:map(function(Alpha: number): UDim
						-- upvalues: Small (copy), Small1 (copy)
						return UDim.new(0, (math.lerp(Small, Small1, Alpha)))
					end)
				}
			end
		end, { Enabled, p1, UseTokensModuleResult }),
		titleMinHeight = UseTokensModuleResult.Size.Size_1000,
		titleSize = ReactModule.useMemo(function()
			-- upvalues: p1 (copy), p2 (copy), UseTokensModuleResult (copy), p3 (copy), XOffset (copy)
			if p1 == nil or p2 == nil then
				return nil
			else
				local Size1000 = UseTokensModuleResult.Size.Size_1000
				
				return p1:map(function(A: number): UDim2
					-- upvalues: Size1000 (copy), p3 (upval), XOffset (upval)
					local ScaledSize = Size1000 * (1 - A)
					
					if p3 and XOffset ~= nil then
						return UDim2.fromOffset(XOffset, ScaledSize)
					else
						return UDim2.new(1, 0, 0, ScaledSize)
					end
				end)
			end
		end, {
			p1,
			p2,
			p3,
			XOffset,
			UseTokensModuleResult
		})
	}
end