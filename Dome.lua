local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()

local Window = Library.CreateLib("DOME HUB", "Midnight")
-- Main Menu
local Tab = Window:NewTab("Main")

local Section = Tab:NewSection("Auto Farm Menu")

getgenv().AutoClicking = false

Section:NewButton("Auto Click", "Auto farm Starting/Stopping", function()
    getgenv().AutoClicking = not getgenv().AutoClicking
    if getgenv().AutoClicking then
        print("Auto/Farm/Started ✅")
        spawn(function()
            while getgenv().AutoClicking do
                game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Clicker"):FireServer()
                wait(0.1)
            end
        end)
    else
        print("Auto/Farm/Stopped ❌")
    end
end)

-- Teleport
local Tab = Window:NewTab("Teleport")

local Section = Tab:NewSection("Teleport Menu")

Section:NewDropdown("Teleport", "Teleport to everything", 
{"Gem Shop", "Lobby", "Day Care", "Bank", "Index", "Golden Machine"}, 
function(currentOption)
    print(currentOption)
    
    if currentOption == "Gem Shop" then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-41.2922058, 3.99999976, -307.944519)
    elseif currentOption == "Lobby" then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-88.7468109, 3.99999976, -320.645294, -0.662029564, -1.43028691e-08, 0.749477744, 5.75344963e-08, 1, 6.99052194e-08, -0.749477744, 8.9400146e-08, -0.662029564) -- เปลี่ยนเป็นตำแหน่งจริงของ Option 2
    elseif currentOption == "Day Care" then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-57.1235657, 3.99999976, -636.629333, 0.367313176, -3.3489524e-08, -0.930097342, 5.32336166e-08, 1, -1.49835042e-08, 0.930097342, -4.40088037e-08, 0.367313176) -- เปลี่ยนเป็นตำแหน่งจริงของ Option 3
    elseif currentOption == "Bank" then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-138.28479, 3.99999976, -288.496704, 0.613739312, 5.05069275e-09, -0.78950876, -2.35477526e-09, 1, 4.56673144e-09, 0.78950876, -9.43666811e-10, 0.613739312) -- เปลี่ยนเป็นตำแหน่งจริงของ Option 3
    elseif currentOption == "Index" then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-37.9412346, 4.09693527, -521.039368, 0.467535049, -6.30407015e-08, -0.883974552, 7.36596277e-08, 1, -3.23564144e-08, 0.883974552, -4.99854806e-08, 0.467535049)
    elseif currentOption == "Golden Machine" then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-112.911438, 9.53900528, -651.954163, 0, 0, -1, 0, 1, 0, 1, 0, 0)
    end
end)


-- Misc 
local Tab = Window:NewTab("Misc")

local Section = Tab:NewSection("Misc Menu")

-- Setting
local Tab = Window:NewTab("Setting")

local Section = Tab:NewSection("Setting Menu")

Section:NewKeybind("Keybind Menu", "Keybind to open/close Menu", Enum.KeyCode.Home, function()
	Library:ToggleUI()
end)


