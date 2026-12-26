-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

return {
	Dark = function()
		return {
			ActionAlert = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(253, 121, 104) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(244, 247, 247) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(18, 26, 28) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.6, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(235, 241, 255) }
			},
			ActionStandard = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(244, 247, 247) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(18, 26, 28) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(222, 229, 231) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(244, 247, 247) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(244, 247, 247) }
			},
			Common = {
				Backdrop = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(2, 34, 59) },
				Scrim = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(206, 242, 253)
				}
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(222, 229, 231) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(244, 247, 247) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(200, 222, 254) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(181, 191, 194) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = { Transparency = 0.08, Color3 = Color3.fromRGB(4, 59, 93) },
				OverMedia_100 = { Transparency = 0.08, Color3 = Color3.fromRGB(5, 64, 101) },
				OverMedia_200 = { Transparency = 0.08, Color3 = Color3.fromRGB(6, 71, 111) },
				OverMedia_300 = { Transparency = 0.08, Color3 = Color3.fromRGB(6, 78, 121) }
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) }
			},
			Shift = {
				Shift_100 = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Shift_200 = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Shift_300 = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Shift_400 = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(206, 242, 253)
				}
			},
			State = {
				Hover = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(255, 255, 255) },
				Press = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(206, 242, 253)
				}
			},
			Stroke = {
				Default = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Emphasis = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(206, 242, 253)
				},
				Muted = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(206, 242, 253)
				}
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(4, 59, 93) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(5, 64, 101) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(6, 71, 111) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(6, 78, 121) }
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
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(34, 59, 78) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(192, 24, 12) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(20, 25, 29) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(244, 246, 248) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.7, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(0, 20, 92) }
			},
			ActionStandard = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(34, 59, 78) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(20, 25, 29) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(244, 246, 248) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(73, 83, 90) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(20, 25, 29) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(20, 25, 29) }
			},
			Common = {
				Backdrop = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.96, Color3 = Color3.fromRGB(35, 59, 78) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(130, 220, 242) },
				Scrim = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = { Transparency = 0.88, Color3 = Color3.fromRGB(34, 59, 78) }
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(73, 84, 93) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(20, 25, 29) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(15, 25, 138) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(91, 101, 109) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(194, 240, 250)
				},
				OverMedia_100 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(172, 233, 246)
				},
				OverMedia_200 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(194, 240, 250)
				},
				OverMedia_300 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(172, 233, 246)
				}
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) }
			},
			Shift = {
				Shift_100 = { Transparency = 0.96, Color3 = Color3.fromRGB(35, 59, 78) },
				Shift_200 = { Transparency = 0.92, Color3 = Color3.fromRGB(34, 59, 78) },
				Shift_300 = { Transparency = 0.88, Color3 = Color3.fromRGB(34, 59, 78) },
				Shift_400 = { Transparency = 0.84, Color3 = Color3.fromRGB(34, 59, 78) }
			},
			State = {
				Hover = { Transparency = 0.92, Color3 = Color3.fromRGB(34, 59, 78) },
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Press = { Transparency = 0.88, Color3 = Color3.fromRGB(34, 59, 78) }
			},
			Stroke = {
				Default = { Transparency = 0.88, Color3 = Color3.fromRGB(35, 59, 78) },
				Emphasis = { Transparency = 0.84, Color3 = Color3.fromRGB(35, 59, 78) },
				Muted = { Transparency = 0.92, Color3 = Color3.fromRGB(35, 59, 78) }
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(194, 240, 250) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(172, 233, 246) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(194, 240, 250) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(172, 233, 246) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(140, 83, 3) }
			}
		}
	end
}