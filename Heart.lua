-- Auto-collect Heart script for Roblox
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

while true do
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name:lower():find("heart") and obj:IsA("BasePart") then
            -- Simulate touch to collect
            firetouchinterest(hrp, obj, 0)
            wait(0.1)
            firetouchinterest(hrp, obj, 1)
        end
    end
    wait(1) -- Wait 1 second before repeating
end
