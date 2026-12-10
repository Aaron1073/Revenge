L = LibStub("AceLocale-3.0"):NewLocale("Revenge", "enUS", true);

L["REVENGE_GREETING"] = "Version|cff9e9eff %s |rloaded!";

-- Config Dialog
L["REVENGE_CONFIG_COLOR_TITLE"] = "|cff9e9eff[Revenge]|r";
L["REVENGE_CONFIG_NOCOLOR_TITLE"] = "[Revenge] ";
L["REVENGE_CONFIG_LABEL"] = "Revenge Information Center";
L["REVENGE_CONFIG_ABOUT"] = "About";
L["REVENGE_CONFIG_MEMUSAGE"] = "Memory Usage";
L["REVENGE_CONFIG_MEMUSAGE_DESC"] = "This will display memory usgae in the chat frame.";
L["REVENGE_CONFIG_TOGGLE"] = "%s now|cff9e9eff %s|r."
L["REVENGE_CONFIG_SETTINGS"] = "Revenge Settings";
L["REVENGE_CONFIG_SETTINGS_DESC"] = "These setting will control how the AddOn will behave.";
L["REVENGE_CONFIG_LOADMSG"] = "Load Message";
L["REVENGE_CONFIG_DEBUGMSG"] = "Debugging";
L["REVENGE_CONFIG_ASK"] = "Auto Add Kill";
L["REVENGE_CONFIG_KILL"] = "Sync on Kill";
L["REVENGE_CONFIG_LOADSYNC"] = "Sync Guild";
L["REVENGE_CONFIG_PLAYSOUND"] = "Play Sound";
L["REVENGE_CONFIG_TOOLTIP"] = "Tooltip Stats";
L["REVENGE_CONFIG_MINIMAP"] = "Minimap Icon";
L["REVENGE_CONFIG_TELLDEATH"] = "Report Deaths";
L["REVENGE_CONFIG_LOADMSG_DESC"] = "This will display a message in the chat frame when the addon is fully loaded.";
L["REVENGE_CONFIG_MEMLINE"] = "is using|cff9e9eff %s kb|r of memory.";
L["REVENGE_CONFIG_SLASH_MENU"] = "Revenge Slash Options";
L["REVENGE_CONFIG_HIDE_MINIMAP"] = "Hide Minimap Button";
L["REVENGE_CONFIG_HIDE_MINIMAP_DESC"] = "This will remove the button from the minimap.";
L["REVENGE_CONFIG_SETTINGS_LABEL"] = "This is where you can change setting for your Revenge List.";
L["REVENGE_CONFIG_LIST"] = "Revenge List";
L["REVENGE_CONFIG_LIST_LABEL"] = "This is where you can manage you revenge list.";
L["REVENGE_CONFIG_ADD_BUTTON"] = "Add";
L["REVENGE_CONFIG_ADD_BUTTON_DESC"] = "Use this button to add people to your revenge list.";
L["REVENGE_CONFIG_REMOVE_BUTTON"] = "Remove";
L["REVENGE_CONFIG_REMOVE_BUTTON_DESC"] = "Use this button to remove people from your revenge list.";
L["REVENGE_CONFIG_NONE"] = "None";
L["REVENGE_CONFIG_OPTION_ASK"] = "Auto Add";
L["REVENGE_CONFIG_OPTION_ASK_DESC"] = "This will auto add people that kill you";
L["REVENGE_CONFIG_OPTION_LOAD_SYNC"] = "Sync Guild";
L["REVENGE_CONFIG_OPTION_LOAD_SYNC_DESC"] = "This will sync you list witht eh guild on load";
L["REVENGE_CONFIG_OPTION_KILL_SYNC"] = "Sync kill";
L["REVENGE_CONFIG_OPTION_KILL_SYNC_DESC"] = "This will sync with the guild per kill";
L["REVENGE_CONFIG_OPTION_PLAYSOUND"] = "Playsound";
L["REVENGE_CONFIG_OPTION_PLAYSOUND_DESC"] = "This will play a sound if the person under the cursor is in your Revenge list";
L["REVENGE_CONFIG_OPTION_TOOLTIP_STATS"] = "Tooltip Stats";
L["REVENGE_CONFIG_OPTION_TOOLTIP_STATS_DESC"] = "This will put stats on the mouse over tooltip for Kill and Revenge Kills";
L["REVENGE_CONFIG_OPTION_TELL_DEATH"] = "Report Ganks";
L["REVENGE_CONFIG_OPTION_TELL_DEATH_DESC"] = "This will post when you get ganked to guild";
L["REVENGE_CONFIG_COLOR_SET"] = "Color Settings";
L["REVENGE_CONFIG_GANK_COLOR"] = "Gank Tooltip Color";
L["REVENGE_CONFIG_KILL_COLOR"] = "Sync Gank Tooltip Color";
L["REVENGE_CONFIG_UNKNOWN_COLOR"] = "Unknown Class Coloe";

-- Config Debug
L["REVENGE_CONFIG_DEBUG"] = "Debug Setting";
L["REVENGE_CONFIG_DEBUG_DESC"] = "You should only use this when you are having errors to see if this addon is causing the problem.";
L["REVENGE_CONFIG_DEBUG_SET"] = "Debug";
L["REVENGE_CONFIG_DEBUG_SET_DESC"] = "This will turn on internal debugging";

-- Slash Commands
L["REVENGE_SLASH_MENU_CONFIG"] = "About Panel";
L["REVENGE_SLASH_MENU_CONFIG_DESC"] = "This will open the AddOn Information panel.";
L["REVENGE_SLASH_MENU_SETTINGS"] = "Settings Panel";
L["REVENGE_SLASH_MENU_SETTINGS_DESC"] = "This will open the Setting panel.";
L["REVENGE_SLASH_MENU_DEBUGING"] = "Revenge List";
L["REVENGE_SLASH_MENU_DEBUGING_DESC"] = "This will open your Revenge List.";
L["REVENGE_SLASH_MENU_ADDTARGET"] = "Add target";
L["REVENGE_SLASH_MENU_ADDTARGET_DESC"] = "This adds targeted player to Revenge List";
L["REVENGE_SLASH_MENU_DELTARGET"] = "Remove target";
L["REVENGE_SLASH_MENU_DELTARGET_DESC"] = "This removes targeted player to Revenge List";
L["REVENGE_SLASH_MENU_TOGGLETARGET"] = "Toggle Target Type";
L["REVENGE_SLASH_MENU_TOGGLETARGET_DESC"] = "This will toggle the target's type from gank to sync";
L["REVENGE_SLASH_MENU_RELOADUI"] = "ReloadsUI";
L["REVENGE_SLASH_MENU_RELOADUI_DESC"] = "This will reload the User Interface";
L["REVENGE_SLASH_MENU_ADDBYNAME"] = "Add Revenge";
L["REVENGE_SLASH_MENU_ADDBYNAME_DESC"] = "This will add a Player by Name from your input.";
L["REVENGE_SLASH_MENU_SHOWLIST"] = "Show Revenge List";
L["REVENGE_SLASH_MENU_SHOWLIST_DESC"] = "This will open or close the Revenge List.";

-- LDB
L["REVENGE_LDB_TITLE"] = "|cff9e9eff[Revenge]|r - %s";
L["REVENGE_LDB_CLICK"] = "|cff9e9effClick|r to toggle the Revenge List.";
L["REVENGE_LDB_RIGHTCLICK"] = "|cff9e9effRight-click|r to open the options menu";

-- Dialog
L["REVENGE_DIALOG_LINE2"] = "Your Revenge list has|cff9e9eff %s |rpeople in it.";

-- Tooltip
L["REVENGE_TOOLTIP_TITLE"] = "|cff9e9effRevenge Stats|r";
L["REVENGE_TOOLTIP_TITLE_UNDERLINE"] = "|cff9e9eff----------------------------------------------------|r";