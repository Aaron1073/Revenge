-------------------------------------------------------------------------------
-- Revenge - r1
--
-- Records when someone ganks you so you may have revenge at a later date
--
-- Send suggestions, comments, and bugs to bug@kanadian.net.
-------------------------------------------------------------------------------

local AddOnName = "Revenge";
local DBName = "RevengeDB";
local Version = C_Addons.GetAddOnMetadata("Revenge", "Version");

-- Create our addon.
Revenge = LibStub("AceAddon-3.0"):NewAddon( AddOnName, "AceConsole-3.0", "AceEvent-3.0" );

local L = LibStub( "AceLocale-3.0" ):GetLocale( AddOnName, true );
local AceGUI = LibStub( "AceGUI-3.0" );
local LDB = LibStub( "LibDataBroker-1.1", true );
local LDBIcon = LDB and LibStub( "LibDBIcon-1.0", true );

rdb = {
     ["cmode"] = "",
     ["rzt"] = "",
     ["mode"] = {
          "Normal",
          "Battleground",
          "Instance",
          "Arena",
          "World PvP",
     },
     ["tdb"] = {

     },
};

-- About AddOn Dialog
optionsAbout = {
     name = "Revenge",
     type = "group",
     args = {
          confgendesc = {
               type = "description",
               name = L["REVENGE_CONFIG_LABEL"],
               cmdHidden = true,
               order = 1,
          },
          confinfodesc = {
               name = L["REVENGE_CONFIG_ABOUT"],
               type = "group", inline = true,
	       order = 2,
               args = {
                    confversiondesc = {
                         order = 1,
                         type = "description",			
                         name = "|cffffd700Version : |cff20ff20"..GetAddOnMetadata("Revenge", "Version"),
                         cmdHidden = true,
                    },
                    confauthordesc = {
                         order = 2,
                         type = "description",
                         name = "|cffffd700Author : |cffff8c00"..GetAddOnMetadata("Revenge", "Author"),
                         cmdHidden = true,
                    },
                    confcatdesc = {
                         order = 3,
                         type = "description",
                         name = "|cffffd700Category : |cffffffff"..GetAddOnMetadata("Revenge", "X-Category"),
                         cmdHidden = true,
                    },
                    confemaildesc = {
                         order = 4,
                         type = "description",
                         name = "|cffffd700Email : |cffffffff"..GetAddOnMetadata("Revenge", "X-Email"),
                         cmdHidden = true,
                    },
                    confwebsitedesc = {
                         order = 5,
                         type = "description",
                         name = "|cffffd700Website : |cffffffff"..GetAddOnMetadata("Revenge", "X-Website"),
                         cmdHidden = true,
                    },
               },
          },
          memusage = {
               type = "execute",
               name = L["REVENGE_CONFIG_MEMUSAGE"],
               desc = L["REVENGE_CONFIG_MEMUSAGE_DESC"],
               func = function()
                    UpdateAddOnMemoryUsage();
                    Revenge:Print( L["REVENGE_CONFIG_MEMLINE"]:format( floor(GetAddOnMemoryUsage(AddOnName)) ) )
               end,
               order = 3,
          },
          loadmsg = {
               type = "toggle",
               width = "full",
               name = L["REVENGE_CONFIG_LOADMSG"],
               desc = L["REVENGE_CONFIG_LOADMSG_DESC"],
               get = function() return Revenge.db.global.settings.showGreeting; end,
               set = function( _, value )
                    Revenge.db.global.settings.showGreeting = value; 
               end,
               order = 4,
          },
     },
}
-- Setting Options Dialog
optionsSettings = {
     name = "Revenge Settings",
     type = "group",
     args = {
          confgendesc = {
               type = "description",
               name = L["REVENGE_CONFIG_SETTINGS_LABEL"],
               cmdHidden = true,
               order = 1,
          },
          confsetdesc = {
               name = L["REVENGE_CONFIG_SETTINGS"],
               type = "group", inline = true,
               order = 2,
               args = {
                    confgendesc = {
                         type = "description",
                         name = L["REVENGE_CONFIG_SETTINGS_DESC"],
                         cmdHidden = true,
                         order = 1,
                    },
                    hidemini = {
                         type = "toggle",
                         name = L["REVENGE_CONFIG_HIDE_MINIMAP"],
                         desc = L["REVENGE_CONFIG_HIDE_MINIMAP_DESC"],
                         get = function() return Revenge.db.global.settings.MinimapIcon.hide; end,
                         set = function( _, value )
                              if ( not value ) then
                                   Revenge:Print( L["REVENGE_CONFIG_TOGGLE"]:format( L["REVENGE_CONFIG_MINIMAP"], "on" ) );
                                   LDBIcon:Show(AddOnName)
                              else
                                   Revenge:Print( L["REVENGE_CONFIG_TOGGLE"]:format( L["REVENGE_CONFIG_MINIMAP"], "off" ) );
                                   LDBIcon:Hide(AddOnName)
                              end
                              Revenge.db.global.settings.MinimapIcon.hide = value; 
                         end,
                    },
                    AskOnKill = {
                         type = "toggle",
                         name = L["REVENGE_CONFIG_OPTION_ASK"],
                         desc = L["REVENGE_CONFIG_OPTION_ASK_DESC"],
                         get = function() return Revenge.db.global.settings.askonkill; end,
                         set = function( _, value )
                              Revenge.db.global.settings.askonkill = value;
                         end,
                    },
                    SyncKill = {
                         type = "toggle",
                         name = L["REVENGE_CONFIG_OPTION_KILL_SYNC"],
                         desc = L["REVENGE_CONFIG_OPTION_KILL_SYNC_DESC"],
                         get = function() return Revenge.db.global.settings.killsync; end,
                         set = function( _, value )
                              Revenge.db.global.settings.killsync = value;
                         end,
                    },
                    TellDeath = {
                         type = "toggle",
			 name = L["REVENGE_CONFIG_OPTION_TELL_DEATH"],
			 desc = L["REVENGE_CONFIG_OPTION_TELL_DEATH_DESC"],
                         get = function() return Revenge.db.global.settings.gtelldeath; end,
                         set = function( _, value )
                              Revenge.db.global.settings.gtelldeath = value;
                         end,
                    },
                    SyncGuild = {
                         type = "toggle",
                         name = L["REVENGE_CONFIG_OPTION_LOAD_SYNC"],
                         desc = L["REVENGE_CONFIG_OPTION_LOAD_SYNC_DESC"],
                         get = function() return Revenge.db.global.settings.guildsync; end,
                         set = function( _, value )
                              Revenge.db.global.settings.guildsync = value;
                         end,
                    },
                    PlaySound = {
                         type = "toggle",
                         name = L["REVENGE_CONFIG_OPTION_PLAYSOUND"],
                         desc = L["REVENGE_CONFIG_OPTION_PLAYSOUND_DESC"],
			 get = function() return Revenge.db.global.settings.tooltip.playsound; end,
			 set = function( _, value )
			      Revenge.db.global.settings.tooltip.playsound = value;
                         end,
		    },
		    TooltipStats = {
                         type = "toggle",
			 name = L["REVENGE_CONFIG_OPTION_TOOLTIP_STATS"],
			 desc = L["REVENGE_CONFIG_OPTION_TOOLTIP_STATS_DESC"],
			 get = function() return Revenge.db.global.settings.tooltip.stats; end,
			 set = function( _, value )
			      Revenge.db.global.settings.tooltip.stats = value;
                         end,
		    },
               },
          },
	  configcolorset = {
	       name = L["REVENGE_CONFIG_COLOR_SET"],
	       type = "group", inline = true,
	       order = 3,
	       args = {
                    configcolor1 = {
		         type = "color",
			 name = L["REVENGE_CONFIG_GANK_COLOR"],
			 get = function( info )
			      local r, g, b, a
			      r = Revenge.db.global.settings.tooltip.gank.red
			      g = Revenge.db.global.settings.tooltip.gank.green
			      b = Revenge.db.global.settings.tooltip.gank.blue
			      a = Revenge.db.global.settings.tooltip.gank.alpha
			      return r, g, b, a;
			 end,
			 set = function( info, red, green, blue, alpha )
			      Revenge.db.global.settings.tooltip.gank.red = red;
			      Revenge.db.global.settings.tooltip.gank.green = green;
			      Revenge.db.global.settings.tooltip.gank.blue = blue;
			      Revenge.db.global.settings.tooltip.gank.alpha = alpha;
                         end,
			 hasAlpha = true,
		    },
                    configcolor2 = {
		         type = "color",
			 name = L["REVENGE_CONFIG_KILL_COLOR"],
			 get = function( info )
			      local r, g, b, a
			      r = Revenge.db.global.settings.tooltip.sync.red
			      g = Revenge.db.global.settings.tooltip.sync.green
			      b = Revenge.db.global.settings.tooltip.sync.blue
			      a = Revenge.db.global.settings.tooltip.sync.alpha
			      return r, g, b, a;
			 end,
			 set = function( info, red, green, blue, alpha )
			      Revenge.db.global.settings.tooltip.sync.red = red;
			      Revenge.db.global.settings.tooltip.sync.green = green;
			      Revenge.db.global.settings.tooltip.sync.blue = blue;
			      Revenge.db.global.settings.tooltip.sync.alpha = alpha;
                         end,
			 hasAlpha = true,
		    },
                    configcolor3 = {
		         type = "color",
			 name = L["REVENGE_CONFIG_UNKNOWN_COLOR"],
			 get = function( info )
			      local r, g, b, a
			      r = Revenge.db.global.settings.tooltip.unknown.red
			      g = Revenge.db.global.settings.tooltip.unknown.green
			      b = Revenge.db.global.settings.tooltip.unknown.blue
			      a = Revenge.db.global.settings.tooltip.unknown.alpha
			      return r, g, b, a;
			 end,
			 set = function( info, red, green, blue, alpha )
			      Revenge.db.global.settings.tooltip.unknown.red = red;
			      Revenge.db.global.settings.tooltip.unknown.green = green;
			      Revenge.db.global.settings.tooltip.unknown.blue = blue;
			      Revenge.db.global.settings.tooltip.unknown.alpha = alpha;
                         end,
			 hasAlpha = true,
		    },
	       },
	  },
     },
}
optionsDebuging = {
     name = "Revenge Debuging",
     type = "group",
     args = {
          confinfodesc = {
               name = L["REVENGE_CONFIG_DEBUG"],
               type = "group", inline = true,
               order = 3,
               args = {
                    confgendesc = {
                         type = "description",
                         name = L["REVENGE_CONFIG_DEBUG_DESC"],
                         cmdHidden = true,
                         order = 1,
                    },
                    optdebug = {
                         type = "toggle",
                         width = "full",
                         name = L["REVENGE_CONFIG_DEBUG_SET"],
                         desc = L["REVENGE_CONFIG_DEBUG_SET_DESC"],
                         get = function() return Revenge.db.global.debug.state; end,
                         set = function( _, value )
                              Revenge.db.global.debug.state = value; 
                         end,
                         order = 4,
                    },
               },
          },
     },
}
optionsList = {
     name = "Revenge Lists",
     type = "group",
     args = {
          confinfodesc = {
               name = L["REVENGE_CONFIG_DEBUG"],
               type = "group", inline = true,
               order = 3,
               args = {
                    confgendesc = {
                         type = "description",
                         name = L["REVENGE_CONFIG_DEBUG_DESC"],
                         cmdHidden = true,
                         order = 1,
                    },
                    optdebug = {
                         type = "toggle",
                         width = "full",
                         name = L["REVENGE_CONFIG_DEBUG_SET"],
                         desc = L["REVENGE_CONFIG_DEBUG_SET_DESC"],
                         get = function() return Revenge.db.global.debug.state; end,
                         set = function( _, value )
                              Revenge.db.global.debug.state = value; 
                         end,
                         order = 4,
                    },
               },
          },
     },
}
-- Slash Options
SlashOptions = {
     name = L["REVENGE_CONFIG_SLASH_MENU"],
     type = "group",
     handler = Revenge,
     args = {
          about = {
               type = "execute",
               name = L["REVENGE_SLASH_MENU_CONFIG"],
               desc = L["REVENGE_SLASH_MENU_CONFIG_DESC"],
               func = function()
                    InterfaceOptionsFrame_OpenToCategory(Revenge.ConfigFrames.main);
               end,
               order = 1,
          },
          settings = {
               type = "execute",
               name = L["REVENGE_SLASH_MENU_SETTINGS"],
               desc = L["REVENGE_SLASH_MENU_SETTINGS_DESC"],
               func = function ()
                    InterfaceOptionsFrame_OpenToCategory(Revenge.ConfigFrames.settings);
               end,
               order = 2,
          },
          list = {
               type = "execute",
               name = L["REVENGE_SLASH_MENU_SHOWLIST"],
               desc = L["REVENGE_SLASH_MENU_SHOWLIST_DESC"],
               func = function()
                    Revenge:ButtonClick( "list" );
               end,
               order = 3,
          },
          add = {
               type = "execute",
               name = L["REVENGE_SLASH_MENU_ADDBYNAME"],
               desc = L["REVENGE_SLASH_MENU_ADDBYNAME_DESC"],
               func = function()
                    StaticPopup_Show("REVENGE_ADD");
               end,
               order = 3,
          },
	  debuging = {
               type = "execute",
               name = L["REVENGE_SLASH_MENU_DEBUGING"],
               desc = L["REVENGE_SLASH_MENU_DEBUGING_DESC"],
               func = function()
                    InterfaceOptionsFrame_OpenToCategory(Revenge.ConfigFrames.debuging);
               end,
               order = 4,
	  },
	  addtarget = {
	       type = "execute",
	       name = L["REVENGE_SLASH_MENU_ADDTARGET"],
	       desc = L["REVENGE_SLASH_MENU_ADDTARGET_DESC"],
	       func = function() Revenge:AddTarget() end,
	       order = 5,
	  },
	  deltarget = {
	       type = "execute",
	       name = L["REVENGE_SLASH_MENU_DELTARGET"],
	       desc = L["REVENGE_SLASH_MENU_DELTARGET_DESC"],
	       func = function() Revenge:DelTarget() end,
	       order = 6,
	  },
	  toggletype = {
               type = "execute",
	       name = L["REVENGE_SLASH_MENU_TOGGLETARGET"],
	       desc = L["REVENGE_SLASH_MENU_TOGGLETARGET_DESC"],
	       func = function() Revenge:ToggleTarget() end,
	       order = 7,
          },
          reimport = {
               type = "execute",
               name = "Reimport",
               desc = "This will wipe and import the db",
               func = function() Revenge:RePopData(); end,
               order = 8,
          },
	  reload = {
               type = "execute",
	       name = L["REVENGE_SLASH_MENU_RELOADUI"],
	       name = L["REVENGE_SLASH_MENU_RELOADUI_DESC"],
	       func = function() ReloadUI(); end,
	       order = 9,
          },
     },
}
-- Slash Command
SlashCmds = {
     "rlm",
}
-- Defaults
Defaults = {
     global = {
          dialogtext = {
               line1 = "",
               line2 = "",
               line3 = "",
          },
	  import = {
	  },
          settings = {
               showGreeting = true,
               system = true,
               init = nil,
               askonkill = false,
               sync = true,
               killsync = false,
	       zone = "",
               tooltip = {
                    playsound = false,
		    classcb = false,
		    stats = false,
		    style = 1,
                    gank = {
                         red = 0.4313725490196079,
                         blue = 0.0196078431372549,
                         green = 0.00392156862745098,
			 alpha = 1,
		    },
                    sync = {
                         red = 0.4313725490196079,
                         blue = 0.0196078431372549,
                         green = 0.00392156862745098,
			 alpha = 0.5,
		    },
                    unknown = {
                         red = 0.3843137254901961,
                         blue = 0.3843137254901961,
                         green = 0.3843137254901961,
			 alpha = 1,
                    },
               },
               FuBar = {
                    HideMinimapButton = true,
                    AttachMinimap = false,
               },
               MinimapIcon = {
                    hide = false,
                    minimapPos = 220,
                    radius = 90,
               },
	  },
          debug = {
	       state = false,
          },
          temp = {
          },
     },
     factionrealm = {};
}

--[[ Revenge List Viewer ]]--
-- ===================
function Revenge:MakeFrame()
     -- Create a container frame
     f = AceGUI:Create( "Frame" );
     RevengeFrame = f.frame;
     f:SetTitle( L["REVENGE_LDB_TITLE"]:format( Version ) );
     f:SetStatusText( L["REVENGE_CONFIG_COLOR_TITLE"].." "..L["REVENGE_CONFIG_MEMLINE"]:format( floor( GetAddOnMemoryUsage( AddOnName ) ) ) );
     f:SetWidth( 450 );
     f:SetHeight( 560 );
     RevengeFrame:SetBackdrop( {
          bgFile = "Interface\\Tooltips\\ChatBubble-Background",
          edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
          tile = true, tileSize = 16, edgeSize = 16,
          insets = { left = 3, right = 3, top = 5, bottom = 3 },
     } );
     f.sizer_se:Hide();
     f.sizer_e:Hide();
     f.sizer_s:Hide();
     f:SetLayout( "Flow" );

     grp1 = AceGUI:Create( "InlineGroup" );
     grp1:SetTitle( "Zone Info" );
     grp1:SetWidth( 440 );
     grp1:SetLayout( "List" );

     f:AddChild(grp1);

     lab1 = AceGUI:Create( "Label" );
     lab1:SetText( Revenge.db.global.dialogtext.line1 );
     lab1:SetFont( "Fonts\\FRIZQT__.TTF", 12 );
     lab1:SetWidth( 400 );
     grp1:AddChild( lab1 );

     lab2 = AceGUI:Create( "Label" );
     lab2:SetText( Revenge.db.global.dialogtext.line2 );
     lab2:SetFont( "Fonts\\FRIZQT__.TTF", 12 );
     lab2:SetWidth( 400 );
     grp1:AddChild( lab2 );

     lab3 = AceGUI:Create( "Label" );
     lab3:SetText( Revenge.db.global.dialogtext.line3 );
     lab3:SetFont( "Fonts\\FRIZQT__.TTF", 12 );
     lab3:SetWidth( 400 );
     grp1:AddChild( lab3 );

     local cColor = function( class )
          Revenge:Debug( ( "color = %s" ):format( string.upper( class ) ) );
          if ( class ~= "UNKNOWN" ) then
               return RAID_CLASS_COLORS[ string.upper( class ) ];
          end
     end
     local cols = {
          {
               ["name"] = "Class",
               ["width"] = 32,
               ["height"] = 32,
               ["align"] = "CENTER",
               --[[["DoCellUpdate"] = function(rowFrame, cellFrame, data, cols, row, realrow, column, fShow, self, ...)
                    if ( fShow ) then
print( ( "Class = %s" ):format( data[realrow][column] ) );
			 --local cellFrameIcon = data[realrow][column];
                         --cellFrame:SetTexture( "Interface\GLUES\CHARACTERCREATE\UI-CHARACTERCREATE-CLASSES", data.Class )
                    end
               end,]]--
          }, -- [1]
          {
               ["name"] = "Name", 
               ["width"] = 135,
               ["align"] = "CENTER",
               --[["color"] = cColor,
               ["colorargs"] = function(data, cols, realrow, column, table)
	       print( data.Class )
                    return { data.Class, }
               end,]]--
          }, -- [2]
          { ["name"] = "Deaths", ["width"] = 105, ["align"] = "CENTER", }, -- [3]
          { ["name"] = " Revenge Kills", ["width"] = 105, ["align"] = "CENTER", }, -- [4]
     };

     local ScrollingTable = LibStub( "ScrollingTable" );
     st = ScrollingTable:CreateST( cols, 8, 35, nil, RevengeFrame );
     st:RegisterEvents({
          ["OnClick"] = function ( rowFrame, cellFrame, data, cols, row, realrow, column, stable, ... )
	       Revenge:Debug( "OnClick" );
	       if ( column == 1 ) then
                    local celldata = data[realrow][2];
                    Revenge:Debug( ( "removeing table index [%s][%s]" ):format( c, celldata ) )
		    if ( table.getn(Revenge.db.factionrealm) == 1 ) then
                         Revenge.db.factionrealm = {};
		    else
                         Revenge.db.factionrealm[celldata] = nil;
		    end
	       end
          end,
          });
     local tData = Revenge:UpdateData();
     st:SetData( tData, true );
     st.frame:SetPoint( "TOP", RevengeFrame, "CENTER", 0, 75 );
     st.frame:SetPoint( "LEFT", RevengeFrame, "LEFT", 20, 0 );
     st:EnableSelection( true );

     grp3 = AceGUI:Create( "InlineGroup" );
     grp3:SetTitle( "Actions" );
     grp3:SetWidth( 440 );
     grp3:SetPoint( "LEFT", RevengeFrame, "LEFT", 20, 0 );
     grp3:SetLayout( "Flow" );
     f:AddChild( grp3 );

     btn1 = AceGUI:Create( "Button" );
     btn1:SetWidth( 95 );
     btn1:SetText( "Add" );
     btn1:SetPoint( "TOP", RevengeFrame, "CENTER", 0, 10 );
    -- bnt1:SetPoint( "LEFT", RevengeFrame, "LEFT", 20, 0 );
     btn1:SetCallback( "OnClick", function() StaticPopup_Show( "REVENGE_ADD" ); end );
     grp3:AddChild(btn1);

     btn2 = AceGUI:Create( "Button" );
     btn2:SetWidth( 95 );
     btn2:SetText( "Sync List" );
     btn2:SetCallback( "OnClick", function() Revenge:Sync(); end );
     grp3:AddChild( btn2 );

     if ( not Revenge.db.global.import[importversion] ) then
          btn2 = AceGUI:Create( "Button" );
          btn2:SetWidth( 95 );
          btn2:SetText( "Import List" );
          btn2:SetCallback( "OnClick", function() Revenge:ImportData(); end );
          grp3:AddChild(btn2);
     end

     RevengeFrame:Hide();
end --[[]]--

-- Static Popup Dialogs
-- ====================

StaticPopupDialogs["REVENGE_ADD"] = {
     text = "Enter Name of player to add to the Revenge List:",
     button1 = ACCEPT,
     button2 = CANCEL,
     hasEditBox = 1,
     maxLetters = 12,
     OnAccept = function()
          local editBox = getglobal[ ( "%s EditBox" ):format( self:GetParent():GetName() ) ];
          Revenge:Add( editBox:GetText(), "Normal" );
     end,
     OnShow = function( self )
          _G[ ( "%sEditBox" ):fomrat( self:GetName() ) ]:SetFocus();
     end,
     OnHide = function( self )
          --[[ if ( ChatFrameEditBox:IsVisible() ) then
               ChatFrameEditBox:SetFocus();
          end ]]--
          _G[ ( "%sEditBox" ):format( self:GetName() ) ]:SetText("");
     end,
     EditBoxOnEnterPressed = function( self )
          local editBox = _G[( "%sEditBox" ):format( self:GetParent():GetName() ) ];
          Revenge:Add( editBox:GetText(), "Normal" );
          self:GetParent():Hide();
     end,
     EditBoxOnEscapePressed = function( self )
          self:GetParent():Hide();
     end,
     timeout = 0,
     excluive = 1,
     whileDead = 1,
     hideOnEscape = 1
};

StaticPopupDialogs["REVENGE_KILLED"] = {
     text = "Add %s to your Revenge List?",
     button1 = "Yes",
     button2 = "No",
     -- sound = "igPlayerInvite",
     OnAccept = function()
          Revenge:Add( RevengeTmp, "Normal" );
     end,
     timeout = 0,
     whileDead = 1,
     hideOnEscape = 1
};

function Revenge:UpdateData()
     local tData = {};
     for i = 1, #tData, 1 do
     end
     return tData;
end

-- Revenge:Initialize()
-- ====================

function Revenge:OnInitialize()
     -- Set up our database
     self.db = LibStub( "AceDB-3.0" ):New( DBName, Defaults, "Default" );

     -- Set up our config options.
     local RevengeConf     = LibStub( "AceConfig-3.0" );
     local RevengeReg      = LibStub( "AceConfigRegistry-3.0" );
     local RevengeDiag     = LibStub( "AceConfigDialog-3.0" );

     RevengeConf:RegisterOptionsTable( AddOnName, SlashOptions, SlashCmds );

     RevengeReg:RegisterOptionsTable( ( "%s Options" ):format( AddOnName ), optionsAbout );
     RevengeReg:RegisterOptionsTable( ( "%s Settings" ):format( AddOnName ), optionsSettings );
     RevengeReg:RegisterOptionsTable( ( "%s Debuging" ):format( AddOnName ), optionsDebuging );
     RevengeReg:RegisterOptionsTable( ( "%s List" ):format( AddOnName ), optionsList );

     self.ConfigFrames = {
          main         = RevengeDiag:AddToBlizOptions( ( "%s Options" ):format( AddOnName ), AddOnName ),
          settings     = RevengeDiag:AddToBlizOptions( ( "%s Settings" ):format( AddOnName ), "Settings", AddOnName ),
	  debuging     = RevengeDiag:AddToBlizOptions( ( "%s Debuging" ):format( AddOnName ), "Debuging", AddOnName ),
	  list         = RevengeDiag:AddToBlizOptions( ( "%s List" ):format( AddOnName ), "List", AddOnName ),
     };

     self:RegisterEvent( "UPDATE_MOUSEOVER_UNIT" );
     self:RegisterEvent( "PLAYER_DEAD" );
     self:RegisterEvent( "ZONE_CHANGED" );
     self:RegisterEvent( "ZONE_CHANGED_NEW_AREA" );
     self:RegisterEvent( "CHAT_MSG_ADDON" );
     self:RegisterEvent( "PLAYER_LOGIN" );
     self:RegisterEvent( "COMBAT_LOG_EVENT" );

     if ( Revenge.db.global.settings.showGreeting ) then
          Revenge:Print( L["REVENGE_GREETING"]:format( Version ) );
     end
     Revenge:ZoneCheck();
end

-- EVENT HANDLING
--

-- Revenge:PLAYER_LOGIN()
-- ======================
function Revenge:PLAYER_LOGIN()
     -- LDB launcher
     if ( LDB ) then
          RevengeLauncher = LDB:NewDataObject("Revenge", {
               type = "launcher",
               icon = "Interface\\PVPFrame\\PVP-ArenaPoints-Icon",
               OnClick = function( clickedframe, button )
                    if ( button == "RightButton" ) then Revenge:ButtonClick( "config" ) else Revenge:ButtonClick( "list" ) end
               end,
               OnTooltipShow = function( tt )
                    tt:AddLine( L["REVENGE_LDB_TITLE"]:format( Version ) );
                    tt:AddLine( L["REVENGE_LDB_CLICK"] );
                    tt:AddLine( L["REVENGE_LDB_RIGHTCLICK"] );
               end,
          })
          if ( LDBIcon and not IsAddOnLoaded( "Broker2FuBar" ) and not IsAddOnLoaded( "FuBar") ) then
               LDBIcon:Register( "Revenge", RevengeLauncher, Revenge.db.global.settings.MinimapIcon );
          end
     end
     Revenge:MakeFrame();
end

-- Revenge:UPDATE_MOUSTOVER_UNIT()
-- ===============================
function Revenge:UPDATE_MOUSEOVER_UNIT()
     --[[and UnitIsEnemy("mouseover", "player")]]--
     if ( not UnitExists( "mouseover" ) ) then return; end
     local r, g, b, a, br, bg, bb, ba, cc, player, class, tooltip, playerDB
     tooltip = Revenge.db.global.settings.tooltip;
     player = UnitName( "mouseover" );
     class = select( 2, UnitClass( "mouseover" ) );
     cc = RAID_CLASS_COLORS[class];
     br = cc.r;
     bg = cc.g;
     bb = cc.b;
     ba = 1;
     if ( UnitIsPlayer( "mouseover" ) ) then
          if ( tooltip.style == 1 ) then
               GameTooltipTextLeft1:SetTextColor( br, bg, bb );
               GameTooltip:SetBackdropBorderColor( br, bg, bb, ba );
	  elseif ( tooltip.style == 2 ) then
               GameTooltipTextLeft1:SetTextColor( 1, 1, 1, 1 );
               GameTooltip:SetBackdropColor( br, bg, bb, 1);
	  end
          if ( Revenge.db.factionrealm[player] ) then
               playerDB = Revenge.db.factionrealm[player];
               if ( playerDB["Class"] == "UNKNOWN" ) then 
                    Revenge.db.factionrealm[player]["Class"] = class;
                    playerDB["Class"] = class;
               end
               if ( playerDB["Type"] == 1 ) then
                    r = tooltip.gank.red;
                    g = tooltip.gank.green;
                    b = tooltip.gank.blue;
                    a = tooltip.gank.alpha;
               elseif ( playerDB["Type"] == 2 ) then
                    r = tooltip.sync.red;
                    g = tooltip.sync.green;
                    b = tooltip.sync.blue;
                    a = tooltip.sync.alpha;
               end
               GameTooltip:SetBackdropColor( r, g, b, a );
               if ( tooltip.playsound and UnitName("target") ~= player ) then PlaySoundFile( "Sound\\Creature\\MillhouseManastorm\\TEMPEST_Millhouse_Slay01.wav" ); end
               if ( tooltip.stats ) then
                    GameTooltip:AddLine( L["REVENGE_TOOLTIP_TITLE"] );
                    GameTooltip:AddLine( L["REVENGE_TOOLTIP_TITLE_UNDERLINE"] )
                    GameTooltip:AddDoubleLine( "|cff9e9effKills :|r", "|cffffffff"..Revenge.db.factionrealm[player]["Kills"].."|r" )
                    GameTooltip:AddDoubleLine( "|cff9e9effRevenge Kills :|r", "|cffffffff"..Revenge.db.factionrealm[player]["Revenges"].."|r" )
               end
          end
     elseif ( not UnitIsPlayer( "mouseover" ) and cc ) then
          if ( tooltip.style == 1 ) then
               GameTooltipTextLeft1:SetTextColor( br, bg, bb );
               GameTooltip:SetBackdropBorderColor( br, bg, bb, ba );
	  elseif ( tooltip.style == 2 ) then
               GameTooltipTextLeft1:SetTextColor( 1, 1, 1, 1 );
               GameTooltip:SetBackdropColor( br, bg, bb, 1 );
	  end
     end
     GameTooltip:Show();
end

-- Revenge:Lang( faction )
-- =======================
function Revenge:Lang( faction )
	if ( faction == "Horde" ) then return "ORCISH";
	elseif ( faction == "Aliance" ) then return "COMMON"; end
end

-- Revenge:MakeSafe( str )
-- ================================
function Revenge:MakeSafe( str )
     if ( str == true ) then
          str = "true";
     elseif ( str == false ) then
          str = "false";
     elseif ( str == nil ) then
          str = "nil";
     end
     return str;
end

-- Revenge:COMBAT_LOG_EVENT_UNFILTERED( event, ... )
-- ================================
function Revenge:COMBAT_LOG_EVENT_UNFILTERED( event, ... )
     local timestamp, subevent, hideCaster, sourceGUID, sourceName, sourceFlags, sourceFlags2, destGUID, destName, destFlags, destFlags2 = ...
     -- local _, timestamp, event, srcGUID, srcUnitName, srcFlags, destGUID, destUnitName, destFlags = ...
     -- local npcID = tonumber( string.sub( destGUID, -12, -7), 16 );

     Revenge:Debug( ( "\n\n\nCurrent Event = %s" ):format( subevent ) );
     Revenge.db.global.temp[timestamp] = {};
     Revenge.db.global.temp[timestamp][subevent] = {};
     local count = select( "#", ... );
     local iEvent = {};
     for i = 1, count, 1 do
          if ( select( i, ... ) ) then 
               Revenge:Debug( ( "arg %s - %s"):format( i , Revenge:MakeSafe( select( i, ... ) ) ) )
	       local arg = select( i, ... );
	       tinsert( iEvent, arg )
          end
     end
     tinsert( Revenge.db.global.temp[timestamp][event], iEvent )
end

-- Revenge:PLAYER_DEAD()
-- =====================
function Revenge:PLAYER_DEAD()
     Revenge:Debug( ( "%s has died" ):format( UnitName( "player" ) ) );
     --[[
     searchLog = true;
     local t = CombatLogGetNumEntries();
     local i = 0;
     if ( t > 0 and Revenge.db.global.settings.zone == "Normal" ) then
          while ( searchLog and t + i > 0 and i > -500 ) do
               i = i - 1;
               CombatLogSetCurrentEntry(i);
               timestamp, event, srcGUID, srcName, srcFlags, dstGUID, dstName, dstFlag = CombatLogGetCurrentEntry();
               if ( srcFlags == 0x0548 and dstGUID == UnitGUID("player") ) then
                    if ( string.find( event, "DAMAGE" ) or string.find( event, "DRAIN" ) or string.find( event, "LEECH" ) ) then
		         Revenge:Debug("Adding - "..srcName)
                         Revenge:Add(srcName, "Normal");
                    end
		    searchLog = false;
               end
          end
     end
     --]]
end

-- Revenge:ZONE_CHANGED()
-- ======================
function Revenge:ZONE_CHANGED() Revenge:ZoneCheck(); end

-- Revenge:ZONE_CHANGED_NEW_AREA()
-- ===============================
function Revenge:ZONE_CHANGED_NEW_AREA() Revenge:ZoneCheck(); end

-- Revenge:ZoneCheck()
-- ===================
function Revenge:ZoneCheck()
     local zone
     local dcheck, dtype = IsInInstance()
     rdb["cmode"] = Revenge.db.global.settings.zone; 
     rdb["rzt"] = GetRealZoneText();
     rdb["mode"] = {
          "Normal",
	  "Battleground",
	  "Instance / Raid",
	  "Arena",
	  "World PvP",
     }
     rdb["wpvp"] = {
          ["Wintergrasp"] = true,
          ["Tol Barad"] = true,
     }
     if ( rdb["wpvp"][rdb["rzt"]] ) then zone = rdb.mode[5]; -- World PvP
     elseif ( dtype == "arena" ) then zone = rdb.mode[4]; -- Arena
     elseif ( dtype == "party" or dtype == "raid" ) then zone = rdb.mode[3]; -- Instance
     elseif ( dtype == "pvp" ) then zone = rdb.mode[2]; -- Battleground
     else zone = rdb.mode[1]; -- Normal 
     end
     Revenge.db.global.dialogtext["line3"] = ( "Mode : |cff9e9eff%s|r" ):format( zone );
     Revenge:Debug( ( "%s <=> %s" ):format( zone, rdb["cmode"]  ) )
     Revenge.db.global.settings.zone = zone;
     if ( Revenge.db.global.settings.zone ~= rdb["cmode"] ) then Revenge:Print( Revenge.db.global.dialogtext.line3 ) end;
end

-- Revenge:CHAT_MSG_ADDON()
-- ========================
function Revenge:CHAT_MSG_ADDON()
     if ( arg1 == "Revenge" ) then
	  Revenge:Debug( ( "arg1 = %s arg2 = %s arg3 = %s arg4 = %s" ):format( arg1, arg2, arg3, arg4 ) );
     end
end

-- FUNCTION HANDELING
--
-- Revenge:Add( name, type )
-- =========================
function Revenge:Add( name, type )
     Revenge:Debug( ( "---> %s" ):format( name ) );
     local ti = {};
     -- Adding from my own death
     if ( Revenge.db.global.settings.gtelldeath ) then
          local zone = GetRealZoneText();
          local szone = GetSubZoneText();
          local NewMsg
          if ( string.len(szone) > 0 ) then
               NewMsg = L["REVENGE_CONFIG_NOCOLOR_TITLE"]..name.." has ganked me in "..szone.." of "..zone..".";
          else
               NewMsg = L["REVENGE_CONFIG_NOCOLOR_TITLE"]..name.." has ganked me in "..zone..".";
          end
          local lang = Revenge:Lang( UnitFactionGroup("player") )
          SendChatMessage( NewMsg, "GUILD", lang, "GUILD");
     end
     if ( type == "Normal" ) then
          if ( not Revenge.db.factionrealm[name] ) then
               Revenge.db.factionrealm[name] = {};
               Revenge.db.factionrealm[name]["Class"] = "UNKNOWN";
               Revenge.db.factionrealm[name]["Kills"] = 1;
               Revenge.db.factionrealm[name]["Revenges"] = 0;
               Revenge.db.factionrealm[name]["Type"] = 1;
	       Revenge:Print( ( "%s added to revenge list." ):format( name ) );
          else
               local kills = Revenge.db.factionrealm[name]["Kills"];
	       local cc = RAID_CLASS_COLORS[Revenge.db.factionrealm[name]["Class"]].colorStr
	       Revenge.db.factionrealm[name]["Kills"] = ( kills + 1 );
               Revenge:Print( ( "[|c%s%s|r] %s has been updated on your Revenge List" ):format( cc, Class, name ) )
          end
          if ( Revenge.db.profile.killsync ) then Revenge:GuildSend( "Revenge", name ); end
     elseif ( type == "Sync" ) then
          if ( ( not Revenge.db.factionrealm[name] ) ) then
               Revenge.db.factionrealm[name] = {};
               Revenge.db.factionrealm[name]["Kills"] = 1;
               Revenge.db.factionrealm[name]["Revenges"] = 0;
               Revenge.db.factionrealm[name]["Type"] = 2;
               Revenge:Print( ( "%s Added to Revenge List, Received from: %s" ):format( name, source ) );
          end
     end
end

-- Revenge:AddTarget()
-- ===================

function Revenge:AddTarget()
     if ( UnitIsPlayer( "target" ) ) then
          local n, c
          n = UnitName( "target" );
          c = UnitClass( "target" );
	  -- c = "UNKNOWN";
          if ( not Revenge.db.factionrealm[n] ) then Revenge.db.factionrealm[n] = {} end
          Revenge.db.factionrealm[n]["Class"] = c;
          Revenge.db.factionrealm[n]["Kills"] = 1;
          Revenge.db.factionrealm[n]["Revenges"] = 0;
          Revenge.db.factionrealm[n]["Type"] = 1;
     end
     if ( RevengeListFrame:IsVisible() ) then Revenge:UpdateView() end
end

-- Revenge:DelTarget()
-- ===================

function Revenge:DelTarget()
     if ( UnitIsPlayer( "target" ) ) then
          local n, c
          n = UnitName( "target" );
          Revenge.db.factionrealm[n] = nil;
     end
     if ( RevengeListFrame:IsVisible() ) then Revenge:UpdateView() end
end

-- Revenge:ToggleTarget()
-- ======================
function Revenge:ToggleTarget()
     if ( UnitIsPlayer( "target" ) ) then
          local n, t
	  n = UnitName( "target" );
          t = Revenge.db.factionrealm[n]["Type"];
	  if ( t == 2 ) then t = 1;
	  elseif ( t == 1 ) then t = 2; end
	  Revenge.db.factionrealm[n]["Type"] = t;
	  Revenge:Debug( ( "Target type now = %s" ):format( t ) );
     end
end

-- Revenge:Sync()
-- ==============

function Revenge:Sync()
     for gname, name in pairs(Revenge.db.factionrealm) do
          if ( Revenge.db.factionrealm[gname] ) then Revenge:GuildSend( "Revenge", gname ); end
     end
end

-- Revenge:GuildSend( tag, msg )
-- ====================

function Revenge:GuildSend( tag, msg )
     if ( IsInGuild() ) then 
          Revenge:Debug( ( "tag = %s msg = %s GUILD" ):format( tag, msg ) )
          --SendAddonMessage( tag, msg, "GUILD" ); 
     end
end

-- Revenge:Remove()
-- ================

function Revenge:Remove()
     if ( Revenge.db.factionrealm[name] ) then Revenge.db.factionrealm[name] = nil; end
     Revenge:Print( ( " removed from your Revenge List" ):format( name ) );
     if ( RevengeListFrame:IsVisible() ) then Revenge:UpdateView() end
end

-- Revenge:Debug( msg )
-- ====================

function Revenge:Debug( msg )
     if ( Revenge.db.global.debug.state ) then
          DEFAULT_CHAT_FRAME:AddMessage( ( "|cffe900e9[Revenge Debug]|r %s" ):format( msg ) );
     end
end

-- Revenge:Print( msg )
-- ====================

function Revenge:Print( msg )
     DEFAULT_CHAT_FRAME:AddMessage( ( "|cff9e9eff[Revenge]|r %s" ):format( msg ) );
end

-- Revenge:Toggle()
-- ================

function Revenge:Toggle()
     if ( not value ) then
          Revenge:Print( L["REVENGE_CONFIG_TOGGLE"]:format( L["REVENGE_CONFIG_MINIMAP"], "on" ) );
          LDBIcon:Show(AddOnName)
     else
          Revenge:Print( L["REVENGE_CONFIG_TOGGLE"]:format( L["REVENGE_CONFIG_MINIMAP"], "off" ) );
          LDBIcon:Hide(AddOnName)
     end
     Revenge.db.global.settings.MinimapIcon.hide = value; 
end

-- Revenge:ButtonClick( action )
-- =============================

function Revenge:ButtonClick( action )
     if ( action == "config" ) then
          InterfaceOptionsFrame_OpenToCategory(Revenge.ConfigFrames.settings);
     elseif ( action == "list" ) then
          if ( not RevengeListFrame:IsVisible() ) then
	       Revenge:Debug( "Showing RevengeFrame" );
               RevengeFrame:Show();
	  else
               Revenge:Debug("Hideing RevengeFrame");
               RevengeFrame:Hide();
	  end
     end
end

-- Revenge:UpdateView()
-- ====================

function Revenge:UpdateView()
     local toinsert
     local names = {}
     local i = 0;
     for index, value in pairs( Revenge.db.factionrealm ) do
          --if ( value["Type"] == 1 ) then
               table.insert( names, index );
               i = i + 1;
          -- else 
          --     if ( value["Type"] == 2 ) then
          --          table.insert( names, ( "[Guild] - %s" ):format( index ) )
          --          i = i + 1;
          --     end
          -- end
     end

     if ( Revenge.db.global.debug.state ) then
          Revenge.db.global.temp = {}
	  Revenge.db.global.temp = names;
     end

     table.sort( names );

     local numNames = i;
     local nameText;
     local name;
     local nameButton;
     if ( numNames > 0 ) then
          if ( RevengeListFrame.selectedName == 0 ) then
               RevengeListFrame.selectedName = 1;
          end
          --RevengeListRemovePlayerButton:Enable();
     else
          --RevengeListRemovePlayerButton:Disable();
     end

     RevengeListTitleText:SetText( L["REVENGE_LDB_TITLE"]:format( Version ) );
     RevengeListTopText1:SetText( ( "Server : |cff9e9eff%s|r" ):format( GetRealmName() ) );
     RevengeListTopText2:SetText( L["REVENGE_DIALOG_LINE2"]:format( numNames ) );
     RevengeListTopText3:SetText( Revenge.db.global.dialogtext.line3 );

     local nameOffset = FauxScrollFrame_GetOffset( RevengeListNameScrollFrame );
     local nameIndex;
     local nameBtnInfo;
     local nameCurrent;
     for i=1, 20, 1 do
          nameIndex = i + nameOffset;
	  nameCurrent = names[nameIndex];
          Revenge:Debug( ( "Name = %s" ):format( nameCurrent ) );
	  --if ( string.find( nameCurrent, "[Guild]" ) ) then
	  --     Revenge:Debug( "Changing name for guild syncs" );
	  --     nameCurrent = string.sub( nameCurrent, 10 );
          --end
--          if ( nameCurrent ) then
          nameBtnInfo = Revenge.db.factionrealm[nameCurrent]
          nameText = _G[ ( "RevengeListNameButton%sButtonTextName" ):format( i ) ];
          nameText:SetText( nameCurrent );
          if ( nameBtnInfo["Class"] == "UNKNOWN" ) then
               Revenge:Debug( ( "Class = %s / %s" ):format( nameCurrent, nameBtnInfo["Class"] ) );
               local r, g, b;
               r = Revenge.db.global.settings.tooltip.unknown.red;
               g = Revenge.db.global.settings.tooltip.unknown.green;
               b = Revenge.db.global.settings.tooltip.unknown.blue;
               nameText:SetTextColor( r, g, b, 1 );
          else
	       local r, g, b, ctab;
	       ctab = RAID_CLASS_COLORS[nameBtnInfo["Class"]]
	       r = ctab["r"];
	       g = ctab["g"];
	       b = ctab["b"];
               --Revenge:Debug("Name = "..names[nameIndex].." Class = "..nameBtnInfo["Class"].."["..r.."/"..g.."/"..b.."]")
               nameText:SetTextColor( r, g, b, 1 )
          end
          nameButton = _G[ ( "RevengeListNameButton%s" ):format( i ) ];
          nameButton:SetID(nameIndex);
          -- Update the highlight
          if ( nameIndex == RevengeListFrame.selectedName ) then
               nameButton:LockHighlight();
          else
               nameButton:UnlockHighlight();
          end
          if ( nameIndex > numNames ) then
               nameButton:Hide();
          else
               nameButton:Show();
          end
--	  end
     end

     -- ScrollFrame stuff
     FauxScrollFrame_Update(RevengeListNameScrollFrame, numNames, 20, 16 );
     --GankList_ApplySettings();
end

-- Revenge:ButtonOnClick()
-- =======================
function Revenge:ButtonOnClick(button)
     if ( IsShiftKeyDown() and ChatFrameEditBox:IsVisible() ) then
          local ButtonTextName = getglobal(this:GetName().."ButtonTextName");
          local name = ButtonTextName:GetText();
          local text = ChatFrameEditBox:GetText();
               ChatFrameEditBox:SetText(text..name);
     end
     RevengeListFrame.selectedName = this:GetID();
     Revenge:UpdateView();
end

-- Revenge:Importdata()
-- ====================

function Revenge:ImportData()
     if ( not Revenge.db.global.import[importversion] ) then
          for name, value in pairs(importdata) do
               if ( not Revenge.db.factionrealm[name] ) then 
                    Revenge.db.factionrealm[name] = {};
                    Revenge.db.factionrealm[name]["Class"] = value["Class"];
                    Revenge.db.factionrealm[name]["Kills"] = value["Kills"];
                    Revenge.db.factionrealm[name]["Revenges"] = value["Revenges"];
                    Revenge.db.factionrealm[name]["Type"] = value["Type"];
		    Revenge.db.factionrealm[name]["From"] = value["Form"];
               end
          end
          Revenge.db.global.import[importversion] = true;
     end
end

-- Revenge:RePopData()
-- ====================
function Revenge:RePopData()
     Revenge.db.global.import = {};
     wipe( Revenge.db.factionrealm );
     Revenge:ImportData( true );
end

-- Revenge:DataClean()
-- ===================

function Revenge:DataClean()
     for name, value in pairs( Revenge.db.factionrealm ) do
          Revenge:Debug( ( "Name = %s" ):fomrat( name ) );
          if ( string.find( name, "-" ) ) then
               Revenge:Print( "Found out of realm name removing..." );
               Revenge.db.factionrealm[name] = nil; 
          end
          if ( not Revenge.db.factionrealm[name]["From"] ) then
               Revenge.db.factionrealm[name]["From"] = UnitName( "player" );
          end
          if ( not Revenge.db.factionrealm[name]["Class"] ) then
               Revenge.db.factionrealm[name]["Class"] = "UNKNOWN";
          end
     end
end