-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

return {
	Dark = function()
		return {
			ActionAlert = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(240, 68, 51) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.6, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(235, 241, 255) }
			},
			ActionStandard = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(213, 215, 221) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			Common = {
				Backdrop = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(22, 63, 99) },
				Scrim = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(213, 215, 221) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(82, 139, 255) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 200) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = { Transparency = 0.08, Color3 = Color3.fromRGB(18, 18, 21) },
				OverMedia_100 = { Transparency = 0.08, Color3 = Color3.fromRGB(25, 26, 31) },
				OverMedia_200 = { Transparency = 0.08, Color3 = Color3.fromRGB(32, 34, 39) },
				OverMedia_300 = { Transparency = 0.08, Color3 = Color3.fromRGB(39, 41, 48) }
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) }
			},
			Shift = {
				Shift_100 = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Shift_200 = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Shift_300 = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Shift_400 = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			State = {
				Hover = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(255, 255, 255) },
				Press = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			Stroke = {
				Default = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Emphasis = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Muted = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(39, 41, 48) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 200) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(242, 186, 42) }
			}
		}
	end,
	Light = function()
		return {
			ActionAlert = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(217, 28, 21) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.7, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(0, 20, 92) }
			},
			ActionStandard = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			Common = {
				Backdrop = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.96, Color3 = Color3.fromRGB(27, 37, 75) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(196, 226, 245) },
				Scrim = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) }
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(20, 70, 255) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(106, 111, 129) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(255, 255, 255)
				},
				OverMedia_100 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(247, 247, 248)
				},
				OverMedia_200 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(255, 255, 255)
				},
				OverMedia_300 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(247, 247, 248)
				}
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) }
			},
			Shift = {
				Shift_100 = { Transparency = 0.96, Color3 = Color3.fromRGB(27, 37, 75) },
				Shift_200 = { Transparency = 0.92, Color3 = Color3.fromRGB(27, 37, 75) },
				Shift_300 = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) },
				Shift_400 = { Transparency = 0.84, Color3 = Color3.fromRGB(27, 37, 75) }
			},
			State = {
				Hover = { Transparency = 0.92, Color3 = Color3.fromRGB(27, 37, 75) },
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Press = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) }
			},
			Stroke = {
				Default = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) },
				Emphasis = { Transparency = 0.84, Color3 = Color3.fromRGB(27, 37, 75) },
				Muted = { Transparency = 0.92, Color3 = Color3.fromRGB(27, 37, 75) }
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(242, 186, 42) }
			}
		}
	end
}