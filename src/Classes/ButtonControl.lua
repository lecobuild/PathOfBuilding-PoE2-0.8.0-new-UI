-- Path of Building
--
-- Class: Button Control
-- Basic button control.
--
local ButtonClass = newClass("ButtonControl", "Control", "TooltipHost", function(self, anchor, rect, label, onClick, onHover, forceTooltip)
	self.Control(anchor, rect)
	self.TooltipHost()
	self.label = label
	self.onClick = onClick
	self.onHover = onHover
	self.forceTooltip = forceTooltip
end)

function ButtonClass:Click()
	if self:IsShown() and self:IsEnabled() then
		self.onClick()
	end
end

function ButtonClass:SetImage(path)
	if path then
		self.image = NewImageHandle()
		self.image:Load(path)
	else
		self.image = nil
	end
end

function ButtonClass:IsMouseOver()
	if not self:IsShown() then
		return false
	end
	return self:IsMouseInBounds()
end

function ButtonClass:Draw(viewPort, noTooltip)
	local x, y = self:GetPos()
	local width, height = self:GetSize()
	local enabled = self:IsEnabled()
	local mOver = self:IsMouseOver()
	local locked = self:GetProperty("locked")
	local label = self:GetProperty("label")
	
	-- Determine button state for modern UI
	local buttonState = "normal"
	if not enabled then
		buttonState = "disabled"
	elseif self.clicked and mOver then
		buttonState = "active"
	elseif mOver or locked then
		buttonState = "hover"
	end
	
	-- Use modern UI drawing if available, fallback to classic
	if modernUI and modernUI.drawButton then
		-- Draw modern button with rounded corners and shadows (DPI-aware)
		modernUI.drawButton(x, y, width, height, buttonState, nil, 6)
		
		-- Handle special button symbols with modern styling
		local colors = modernUI.buttonStates[buttonState]
		SetDrawColor(colors.text[1], colors.text[2], colors.text[3])
		
		if label == "+" then
			-- Modern plus icon
			local centerX, centerY = x + width/2, y + height/2
			local iconSize = math.min(width, height) * 0.4
			DrawImage(nil, centerX - iconSize/2, centerY - 1, iconSize, 2)
			DrawImage(nil, centerX - 1, centerY - iconSize/2, 2, iconSize)
		elseif label == "-" then
			-- Modern minus icon
			local centerX, centerY = x + width/2, y + height/2
			local iconSize = math.min(width, height) * 0.4
			DrawImage(nil, centerX - iconSize/2, centerY - 1, iconSize, 2)
		elseif label == "x" then
			-- Modern X icon (improved)
			local centerX, centerY = x + width/2, y + height/2
			local iconSize = math.min(width, height) * 0.3
			-- Draw X using rectangles for better appearance
			for i = -1, 1 do
				DrawImageQuad(nil, 
					centerX - iconSize/2 + i, centerY - iconSize/2, 
					centerX + iconSize/2 + i, centerY + iconSize/2,
					centerX + iconSize/2 + i + 2, centerY + iconSize/2,
					centerX - iconSize/2 + i + 2, centerY - iconSize/2)
				DrawImageQuad(nil, 
					centerX + iconSize/2 + i, centerY - iconSize/2, 
					centerX - iconSize/2 + i, centerY + iconSize/2,
					centerX - iconSize/2 + i + 2, centerY + iconSize/2,
					centerX + iconSize/2 + i + 2, centerY - iconSize/2)
			end
		else
			-- Regular text label with improved typography and DPI scaling
			local overSize = self.overSizeText or 0
			local textHeight = height - 4 + overSize * 2
			if modernUI and modernUI.fonts and modernUI.fonts.drawString then
				modernUI.fonts.drawString(x + width / 2, y + (height - textHeight) / 2, "CENTER_X", textHeight, "VAR", label)
			else
				DrawString(x + width / 2, y + (height - textHeight) / 2, "CENTER_X", textHeight, "VAR", label)
			end
		end
		
		-- Handle custom images
		if self.image then
			if enabled then
				SetDrawColor(colors.text[1], colors.text[2], colors.text[3])
			else
				SetDrawColor(colors.text[1] * 0.5, colors.text[2] * 0.5, colors.text[3] * 0.5)
			end
			DrawImage(self.image, x + 4, y + 4, width - 8, height - 8)
		end
	else
		-- Fallback to original drawing method if modernUI not available
		if not enabled then
			SetDrawColor(0.33, 0.33, 0.33)
		elseif mOver or locked then
			SetDrawColor(1, 1, 1)
		else
			SetDrawColor(0.5, 0.5, 0.5)
		end
		DrawImage(nil, x, y, width, height)
		if not enabled then
			SetDrawColor(0, 0, 0)
		elseif self.clicked and mOver then
			SetDrawColor(0.5, 0.5, 0.5)
		elseif mOver or locked then
			SetDrawColor(0.33, 0.33, 0.33)
		else
			SetDrawColor(0, 0, 0)
		end
		DrawImage(nil, x + 1, y + 1, width - 2, height - 2)
		
		-- Original image and text rendering
		if self.image then
			if enabled then
				SetDrawColor(1, 1, 1)
			else
				SetDrawColor(0.33, 0.33, 0.33)
			end
			DrawImage(self.image, x + 2, y + 2, width - 4, height - 4)
			if self.clicked and mOver then
				SetDrawColor(1, 1, 1, 0.5)
				DrawImage(nil, x + 1, y + 1, width - 2, height - 2)
			end
		end
		if enabled then
			SetDrawColor(1, 1, 1)
		else
			SetDrawColor(0.33, 0.33, 0.33)
		end
		
		if label == "+" then
			DrawImage(nil, x + width * 0.2, y + height * 0.45, width * 0.6, height * 0.1)
			DrawImage(nil, x + width * 0.45, y + height * 0.2, width * 0.1, height * 0.6)
		elseif label == "-" then
			DrawImage(nil, x + width * 0.2, y + height * 0.45, width * 0.6, height * 0.1)
		elseif label == "x" then
			DrawImageQuad(nil, x + width * 0.2, y + height * 0.3, x + width * 0.3, y + height * 0.2, x + width * 0.8, y + height * 0.7, x + width * 0.7, y + height * 0.8)
			DrawImageQuad(nil, x + width * 0.7, y + height * 0.2, x + width * 0.8, y + height * 0.3, x + width * 0.3, y + height * 0.8, x + width * 0.2, y + height * 0.7)
		else
			local overSize = self.overSizeText or 0
			DrawString(x + width / 2, y + 2 - overSize, "CENTER_X", height - 4 + overSize * 2, "VAR", label)
		end
	end
	
	-- Tooltip handling (unchanged)
	if mOver then
		if not noTooltip or self.forceTooltip then
			SetDrawLayer(nil, 100)
			self:DrawTooltip(x, y, width, height, viewPort)
			SetDrawLayer(nil, 0)
		end
		if self.onHover ~= nil then
			return self.onHover()
		end
	end
end

function ButtonClass:OnKeyDown(key)
	if not self:IsShown() or not self:IsEnabled() then
		return
	end
	if key == "LEFTBUTTON" then
		self.clicked = true
	elseif self.enterFunc then
		self.enterFunc()
	end
	return self
end

function ButtonClass:OnKeyUp(key)
	if not self:IsShown() or not self:IsEnabled() then
		return
	end
	if key == "LEFTBUTTON" and self.clicked then
		self.clicked = false
		if self:IsMouseOver() then
			return self.onClick()
		end
	end
	self.clicked = false
end
