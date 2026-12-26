-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local HeroUnitContainer = require(Parent.DiscoveryHeroUnit).HeroUnitContainer
local SduiAttributionRow = require(Parent.SduiSharedContent).SduiAttributionRow
local SduiTextPillModule = require(ServerDrivenUi.Content.SduiTextPill)
local _ = require(Parent.SduiCoreSystem)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), SduiAttributionRow (copy), SduiTextPillModule (copy), CryoModule (copy), HeroUnitContainer (copy)
	local Children = p1.children
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), SduiAttributionRow (upval)
		if p1.asset then
			return ReactModule.createElement(SduiAttributionRow, {
				image = p1.asset.image,
				title = p1.asset.title,
				subtitle = p1.asset.subtitle,
				rightButtonContent = p1.ctaButtonComponent,
				sduiContext = p1.sduiContext,
				onActivated = p1.onActivated
			})
		else
			return nil
		end
	end, {
		p1.asset,
		p1.ctaButtonComponent,
		p1.sduiContext,
		p1.onActivated
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), SduiTextPillModule (upval)
		if p1.badgeText then
			return ReactModule.createElement(SduiTextPillModule, { sduiContext = p1.sduiContext, text = p1.badgeText })
		else
			return nil
		end
	end, { p1.badgeText, p1.sduiContext })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), UseMemoResult (copy), UseMemoResult1 (copy), p1 (copy)
		return (CryoModule.Dictionary.join({
			bottomRowComponent = UseMemoResult,
			overlayComponent = UseMemoResult1,
			sideMargin = p1.pageSideMargin
		}, p1))
	end, { p1, UseMemoResult, UseMemoResult1, p1.pageSideMargin })
	
	return ReactModule.createElement(HeroUnitContainer, UseMemoResult2, Children)
end)