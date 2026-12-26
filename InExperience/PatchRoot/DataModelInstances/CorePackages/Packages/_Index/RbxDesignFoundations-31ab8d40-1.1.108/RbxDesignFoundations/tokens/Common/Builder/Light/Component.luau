-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.2ms ]]

return function(Scale: number)
	return {
		VerticalTile = {
			Base = {
				Container = {
					Background = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
					BorderWidth = 1 * Scale,
					BorderColor = {
						Transparency = 0.8,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					},
					DropShadow = {
						X = 0,
						Y = 4 * Scale,
						Blur = 8 * Scale,
						Color = { Transparency = 0.7, Color3 = Color3.new(0, 0, 0) }
					},
					BorderRadius = {
						LeadingTop = 8 * Scale,
						TrailingTop = 8 * Scale,
						TrailingBottom = 8 * Scale,
						LeadingBottom = 8 * Scale
					}
				},
				ContentTop = {
					Spacing = { Top = 0, Trailing = 0, Bottom = 0, Leading = 0 }
				},
				ContentBottom = {
					Spacing = {
						Top = 8 * Scale,
						Trailing = 8 * Scale,
						Bottom = 8 * Scale,
						Leading = 8 * Scale
					}
				}
			}
		},
		PlayerTileSmall = {
			Base = {
				Container = {
					Gap = 8 * Scale,
					Spacing = {
						Top = 8 * Scale,
						Trailing = 8 * Scale,
						Bottom = 8 * Scale,
						Leading = 8 * Scale
					}
				},
				Image = {
					BorderRadius = 9999,
					Size = 96 * Scale,
					BackgroundColor = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
					BorderColor = {
						Transparency = 0.8,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					},
					BorderWidth = 3 * Scale
				},
				Status = {
					Size = 16 * Scale,
					BackgroundColor = {
						Transparency = 0,
						Color3 = Color3.new(0, 0.70588, 0.42745)
					},
					BorderColor = {
						Transparency = 0,
						Color3 = Color3.new(0.94902, 0.95686, 0.96078)
					},
					BorderWidth = 2.5 * Scale
				},
				Content = {
					Gap = 2 * Scale,
					Typography = {
						LineHeight = 1.032,
						LetterSpacing = 0.01,
						Font = Enum.Font.BuilderSansMedium,
						FontSize = 15.12 * Scale
					},
					ContentColor = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					}
				},
				Icon = { Size = 16 * Scale },
				Presence = {
					ContentColor = {
						Transparency = 0,
						Color3 = Color3.new(0.37647, 0.38039, 0.38431)
					}
				}
			}
		},
		Facepile = {
			Container = { Gap = 4 * Scale },
			FaceGroup = { Gap = -6 * Scale },
			Face = {
				BorderRadius = 9999,
				BackgroundColor = {
					Transparency = 0,
					Color3 = Color3.new(0.37647, 0.38039, 0.38431)
				},
				BorderWidth = 2 * Scale,
				BorderColor = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				Width = 16 * Scale,
				Height = 16 * Scale
			},
			Badge = {
				BorderRadius = 9999,
				BackgroundColor = {
					Transparency = 0,
					Color3 = Color3.new(0, 0.70588, 0.42745)
				},
				BorderWidth = 2 * Scale,
				BorderColor = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				Spacing = 4 * Scale,
				Height = 16 * Scale,
				MinWidth = 16 * Scale,
				ContentColor = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				Typography = {
					LineHeight = 1.111,
					LetterSpacing = 0.01,
					Font = Enum.Font.BuilderSansMedium,
					FontSize = 12.6 * Scale
				}
			},
			Label = {
				ContentColor = { Transparency = 0.4, Color3 = Color3.new(0, 0, 0) },
				Typography = {
					LineHeight = 1.032,
					LetterSpacing = 0,
					Font = Enum.Font.BuilderSans,
					FontSize = 15.12 * Scale
				}
			}
		},
		ControllerBar = {
			BackgroundColor = { Transparency = 0.9, Color3 = Color3.new(0, 0, 0) },
			BorderRadius = {
				LeadingTop = 9999,
				TrailingTop = 9999,
				TrailingBottom = 9999,
				LeadingBottom = 9999
			},
			Spacing = {
				Top = 8 * Scale,
				Trailing = 12 * Scale,
				Bottom = 8 * Scale,
				Leading = 12 * Scale
			},
			Gap = 16 * Scale
		},
		ControllerBarShortcut = {
			Container = {
				Gap = 4 * Scale,
				ContentColor = {
					Transparency = 0,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				}
			},
			Icon = { Size = 36 * Scale },
			Label = {
				Typography = {
					LineHeight = 1.032,
					LetterSpacing = 0.01,
					Font = Enum.Font.BuilderSansMedium,
					FontSize = 15.12 * Scale
				}
			}
		},
		SelectionCursor = {
			Inset = 0,
			BorderWidth = 2 * Scale,
			Offset = 6 * Scale,
			Gradient = {
				Start = {
					Transparency = 0,
					Color3 = Color3.new(0.74118, 0.7451, 0.7451)
				},
				End = {
					Transparency = 0,
					Color3 = Color3.new(0.74118, 0.7451, 0.7451)
				}
			}
		},
		StateLayer = {
			Base = { BorderWidth = 1 * Scale },
			Standard = {
				Initialize = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Default = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Hover = {
					Color = { Transparency = 0.88, Color3 = Color3.new(0, 0, 0) }
				},
				Pressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(0, 0, 0) }
				},
				Selected = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				SelectedPressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(0, 0, 0) }
				},
				Disabled = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				}
			},
			Lighten = {
				Initialize = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Default = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Hover = {
					Color = { Transparency = 0.88, Color3 = Color3.new(1, 1, 1) }
				},
				Pressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(1, 1, 1) }
				},
				Selected = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				SelectedPressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(1, 1, 1) }
				},
				Disabled = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				}
			},
			Inverse = {
				Initialize = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Default = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Hover = {
					Color = { Transparency = 0.88, Color3 = Color3.new(1, 1, 1) }
				},
				Pressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(1, 1, 1) }
				},
				Selected = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				SelectedPressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(1, 1, 1) }
				},
				Disabled = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				}
			},
			Darken = {
				Initialize = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Default = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				Hover = {
					Color = { Transparency = 0.88, Color3 = Color3.new(0, 0, 0) }
				},
				Pressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(0, 0, 0) }
				},
				Selected = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				},
				SelectedPressed = {
					Color = { Transparency = 0.8, Color3 = Color3.new(0, 0, 0) }
				},
				Disabled = {
					Color = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
				}
			}
		},
		MenuCell = {
			Base = {
				Container = {
					BorderWidth = 0,
					Height = 56 * Scale,
					ContentColor = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					},
					BackgroundColor = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
					BorderColor = {
						Transparency = 0.8,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					},
					BorderRadius = {
						TopLeading = 0,
						TopTrailing = 0,
						BottomTrailing = 0,
						BottomLeading = 0
					},
					Spacing = {
						Top = 0,
						Bottom = 0,
						Trailing = 12 * Scale,
						Leading = 12 * Scale
					}
				},
				IconFrame = { Size = 32 * Scale },
				TextFrame = {
					Spacing = {
						Top = 0,
						Bottom = 0,
						Trailing = 12 * Scale,
						Leading = 12 * Scale
					}
				},
				Text = {
					Typography = {
						LineHeight = 1.111,
						LetterSpacing = 0,
						Font = Enum.Font.BuilderSansBold,
						FontSize = 20.16 * Scale
					}
				},
				CheckFrame = { Size = 32 * Scale }
			},
			Divider = { Container = { BorderWidth = 1 * Scale } },
			Disabled = {
				Container = {
					ContentColor = {
						Transparency = 0.5,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					}
				}
			},
			HasRoundBottom = {
				Container = {
					BorderRadius = { BottomTrailing = 8 * Scale, BottomLeading = 8 * Scale }
				}
			},
			HasRoundTop = {
				Container = {
					BorderRadius = { TopLeading = 8 * Scale, TopTrailing = 8 * Scale }
				}
			}
		},
		BaseMenu = {
			BorderRadius = 8 * Scale,
			BackgroundColor = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }
		},
		StatGroup = { Gap = 8 * Scale },
		StatItem = {
			Container = {
				Gap = 2 * Scale,
				ContentColor = { Transparency = 0.4, Color3 = Color3.new(0, 0, 0) }
			},
			Icon = { Size = 16 * Scale },
			Label = {
				Typography = {
					LineHeight = 1.032,
					LetterSpacing = 0,
					Font = Enum.Font.BuilderSans,
					FontSize = 15.12 * Scale
				}
			}
		},
		MediaTile = {
			Container = { BorderRadius = 8 * Scale },
			Icon = { Size = 36 * Scale }
		},
		StatWidget = {
			Container = {
				Gap = 8 * Scale,
				ContentColor = {
					Transparency = 0,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				}
			},
			Icon = { Size = 48 * Scale },
			DataGroup = { Gap = 0 },
			Data = {
				Typography = {
					LineHeight = 1.032,
					LetterSpacing = -0.01,
					Font = Enum.Font.BuilderSansBold,
					FontSize = 35.28 * Scale
				}
			},
			Label = {
				Typography = {
					LineHeight = 1.111,
					LetterSpacing = 0,
					Font = Enum.Font.BuilderSansBold,
					FontSize = 20.16 * Scale
				}
			}
		},
		RateCount = {
			Container = {
				Spacing = 8 * Scale,
				Gap = 8 * Scale,
				BorderRadius = 8 * Scale,
				BackgroundColor = { Transparency = 0.7, Color3 = Color3.new(0, 0, 0) }
			},
			ButtonGroup = { Gap = 8 * Scale }
		},
		PlayerCount = {
			Container = {
				BorderRadius = 0,
				Spacing = 8 * Scale,
				BackgroundColor = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }
			}
		},
		VerticalScrollView = {
			Base = {
				Handle = {
					BorderRadius = 9999,
					BackgroundColor = { Transparency = 0.7, Color3 = Color3.new(0, 0, 0) },
					ContentColor = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					}
				},
				Icon = { Size = 36 * Scale },
				Track = {
					Opacity = 0,
					Spacing = { Top = 4 * Scale, Bottom = 4 * Scale }
				}
			},
			Compact = {
				Handle = { Width = 2 * Scale },
				Track = { Width = 12 * Scale }
			},
			Wide = {
				Handle = { Width = 8 * Scale },
				Track = { Width = 16 * Scale }
			},
			Gamepad = {
				Handle = { Width = 16 * Scale },
				Track = { Width = 16 * Scale }
			}
		},
		TextField = {
			Base = {
				Field = {
					Opacity = 1,
					BorderColor = {
						Transparency = 0.8,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					},
					BorderRadius = 8 * Scale,
					Typography = {
						LineHeight = 1.111,
						LetterSpacing = 0,
						Font = Enum.Font.BuilderSans,
						FontSize = 20.16 * Scale
					},
					Spacing = { Leading = 12 * Scale, Trailing = 12 * Scale },
					Gap = 8 * Scale
				},
				PlaceholderText = {
					ContentColor = { Transparency = 0.4, Color3 = Color3.new(0, 0, 0) }
				},
				FieldValue = {
					ContentColor = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					}
				},
				IconLeading = {
					ContentColor = { Transparency = 0.4, Color3 = Color3.new(0, 0, 0) },
					Size = 16 * Scale
				}
			},
			Error = {
				Field = {
					BorderColor = {
						Transparency = 0,
						Color3 = Color3.new(0.96863, 0.29412, 0.32157)
					}
				}
			},
			Disabled = { Field = { Opacity = 0.32 } }
		},
		InputLabel = {
			Base = {
				Opacity = 1,
				Typography = {
					LineHeight = 1.032,
					LetterSpacing = 0,
					Font = Enum.Font.BuilderSans,
					FontSize = 15.12 * Scale
				},
				ContentColor = {
					Transparency = 0,
					Color3 = Color3.new(0.37647, 0.38039, 0.38431)
				},
				Spacing = { Bottom = 4 * Scale }
			},
			Disabled = { Opacity = 0.32 }
		},
		HelperText = {
			Base = {
				Opacity = 1,
				Typography = {
					LineHeight = 1.111,
					LetterSpacing = 0.01,
					Font = Enum.Font.BuilderSansMedium,
					FontSize = 12.6 * Scale
				},
				ContentColor = {
					Transparency = 0,
					Color3 = Color3.new(0.37647, 0.38039, 0.38431)
				},
				Padding = { Top = 4 * Scale }
			},
			Error = {
				ContentColor = {
					Transparency = 0,
					Color3 = Color3.new(0.96863, 0.29412, 0.32157)
				}
			}
		}
	}
end