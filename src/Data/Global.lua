-- Path of Building
--
-- Module: Global
-- Global constants
--

-- Modern Color Palette based on Material Design 3 and contemporary UI trends
colorCodes = {
	-- Base text and UI colors (improved contrast and readability)
	NORMAL = "^xE3E3E3",        -- Improved light gray for better readability
	MAGIC = "^x6C7EFF",         -- Modern blue with better saturation
	RARE = "^xFFD700",          -- Rich gold for rare items
	UNIQUE = "^xFF8C42",        -- Warm orange for unique items
	RELIC = "^x4CAF50",         -- Material Green for relics
	GEM = "^x00BCD4",           -- Cyan for gems
	PROPHECY = "^x9C27B0",      -- Material Purple
	CURRENCY = "^xBCAAA4",      -- Warm gray for currency
	ENCHANTED = "^x81C784",     -- Light green for enchanted
	CUSTOM = "^x26A69A",        -- Teal for custom items
	SOURCE = "^x4FC3F7",        -- Light blue for sources
	UNSUPPORTED = "^xF44336",   -- Material Red for errors
	WARNING = "^xFF9800",       -- Material Orange for warnings
	TIP = "^x66BB6A",           -- Green for tips
	
	-- Damage types (more vibrant and distinguishable)
	FIRE = "^xF44336",          -- Bright red for fire
	COLD = "^x2196F3",          -- Blue for cold
	LIGHTNING = "^xFFEB3B",     -- Yellow for lightning
	CHAOS = "^x9C27B0",         -- Purple for chaos
	
	-- Status indicators (improved accessibility)
	POSITIVE = "^x4CAF50",      -- Material Green
	NEGATIVE = "^xF44336",      -- Material Red
	HIGHLIGHT = "^xFF5722",     -- Deep Orange for highlights
	
	-- Build stats
	OFFENCE = "^xFF5722",       -- Red-orange for offense
	DEFENCE = "^x3F51B5",       -- Indigo for defense
	
	-- Character classes (enhanced colors)
	SCION = "^xFFF3E0",         -- Warm white
	MARAUDER = "^xD32F2F",      -- Deep red
	WARRIOR = "^xD32F2F",       -- Deep red
	RANGER = "^x388E3C",        -- Forest green
	HUNTRESS = "^x388E3C",      -- Forest green
	WITCH = "^x512DA8",         -- Deep purple
	SORCERESS = "^x512DA8",     -- Deep purple
	DUELIST = "^xF57C00",       -- Deep orange
	MERCENARY = "^xF57C00",     -- Deep orange
	TEMPLAR = "^x7B1FA2",       -- Deep purple
	DRUID = "^x7B1FA2",         -- Deep purple
	SHADOW = "^x00695C",        -- Dark teal
	MONK = "^x00695C",          -- Dark teal
	
	-- Equipment slots (improved visibility)
	MAINHAND = "^x4CAF50",      -- Green
	MAINHANDBG = "^x1B5E20",    -- Dark green background
	OFFHAND = "^x5C6BC0",       -- Indigo
	OFFHANDBG = "^x1A237E",     -- Dark indigo background
	
	-- Special items
	SHAPER = "^x42A5F5",        -- Light blue
	ELDER = "^xAB47BC",         -- Purple
	FRACTURED = "^x8D6E63",     -- Brown
	ADJUDICATOR = "^xFFEB3B",   -- Yellow
	BASILISK = "^x4CAF50",      -- Green
	CRUSADER = "^x3F51B5",      -- Indigo
	EYRIE = "^x90A4AE",         -- Blue gray
	CLEANSING = "^xF44336",     -- Red
	TANGLE = "^x00695C",        -- Teal
	
	-- Status effect backgrounds (more subtle)
	CHILLBG = "^x263238",       -- Dark blue gray
	FREEZEBG = "^x1E3A8A",      -- Dark blue
	SHOCKBG = "^x374151",       -- Dark gray
	SCORCHBG = "^x451A03",      -- Dark brown
	BRITTLEBG = "^x1E293B",     -- Dark slate
	SAPBG = "^x451A03",         -- Dark brown
	
	-- League mechanics
	SCOURGE = "^xFF5722",       -- Deep orange
	CRUCIBLE = "^xFFC107",      -- Amber
	
	-- Modern UI colors for new design system
	UI_PRIMARY = "^x6366F1",        -- Modern indigo
	UI_PRIMARY_HOVER = "^x4F46E5",  -- Darker indigo for hover
	UI_SECONDARY = "^x64748B",      -- Slate gray
	UI_SUCCESS = "^x10B981",        -- Emerald
	UI_WARNING = "^xF59E0B",        -- Amber
	UI_ERROR = "^xEF4444",          -- Red
	UI_SURFACE = "^x1F2937",        -- Dark surface
	UI_SURFACE_LIGHT = "^x374151",  -- Light surface
	UI_BORDER = "^x4B5563",         -- Border gray
	UI_TEXT_PRIMARY = "^xF9FAFB",   -- Primary text
	UI_TEXT_SECONDARY = "^xD1D5DB", -- Secondary text
	UI_TEXT_MUTED = "^x9CA3AF",     -- Muted text
}
colorCodes.STRENGTH = colorCodes.MARAUDER
colorCodes.DEXTERITY = colorCodes.RANGER
colorCodes.INTELLIGENCE = colorCodes.WITCH

colorCodes.LIFE = colorCodes.MARAUDER
colorCodes.MANA = colorCodes.WITCH
colorCodes.SPIRIT = colorCodes.RARE
colorCodes.ES = colorCodes.SOURCE
colorCodes.WARD = colorCodes.RARE
colorCodes.ARMOUR = colorCodes.NORMAL
colorCodes.EVASION = colorCodes.POSITIVE
colorCodes.RAGE = colorCodes.WARNING
colorCodes.PHYS = colorCodes.NORMAL

defaultColorCodes = copyTable(colorCodes)
function updateColorCode(code, color)
 	if colorCodes[code] then
		colorCodes[code] = color
	end
end

-- Modern UI Helper Functions for enhanced drawing
modernUI = {}

-- DPI and Scaling System for 4K support
modernUI.dpi = {}

-- Initialize DPI scaling system
function modernUI.dpi.init()
	local screenW, screenH = GetScreenSize()
	
	-- Detect DPI scaling based on screen resolution and typical monitor sizes
	-- This is an approximation since we can't directly query system DPI
	local detectedScale = 1.0
	
	if screenW >= 3840 and screenH >= 2160 then
		-- 4K resolution - likely needs 2x scaling
		detectedScale = 2.0
	elseif screenW >= 2560 and screenH >= 1440 then
		-- 1440p - might need 1.25x or 1.5x scaling
		detectedScale = 1.25
	elseif screenW >= 1920 and screenH >= 1080 then
		-- 1080p - standard scaling
		detectedScale = 1.0
	else
		-- Lower resolutions
		detectedScale = 1.0
	end
	
	-- Allow manual override from settings
	modernUI.dpi.scale = main and main.uiScale or detectedScale
	modernUI.dpi.autoDetectedScale = detectedScale
	
	-- Calculate derived values
	modernUI.dpi.fontScale = modernUI.dpi.scale
	modernUI.dpi.shadowScale = modernUI.dpi.scale
	
	-- Store original screen dimensions
	modernUI.dpi.screenW = screenW
	modernUI.dpi.screenH = screenH
	
	ConPrintf("DPI System initialized: Scale=%.2f, Auto-detected=%.2f, Resolution=%dx%d", 
		modernUI.dpi.scale, detectedScale, screenW, screenH)
end

-- Scale size values based on DPI
function modernUI.dpi.scaleSize(size)
	if not modernUI.dpi.scale then
		modernUI.dpi.init()
	end
	return math.floor(size * modernUI.dpi.scale + 0.5)
end

-- Scale font size with special handling
function modernUI.dpi.scaleFont(fontSize)
	if not modernUI.dpi.fontScale then
		modernUI.dpi.init()
	end
	-- Font scaling is slightly different - we want crisp text
	local scaled = fontSize * modernUI.dpi.fontScale
	-- Round to nearest even number for better font rendering
	return math.floor(scaled / 2 + 0.5) * 2
end

-- Scale coordinate values  
function modernUI.dpi.scaleCoord(coord)
	if not modernUI.dpi.scale then
		modernUI.dpi.init()
	end
	return math.floor(coord * modernUI.dpi.scale + 0.5)
end

-- Get available UI scale options
function modernUI.dpi.getScaleOptions()
	return {
		{label = "50%", value = 0.5},
		{label = "75%", value = 0.75}, 
		{label = "100%", value = 1.0},
		{label = "125%", value = 1.25},
		{label = "150%", value = 1.5},
		{label = "175%", value = 1.75},
		{label = "200%", value = 2.0},
		{label = "250%", value = 2.5},
		{label = "300%", value = 3.0},
		{label = "Auto", value = -1} -- Special value for auto-detection
	}
end

-- Set UI scale and reinitialize
function modernUI.dpi.setScale(newScale)
	if newScale == -1 then
		-- Auto-detection
		modernUI.dpi.init()
	else
		modernUI.dpi.scale = newScale
		modernUI.dpi.fontScale = newScale
		modernUI.dpi.shadowScale = newScale
	end
	
	-- Save to settings
	if main then
		main.uiScale = newScale
	end
	
	ConPrintf("UI Scale changed to: %.2f", modernUI.dpi.scale)
end

-- High-Quality Font System for 4K
modernUI.fonts = {}

-- Get optimal font size for current DPI
function modernUI.fonts.getOptimalSize(baseFontSize)
	if not modernUI.dpi.scale then
		modernUI.dpi.init()
	end
	
	local scaledSize = modernUI.dpi.scaleFont(baseFontSize)
	
	-- Available font sizes in the system (based on existing .tga files)
	local availableSizes = {10, 12, 14, 16, 18, 20, 24, 28, 32}
	
	-- For high DPI, we might need larger fonts
	if modernUI.dpi.scale >= 2.0 then
		-- Add larger sizes for 4K
		availableSizes = {10, 12, 14, 16, 18, 20, 24, 28, 32, 40, 48, 56, 64}
	elseif modernUI.dpi.scale >= 1.5 then
		-- Add medium sizes for 1440p
		availableSizes = {10, 12, 14, 16, 18, 20, 24, 28, 32, 40, 48}
	end
	
	-- Find closest available size
	local bestSize = availableSizes[1]
	local bestDiff = math.abs(scaledSize - bestSize)
	
	for _, size in ipairs(availableSizes) do
		local diff = math.abs(scaledSize - size)
		if diff < bestDiff then
			bestSize = size
			bestDiff = diff
		end
	end
	
	return bestSize
end

-- Enhanced DrawString wrapper with DPI scaling
function modernUI.fonts.drawString(x, y, align, height, font, text)
	-- Scale coordinates
	local scaledX = modernUI.dpi.scaleCoord(x)
	local scaledY = modernUI.dpi.scaleCoord(y)
	
	-- Get optimal font size
	local optimalHeight = modernUI.fonts.getOptimalSize(height)
	
	-- Use the enhanced font rendering
	DrawString(scaledX, scaledY, align, optimalHeight, font, text)
end

-- Enhanced DrawStringWidth wrapper with DPI scaling
function modernUI.fonts.getStringWidth(height, font, text)
	local optimalHeight = modernUI.fonts.getOptimalSize(height)
	local width = DrawStringWidth(optimalHeight, font, text)
	
	-- Scale the result back down if we used a larger font
	if optimalHeight ~= height then
		width = width * (height / optimalHeight)
	end
	
	return modernUI.dpi.scaleSize(width)
end

-- Create high-resolution font files (this would be called during setup)
function modernUI.fonts.generateHighResFonts()
	-- This is a placeholder - in real implementation, we would:
	-- 1. Use a font rendering library to generate .tga files
	-- 2. Create fonts at 40, 48, 56, 64, 72, 96px sizes
	-- 3. Save them in runtime/SimpleGraphic/Fonts/
	
	ConPrintf("High-resolution fonts would be generated here for 4K support")
	ConPrintf("Sizes needed: 40, 48, 56, 64, 72, 96px for Liberation Sans and Bitstream Vera Sans Mono")
end

-- Draw rounded rectangle using multiple small rectangles (approximation) - DPI Aware
function modernUI.drawRoundedRect(x, y, width, height, radius)
	-- Scale all parameters for DPI
	x = modernUI.dpi.scaleCoord(x)
	y = modernUI.dpi.scaleCoord(y) 
	width = modernUI.dpi.scaleSize(width)
	height = modernUI.dpi.scaleSize(height)
	radius = modernUI.dpi.scaleSize(radius)
	
	radius = math.min(radius, width/2, height/2)
	
	-- Main body (without corners)
	DrawImage(nil, x + radius, y, width - 2*radius, height)
	DrawImage(nil, x, y + radius, radius, height - 2*radius)
	DrawImage(nil, x + width - radius, y + radius, radius, height - 2*radius)
	
	-- Corner approximation using smaller rectangles - scaled for DPI
	local steps = math.max(3, math.floor(radius/3))
	local pixelSize = modernUI.dpi.scaleSize(1) -- Scale pixel size for high DPI
	
	for i = 0, steps-1 do
		local angle = (i * 90) / steps
		local cos_a = math.cos(math.rad(angle))
		local sin_a = math.sin(math.rad(angle))
		
		-- Top-left corner
		local cx1 = x + radius - radius * cos_a
		local cy1 = y + radius - radius * sin_a
		DrawImage(nil, cx1, cy1, pixelSize * 2, pixelSize * 2)
		
		-- Top-right corner  
		local cx2 = x + width - radius + radius * sin_a
		local cy2 = y + radius - radius * cos_a
		DrawImage(nil, cx2, cy2, pixelSize * 2, pixelSize * 2)
		
		-- Bottom-right corner
		local cx3 = x + width - radius + radius * cos_a
		local cy3 = y + height - radius + radius * sin_a
		DrawImage(nil, cx3, cy3, pixelSize * 2, pixelSize * 2)
		
		-- Bottom-left corner
		local cx4 = x + radius - radius * sin_a
		local cy4 = y + height - radius + radius * cos_a
		DrawImage(nil, cx4, cy4, pixelSize * 2, pixelSize * 2)
	end
end

-- Original function without DPI scaling (for internal use)
function modernUI.drawRoundedRectRaw(x, y, width, height, radius)
	radius = math.min(radius, width/2, height/2)
	
	-- Main body (without corners)
	DrawImage(nil, x + radius, y, width - 2*radius, height)
	DrawImage(nil, x, y + radius, radius, height - 2*radius)
	DrawImage(nil, x + width - radius, y + radius, radius, height - 2*radius)
	
	-- Corner approximation using smaller rectangles
	local steps = math.max(3, math.floor(radius/3))
	for i = 0, steps-1 do
		local angle = (i * 90) / steps
		local cos_a = math.cos(math.rad(angle))
		local sin_a = math.sin(math.rad(angle))
		
		-- Top-left corner
		local cx1 = x + radius - radius * cos_a
		local cy1 = y + radius - radius * sin_a
		DrawImage(nil, cx1, cy1, 2, 2)
		
		-- Top-right corner  
		local cx2 = x + width - radius + radius * sin_a
		local cy2 = y + radius - radius * cos_a
		DrawImage(nil, cx2, cy2, 2, 2)
		
		-- Bottom-right corner
		local cx3 = x + width - radius + radius * cos_a
		local cy3 = y + height - radius + radius * sin_a
		DrawImage(nil, cx3, cy3, 2, 2)
		
		-- Bottom-left corner
		local cx4 = x + radius - radius * sin_a
		local cy4 = y + height - radius + radius * cos_a
		DrawImage(nil, cx4, cy4, 2, 2)
	end
end

-- Draw shadow effect - DPI Aware
function modernUI.drawShadow(x, y, width, height, shadowSize, opacity)
	shadowSize = modernUI.dpi.scaleSize(shadowSize or 4)
	opacity = opacity or 0.3
	
	-- Scale coordinates and dimensions
	x = modernUI.dpi.scaleCoord(x)
	y = modernUI.dpi.scaleCoord(y)
	width = modernUI.dpi.scaleSize(width)
	height = modernUI.dpi.scaleSize(height)
	
	-- Simple shadow approximation with better quality for high DPI
	for i = 1, shadowSize do
		local alpha = opacity * (shadowSize - i) / shadowSize
		SetDrawColor(0, 0, 0, alpha)
		DrawImage(nil, x + i, y + i, width, height)
	end
end

-- Modern button states
modernUI.buttonStates = {
	normal = {
		bg = {0.2, 0.24, 0.31},        -- UI_SURFACE
		border = {0.29, 0.33, 0.39},   -- UI_BORDER  
		text = {0.98, 0.98, 0.99}      -- UI_TEXT_PRIMARY
	},
	hover = {
		bg = {0.31, 0.35, 0.46},       -- Lighter surface
		border = {0.39, 0.45, 0.55},   -- Lighter border
		text = {1, 1, 1}               -- Pure white text
	},
	active = {
		bg = {0.39, 0.27, 0.89},       -- UI_PRIMARY
		border = {0.31, 0.21, 0.77},   -- UI_PRIMARY_HOVER
		text = {1, 1, 1}               -- White text
	},
	disabled = {
		bg = {0.16, 0.16, 0.18},       -- Darker surface
		border = {0.24, 0.24, 0.28},   -- Darker border
		text = {0.61, 0.64, 0.69}      -- UI_TEXT_MUTED
	}
}

-- Draw modern button - DPI Aware
function modernUI.drawButton(x, y, width, height, state, label, radius)
	radius = radius or 6
	state = state or "normal"
	
	local colors = modernUI.buttonStates[state]
	
	-- Draw shadow for non-disabled buttons (shadow function handles DPI scaling)
	if state ~= "disabled" then
		modernUI.drawShadow(x, y, width, height, 3, 0.2)
	end
	
	-- Scale coordinates and dimensions for drawing (functions handle DPI internally)
	local scaledX = modernUI.dpi.scaleCoord(x)
	local scaledY = modernUI.dpi.scaleCoord(y)
	local scaledW = modernUI.dpi.scaleSize(width)
	local scaledH = modernUI.dpi.scaleSize(height)
	local scaledR = modernUI.dpi.scaleSize(radius)
	
	-- Draw background using raw function (already scaled coordinates)
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledW, scaledH, scaledR)
	
	-- Draw border using raw function
	SetDrawColor(colors.border[1], colors.border[2], colors.border[3])
	local borderWidth = modernUI.dpi.scaleSize(1)
	modernUI.drawRoundedRectRaw(scaledX - borderWidth, scaledY - borderWidth, 
								scaledW + 2*borderWidth, scaledH + 2*borderWidth, scaledR + borderWidth)
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledW, scaledH, scaledR)
	
	-- Draw text with DPI-scaled font
	if label then
		SetDrawColor(colors.text[1], colors.text[2], colors.text[3])
		local textHeight = modernUI.dpi.scaleFont(height - 4)
		local textY = scaledY + (scaledH - textHeight) / 2
		DrawString(scaledX + scaledW/2, textY, "CENTER_X", textHeight, "VAR", label)
	end
end

-- Modern input field states  
modernUI.inputStates = {
	normal = {
		bg = {0.09, 0.11, 0.15},       -- Darker background
		border = {0.29, 0.33, 0.39},   -- UI_BORDER
		text = {0.98, 0.98, 0.99}      -- UI_TEXT_PRIMARY
	},
	focus = {
		bg = {0.11, 0.13, 0.18},       -- Slightly lighter
		border = {0.39, 0.27, 0.89},   -- UI_PRIMARY border
		text = {1, 1, 1}               -- Pure white
	},
	disabled = {
		bg = {0.06, 0.07, 0.09},       -- Very dark
		border = {0.19, 0.21, 0.24},   -- Dark border
		text = {0.61, 0.64, 0.69}      -- UI_TEXT_MUTED
	}
}

-- Draw modern input field - DPI Aware
function modernUI.drawInput(x, y, width, height, state, radius)
	radius = radius or 4
	state = state or "normal"
	
	local colors = modernUI.inputStates[state]
	
	-- Scale coordinates and dimensions
	local scaledX = modernUI.dpi.scaleCoord(x)
	local scaledY = modernUI.dpi.scaleCoord(y)
	local scaledW = modernUI.dpi.scaleSize(width)
	local scaledH = modernUI.dpi.scaleSize(height)
	local scaledR = modernUI.dpi.scaleSize(radius)
	
	-- Draw background
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledW, scaledH, scaledR)
	
	-- Draw border (thicker for focus state)
	local borderWidth = modernUI.dpi.scaleSize(state == "focus" and 2 or 1)
	SetDrawColor(colors.border[1], colors.border[2], colors.border[3])
	for i = 1, borderWidth do
		modernUI.drawRoundedRectRaw(scaledX - i, scaledY - i, scaledW + 2*i, scaledH + 2*i, scaledR + i)
	end
	-- Redraw background to create border effect
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledW, scaledH, scaledR)
end

-- Draw modern checkbox - DPI Aware
function modernUI.drawCheckbox(x, y, size, state, checked, radius)
	radius = radius or 3
	state = state or "normal"
	
	local colors = modernUI.checkboxStates[state]
	if checked and state == "normal" then
		colors = modernUI.checkboxStates.checked
	end
	
	-- Scale coordinates and dimensions
	local scaledX = modernUI.dpi.scaleCoord(x)
	local scaledY = modernUI.dpi.scaleCoord(y)
	local scaledSize = modernUI.dpi.scaleSize(size)
	local scaledR = modernUI.dpi.scaleSize(radius)
	
	-- Draw background
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledSize, scaledSize, scaledR)
	
	-- Draw border
	SetDrawColor(colors.border[1], colors.border[2], colors.border[3])
	local borderWidth = modernUI.dpi.scaleSize(1)
	modernUI.drawRoundedRectRaw(scaledX - borderWidth, scaledY - borderWidth, 
								scaledSize + 2*borderWidth, scaledSize + 2*borderWidth, scaledR + borderWidth)
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledSize, scaledSize, scaledR)
	
	-- Draw checkmark if checked
	if checked then
		SetDrawColor(colors.check[1], colors.check[2], colors.check[3])
		local checkSize = scaledSize * 0.6
		local checkX = scaledX + (scaledSize - checkSize) / 2
		local checkY = scaledY + (scaledSize - checkSize) / 2
		
		-- Simple checkmark using lines
		local lineWidth = modernUI.dpi.scaleSize(2)
		for i = 0, lineWidth - 1 do
			-- Draw checkmark lines
			DrawImage(nil, checkX + checkSize * 0.2 + i, checkY + checkSize * 0.5, 1, checkSize * 0.3)
			DrawImage(nil, checkX + checkSize * 0.4 + i, checkY + checkSize * 0.7, 1, checkSize * 0.3)
			DrawImage(nil, checkX + checkSize * 0.4, checkY + checkSize * 0.7 + i, checkSize * 0.4, 1)
		end
	end
end

-- Modern dropdown states (if not already defined)
if not modernUI.dropdownStates then
	modernUI.dropdownStates = {
		normal = {
			bg = {0.09, 0.11, 0.15},       -- Dark background
			border = {0.29, 0.33, 0.39},   -- UI_BORDER
			text = {0.98, 0.98, 0.99}      -- UI_TEXT_PRIMARY
		},
		hover = {
			bg = {0.11, 0.13, 0.18},       -- Lighter background
			border = {0.39, 0.45, 0.55},   -- Lighter border
			text = {1, 1, 1}               -- Pure white
		},
		focus = {
			bg = {0.11, 0.13, 0.18},       -- Lighter background
			border = {0.39, 0.27, 0.89},   -- UI_PRIMARY
			text = {1, 1, 1}               -- Pure white
		},
		disabled = {
			bg = {0.06, 0.07, 0.09},       -- Very dark background
			border = {0.19, 0.21, 0.24},   -- Dark border
			text = {0.61, 0.64, 0.69}      -- UI_TEXT_MUTED
		}
	}
end

-- Draw modern dropdown - DPI Aware
function modernUI.drawDropdown(x, y, width, height, state, radius)
	radius = radius or 4
	state = state or "normal"
	
	local colors = modernUI.dropdownStates[state]
	
	-- Scale coordinates and dimensions
	local scaledX = modernUI.dpi.scaleCoord(x)
	local scaledY = modernUI.dpi.scaleCoord(y)
	local scaledW = modernUI.dpi.scaleSize(width)
	local scaledH = modernUI.dpi.scaleSize(height)
	local scaledR = modernUI.dpi.scaleSize(radius)
	
	-- Draw background
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledW, scaledH, scaledR)
	
	-- Draw border
	SetDrawColor(colors.border[1], colors.border[2], colors.border[3])
	local borderWidth = modernUI.dpi.scaleSize(state == "focus" and 2 or 1)
	modernUI.drawRoundedRectRaw(scaledX - borderWidth, scaledY - borderWidth, 
								scaledW + 2*borderWidth, scaledH + 2*borderWidth, scaledR + borderWidth)
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRectRaw(scaledX, scaledY, scaledW, scaledH, scaledR)
	
	-- Draw dropdown arrow
	SetDrawColor(colors.text[1], colors.text[2], colors.text[3])
	local arrowSize = modernUI.dpi.scaleSize(6)
	local arrowX = scaledX + scaledW - scaledH/2 - arrowSize/2
	local arrowY = scaledY + scaledH/2 - arrowSize/4
	
	-- Simple arrow using lines
	for i = 0, arrowSize/2 do
		DrawImage(nil, arrowX + i, arrowY + i, arrowSize - 2*i, 1)
	end
end

-- Modern checkbox states
modernUI.checkboxStates = {
	normal = {
		bg = {0.09, 0.11, 0.15},       -- Dark background
		border = {0.29, 0.33, 0.39},   -- UI_BORDER
		check = {0.98, 0.98, 0.99},    -- UI_TEXT_PRIMARY
		text = {0.98, 0.98, 0.99}      -- UI_TEXT_PRIMARY
	},
	hover = {
		bg = {0.11, 0.13, 0.18},       -- Lighter background
		border = {0.39, 0.45, 0.55},   -- Lighter border
		check = {1, 1, 1},             -- Pure white
		text = {1, 1, 1}               -- Pure white
	},
	checked = {
		bg = {0.39, 0.27, 0.89},       -- UI_PRIMARY
		border = {0.31, 0.21, 0.77},   -- UI_PRIMARY_HOVER
		check = {1, 1, 1},             -- White check
		text = {0.98, 0.98, 0.99}      -- UI_TEXT_PRIMARY
	},
	disabled = {
		bg = {0.06, 0.07, 0.09},       -- Very dark
		border = {0.19, 0.21, 0.24},   -- Dark border
		check = {0.41, 0.44, 0.49},    -- Muted check
		text = {0.61, 0.64, 0.69}      -- UI_TEXT_MUTED
	}
}

-- Draw modern checkbox
function modernUI.drawCheckbox(x, y, size, state, checked, radius)
	radius = radius or 3
	state = state or "normal"
	
	local colors = modernUI.checkboxStates[state]
	if checked and state == "normal" then
		colors = modernUI.checkboxStates.checked
	end
	
	-- Draw background
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRect(x, y, size, size, radius)
	
	-- Draw border
	SetDrawColor(colors.border[1], colors.border[2], colors.border[3])
	modernUI.drawRoundedRect(x-1, y-1, size+2, size+2, radius+1)
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRect(x, y, size, size, radius)
	
	-- Draw checkmark if checked
	if checked then
		SetDrawColor(colors.check[1], colors.check[2], colors.check[3])
		local centerX, centerY = x + size/2, y + size/2
		local checkSize = size * 0.6
		
		-- Modern checkmark using lines
		local points = {
			{centerX - checkSize*0.3, centerY},
			{centerX - checkSize*0.1, centerY + checkSize*0.2},
			{centerX + checkSize*0.3, centerY - checkSize*0.2}
		}
		
		-- Draw checkmark with thickness
		for thickness = 0, 1 do
			for i = 1, #points - 1 do
				local x1, y1 = points[i][1], points[i][2] + thickness
				local x2, y2 = points[i+1][1], points[i+1][2] + thickness
				
				-- Simple line approximation
				local dx = x2 - x1
				local dy = y2 - y1
				local steps = math.max(math.abs(dx), math.abs(dy))
				
				for step = 0, steps do
					local t = step / steps
					local px = x1 + dx * t
					local py = y1 + dy * t
					DrawImage(nil, px, py, 2, 2)
				end
			end
		end
	end
end

-- Modern dropdown states
modernUI.dropdownStates = {
	normal = {
		bg = {0.09, 0.11, 0.15},       -- Dark background
		border = {0.29, 0.33, 0.39},   -- UI_BORDER
		text = {0.98, 0.98, 0.99},     -- UI_TEXT_PRIMARY
		arrow = {0.61, 0.64, 0.69}     -- UI_TEXT_MUTED
	},
	hover = {
		bg = {0.11, 0.13, 0.18},       -- Lighter background
		border = {0.39, 0.45, 0.55},   -- Lighter border
		text = {1, 1, 1},              -- Pure white
		arrow = {0.82, 0.85, 0.87}     -- Lighter arrow
	},
	focus = {
		bg = {0.11, 0.13, 0.18},       -- Lighter background
		border = {0.39, 0.27, 0.89},   -- UI_PRIMARY border
		text = {1, 1, 1},              -- Pure white
		arrow = {0.39, 0.27, 0.89}     -- Primary arrow
	},
	disabled = {
		bg = {0.06, 0.07, 0.09},       -- Very dark
		border = {0.19, 0.21, 0.24},   -- Dark border
		text = {0.61, 0.64, 0.69},     -- UI_TEXT_MUTED
		arrow = {0.41, 0.44, 0.49}     -- Dark arrow
	}
}

-- Draw modern dropdown
function modernUI.drawDropdown(x, y, width, height, state, radius)
	radius = radius or 4
	state = state or "normal"
	
	local colors = modernUI.dropdownStates[state]
	
	-- Draw background
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRect(x, y, width, height, radius)
	
	-- Draw border
	local borderWidth = state == "focus" and 2 or 1
	SetDrawColor(colors.border[1], colors.border[2], colors.border[3])
	for i = 1, borderWidth do
		modernUI.drawRoundedRect(x-i, y-i, width+2*i, height+2*i, radius+i)
	end
	SetDrawColor(colors.bg[1], colors.bg[2], colors.bg[3])
	modernUI.drawRoundedRect(x, y, width, height, radius)
	
	-- Draw dropdown arrow
	SetDrawColor(colors.arrow[1], colors.arrow[2], colors.arrow[3])
	local arrowX = x + width - height/2
	local arrowY = y + height/2
	local arrowSize = height * 0.2
	
	-- Modern down arrow
	for i = 0, arrowSize do
		local lineWidth = i * 2 + 1
		DrawImage(nil, arrowX - lineWidth/2, arrowY - arrowSize/2 + i, lineWidth, 1)
	end
end

function hexToRGB(hex)
	hex = hex:gsub("0x", "") -- Remove "0x" prefix
	hex = hex:gsub("#","") -- Remove '#' if present
	if #hex ~= 6 then
		return nil
	end
	local r = (tonumber(hex:sub(1, 2), 16)) / 255
	local g = (tonumber(hex:sub(3, 4), 16)) / 255
	local b = (tonumber(hex:sub(5, 6), 16)) / 255
	return {r, g, b}
end

-- NOTE: the LuaJIT bitwise operations we have are not 64-bit
-- so we need to implement them ourselves. Lua uses 53-bit doubles.
HIGH_MASK_53 = 0x1FFFFF
function OR64(...)
    local args = {...}
    if #args < 2 then
        return args[1] or 0
    end
    
    -- Start with first value
    local result = args[1]
    
    -- OR with each subsequent value
    for i = 2, #args do
        -- Split into high and low 32-bit parts
        local ah = math.floor(result / 0x100000000)
        local al = result % 0x100000000
        local bh = math.floor(args[i] / 0x100000000)
        local bl = args[i] % 0x100000000
        
        -- Perform OR operation on both parts
        local high = bit.bor(ah, bh)
        local low = bit.bor(al, bl)
        
        -- Combine the results
        result = bit.band(high, HIGH_MASK_53) * 0x100000000 + low
    end
    
    return result
end

function AND64(...)
    local args = {...}
    if #args < 2 then
        return args[1] or 0
    end
    
    -- Start with first value
    local result = args[1]
    
    -- AND with each subsequent value
    for i = 2, #args do
        -- Split into high and low 32-bit parts
        local ah = math.floor(result / 0x100000000)
        local al = result % 0x100000000
        local bh = math.floor(args[i] / 0x100000000)
        local bl = args[i] % 0x100000000
        
        -- Perform AND operation on both parts
        local high = bit.band(ah, bh)
        local low = bit.band(al, bl)
        
        -- Combine the results
        result = bit.band(high, HIGH_MASK_53) * 0x100000000 + low
    end
    
    return result
end

function XOR64(...)
    local args = {...}
    if #args < 2 then
        return args[1] or 0
    end
    
    -- Start with first value
    local result = args[1]
    
    -- XOR with each subsequent value
    for i = 2, #args do
        -- Split into high and low 32-bit parts
        local ah = math.floor(result / 0x100000000)
        local al = result % 0x100000000
        local bh = math.floor(args[i] / 0x100000000)
        local bl = args[i] % 0x100000000
        
        -- Perform XOR operation on both parts
        local high = bit.bxor(ah, bh)
        local low = bit.bxor(al, bl)
        
        -- Combine the results
        result = bit.band(high, HIGH_MASK_53) * 0x100000000 + low
    end
    
    return result
end

function NOT64(a)
    -- Split into high and low 32-bit parts
    local ah = math.floor(a / 0x100000000)
    local al = a % 0x100000000
    
    -- Perform NOT operation on both parts
    local high = bit.bnot(ah)
    local low = bit.bnot(al)
    
    -- Convert negative numbers to their unsigned equivalents
    if high < 0 then high = high + 0x100000000 end
    if low < 0 then low = low + 0x100000000 end
    
    -- Use bit operations to combine the results
    -- This avoids potential floating-point precision issues
    return bit.band(high, HIGH_MASK_53) * 0x100000000 + low
end

function strHex64(value)
    -- Split into high and low 32-bit parts
    local high = math.floor(value / 0x100000000)
    local low = value % 0x100000000
    
    -- Stringify as two 8-digit hex values
    return string.format("0x%08X%08X", high, low)
end

ModFlag = { }
-- Damage modes
ModFlag.Attack =	 0x0000000000000001
ModFlag.Spell =		 0x0000000000000002
ModFlag.Hit =		 0x0000000000000004
ModFlag.Dot =		 0x0000000000000008
ModFlag.Cast =		 0x0000000000000010
-- Damage sources
ModFlag.Melee =		 0x0000000000000100
ModFlag.Area =		 0x0000000000000200
ModFlag.Projectile = 0x0000000000000400
ModFlag.SourceMask = 0x0000000000000600
ModFlag.Ailment =	 0x0000000000000800
ModFlag.MeleeHit =	 0x0000000000001000
ModFlag.Weapon =	 0x0000000000002000
-- Weapon types
ModFlag.Axe =		 0x0000000000010000
ModFlag.Bow =		 0x0000000000020000
ModFlag.Claw =		 0x0000000000040000
ModFlag.Dagger =	 0x0000000000080000
ModFlag.Mace =		 0x0000000000100000
ModFlag.Staff =		 0x0000000000200000
ModFlag.Sword =		 0x0000000000400000
ModFlag.Wand =		 0x0000000000800000
ModFlag.Unarmed =	 0x0000000001000000
ModFlag.Fishing =	 0x0000000002000000
ModFlag.Crossbow =	 0x0000000004000000
ModFlag.Flail =		 0x0000000008000000
ModFlag.Spear =		 0x0000000010000000
-- Weapon classes
ModFlag.WeaponMelee =0x0000000100000000
ModFlag.WeaponRanged=0x0000000200000000
ModFlag.Weapon1H =	 0x0000000400000000
ModFlag.Weapon2H =	 0x0000000800000000
ModFlag.WeaponMask = 0x0000000F1FFF0000

KeywordFlag = { }
-- Skill keywords
KeywordFlag.Aura =		0x00000001
KeywordFlag.Curse =		0x00000002
KeywordFlag.Warcry =	0x00000004
KeywordFlag.Movement =	0x00000008
KeywordFlag.Physical =	0x00000010
KeywordFlag.Fire =		0x00000020
KeywordFlag.Cold =		0x00000040
KeywordFlag.Lightning =	0x00000080
KeywordFlag.Chaos =		0x00000100
KeywordFlag.Vaal =		0x00000200
KeywordFlag.Bow =		0x00000400
-- Skill types
KeywordFlag.Trap =		0x00001000
KeywordFlag.Mine =		0x00002000
KeywordFlag.Totem =		0x00004000
KeywordFlag.Minion =	0x00008000
KeywordFlag.Attack =	0x00010000
KeywordFlag.Spell =		0x00020000
KeywordFlag.Hit =		0x00040000
KeywordFlag.Ailment =	0x00080000
KeywordFlag.Brand =		0x00100000
-- Other effects
KeywordFlag.Poison =	0x00200000
KeywordFlag.Bleed =		0x00400000
KeywordFlag.Ignite =	0x00800000
-- Damage over Time types
KeywordFlag.PhysicalDot=0x01000000
KeywordFlag.LightningDot=0x02000000
KeywordFlag.ColdDot =	0x04000000
KeywordFlag.FireDot =	0x08000000
KeywordFlag.ChaosDot =	0x10000000
---The default behavior for KeywordFlags is to match *any* of the specified flags.
---Including the "MatchAll" flag when creating a mod will cause *all* flags to be matched rather than any.
KeywordFlag.MatchAll =	0x40000000

-- Helper function to compare KeywordFlags
local band = AND64
local bnot = NOT64
local MatchAllMask = bnot(KeywordFlag.MatchAll)
---@param keywordFlags number The KeywordFlags to be compared to.
---@param modKeywordFlags number The KeywordFlags stored in the mod.
---@return boolean Whether the KeywordFlags in the mod are satisfied.
function MatchKeywordFlags(keywordFlags, modKeywordFlags)
	local matchAll = band(modKeywordFlags, KeywordFlag.MatchAll) ~= 0
	modKeywordFlags = band(modKeywordFlags, MatchAllMask)
	keywordFlags = band(keywordFlags, MatchAllMask)
	if matchAll then
		return band(keywordFlags, modKeywordFlags) == modKeywordFlags
	end
	return modKeywordFlags == 0 or band(keywordFlags, modKeywordFlags) ~= 0
end

-- Active skill types, used in ActiveSkills.dat and GrantedEffects.dat
-- Names taken from ActiveSkillType.dat as of PoE 3.17
SkillType = {
	Attack = 1,
	Spell = 2,
	Projectile = 3, -- Specifically skills which fire projectiles
	DualWieldOnly = 4, -- Attack requires dual wielding, only used on Dual Strike
	Buff = 5,
	Minion = 6,
	Damage = 7, -- Skill hits (not used on attacks because all of them hit)
	Area = 8,
	Duration = 9,
	RequiresShield = 10,
	ProjectileSpeed = 11,
	HasReservation = 12,
	ReservationBecomesCost = 13,
	Trappable = 14, -- Skill can be turned into a trap
	Totemable = 15, -- Skill can be turned into a totem
	Mineable = 16, -- Skill can be turned into a mine
	ElementalStatus = 17, -- Causes elemental status effects, but doesn't hit (used on Herald of Ash to allow Elemental Proliferation to apply)
	MinionsCanExplode = 18,
	Chains = 19,
	Melee = 20,
	MeleeSingleTarget = 21,
	Multicastable = 22, -- Spell can repeat via Spell Echo
	TotemCastsAlone = 23,
	CausesBurning = 24, -- Deals burning damage
	SummonsTotem = 25,
	TotemCastsWhenNotDetached = 26,
	Physical = 27,
	Fire = 28,
	Cold = 29,
	Lightning = 30,
	Triggerable = 31,
	Triggers = 32,
	Trapped = 33,
	Movement = 34,
	DamageOverTime = 35,
	RemoteMined = 36,
	Triggered = 37,
	Vaal = 38,
	Aura = 39,
	CanTargetUnusableCorpse = 40, -- Doesn't appear to be used at all
	RangedAttack = 41,
	Chaos = 42,
	FixedSpeedProjectile = 43, -- Not used by any skill
	ThresholdJewelArea = 44, -- Allows Burning Arrow and Vigilant Strike to be supported by Inc AoE and Conc Effect
	ThresholdJewelProjectile = 45,
	ThresholdJewelDuration = 46, -- Allows Burning Arrow to be supported by Inc/Less Duration and Rapid Decay
	ThresholdJewelRangedAttack = 47,
	Channel = 48,
	DegenOnlySpellDamage = 49, -- Allows Contagion, Blight and Scorching Ray to be supported by Controlled Destruction
	InbuiltTrigger = 50, -- Skill granted by item that is automatically triggered, prevents trigger gems and trap/mine/totem from applying
	Golem = 51,
	Herald = 52,
	AuraAffectsEnemies = 53, -- Used by Death Aura, added by Blasphemy
	NoRuthless = 54,
	ThresholdJewelSpellDamage = 55,
	Cascadable = 56, -- Spell can cascade via Spell Cascade
	ProjectilesFromUser = 57, -- Skill can be supported by Volley
	MirageArcherCanUse = 58, -- Skill can be supported by Mirage Archer
	ProjectileSpiral = 59, -- Excludes Volley from Vaal Fireball and Vaal Spark
	SingleMainProjectile = 60, -- Excludes Volley from Spectral Shield Throw
	MinionsPersistWhenSkillRemoved = 61, -- Excludes Summon Phantasm on Kill from Manifest Dancing Dervish
	ProjectileNumber = 62, -- Allows LMP/GMP on Rain of Arrows and Toxic Rain
	Warcry = 63, -- Warcry
	Instant = 64, -- Instant cast skill
	Brand = 65,
	TargetsDestructibleCorpses = 66, -- Consumes corpses on use
	NonHitChill = 67,
	ChillingArea = 68,
	AppliesCurse = 69,
	CanRapidFire = 70,
	AuraDuration = 71,
	AreaSpell = 72,
	OR = 73,
	AND = 74,
	NOT = 75,
	AppliesMaim = 76,
	CreatesMinion = 77,
	Guard = 78,
	Travel = 79,
	Blink = 80,
	CanHaveBlessing = 81,
	ProjectilesNotFromUser = 82,
	AttackInPlaceIsDefault = 83,
	Nova = 84,
	InstantNoRepeatWhenHeld = 85,
	InstantShiftAttackForLeftMouse = 86,
	AuraNotOnCaster = 87,
	Banner = 88,
	Rain = 89,
	Cooldown = 90,
	ThresholdJewelChaining = 91,
	Slam = 92,
	Stance = 93,
	NonRepeatable = 94, -- Blood and Sand + Flesh and Stone
	UsedByTotem = 95,
	Steel = 96,
	Hex = 97,
	Mark = 98,
	Aegis = 99,
	Orb = 100,
	KillNoDamageModifiers = 101,
	RandomElement = 102, -- means elements cannot repeat
	LateConsumeCooldown = 103,
	Arcane = 104, -- means it is reliant on amount of mana spent
	FixedCastTime = 105,
	RequiresOffHandNotWeapon = 106,
	Link = 107,
	Blessing = 108,
	ZeroReservation = 109,
	DynamicCooldown = 110,
	Microtransaction = 111,
	OwnerCannotUse = 112,
	ProjectilesNumberModifiersNotApplied = 113,
	TotemsAreBallistae = 114,
	SkillGrantedBySupport = 115,
	CrossbowSkill = 116,
	CrossbowAmmoSkill = 117,
	UseGlobalStats = 118,
	ModifiesNextSkill = 119,
	OngoingSkill = 120,
	UsableWhileShapeshifted = 121,
	Meta = 122,
	Bear = 123,
	Wolf = 124,
	Invokable = 125,
	CreatesSkeletonMinion = 126,
	CreatesUndeadMinion = 127,
	CreatesDemonMinion = 128,
	CommandsMinions = 129,
	ReservesManually = 130,
	ConsumesCharges = 131,
	ManualCooldownConsumption = 132,
	SupportedByHourglass = 133,
	ConsumesFullyBrokenArmour = 134,
	SkillConsumesFreeze = 135,
	SkillConsumesIgnite = 136,
	SkillConsumesShock = 137,
	Wall = 138,
	Persistent = 139,
	UsableWhileMoving = 140,
	CanBecomeArrowRain = 141,
	MultipleReservation = 142,
	SupportedByElementalDischarge = 143,
	Limit = 144,
	Singular = 145,
	GeneratesCharges = 146,
	EmpowersOtherSkill = 147,
	PerformsFinalStrike = 148,
	PerfectTiming = 149,
	CanHaveMultipleOngoingSkillInstances = 150,
	Sustained = 151,
	ComboStacking = 152,
	SupportedByComboFinisher = 153,
	Offering = 154,
	Retaliation = 155,
	Shapeshift = 156,
	Invocation = 157,
	Grenade = 158,
	NoDualWield = 159,
	QuarterstaffSkill = 160,
	SupportedByFountains = 161,
	Jumping = 162,
	CannotChain = 163,
	CreatesGroundRune = 164,
	CreatesFissure = 165,
	SummonsAttackTotem = 166,
	NonWeaponAttack = 167,
	CreatesGroundEffect = 168,
	SupportedByComboMastery = 169,
	IceCrystal = 170,
	SkillConsumesPowerChargesOnUse = 171,
	SkillConsumesFrenzyChargesOnUse = 172,
	SkillConsumesEnduranceChargesOnUse = 173,
	SupportedByFerocity = 174,
	SupportedByPotential = 175,
	ProjectileNoCollision = 176,
	SupportedByExcise = 177,
	SupportedByExpanse = 178,
	SupportedByExecrate = 179,
	IsBlasphemy = 180,
	PersistentShowsCastTime = 181,
	GeneratesEnergy = 182,
	GeneratesRemnants = 183,
	CommandableMinion = 184,
	Bow = 185,
	AffectsPresence = 186,
	GainsStages = 187,
	HasSeals = 188,
	SupportedByUnleash = 189,
	SupportedBySalvo = 190,
	Spear = 191,
	GroundTargetedProjectile = 192,
	SupportedByFusillade = 193,
	HasUsageCondition = 194,
	SupportedByMobileAssault = 195,
	RequiresBuckler = 196,
	UsableWhileMounted = 197,
	Companion = 198,
	ConsumesInstillment = 199,
	CanCancelActions = 200,
	SupportedByUnmoving = 201,
	SupportedByCleanse = 202,
	Hazard = 203,
	SupportedByRally = 204,
	SupportedByFlamepierce = 205,
	SupportedByStormchain = 206,
	SupportedByFreezefork = 207,
	Palm = 208,
	CannotSpiritStrike = 209,
	SkillConsumesBleeding = 210,
	SkillConsumesPoison = 211,
	TargetsDestructibleRareCorpses = 212,
	SupportedByAncestralAid = 213,
	MinionsAreUndamagable = 214,
	GeneratesInfusion = 215,
	SkillConsumesParried = 216,
	DetonatesAfterTime = 217,
	NoAttackOrCastTime = 218,
	CreatesCompanion = 219,
	CannotTerrainChain = 220,
	SupportedByTumult = 221,
	RequiresCharges = 222,
	CannotConsumeCharges = 223,
}

GlobalCache = { 
	cachedData = { MAIN = {}, CALCS = {}, CALCULATOR = {}, CACHE = {}, },
}

GlobalGemAssignments = { }