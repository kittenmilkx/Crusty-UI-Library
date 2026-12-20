        end
        local value = self.ConfigData[key]
        if value == nil then
            return default
        end
        return value
    end
    function Window:SetConfigValue(key, value)
        if not self.ConfigData then
            self.ConfigData = {}
        end
        self.ConfigData[key] = value
        if self.AutoSaveEnabled then
            self:SaveConfig()
        end
    end
    function Window:Destroy()
        if screenGui then
            screenGui:Destroy()
        end
    end
    return Window
end
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.LeftShift then
        task.spawn(function()
            task.wait(0.1)
            if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                task.wait(0.05)
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            end
        end)
    end
end)
UserInputService.InputEnded:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.LeftShift then
        task.spawn(function()
            task.wait(0.1)
            if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                UserInputService.MouseIconEnabled = true
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        end)
    end
end)
return CrustyUI
