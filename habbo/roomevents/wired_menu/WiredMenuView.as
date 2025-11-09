package com.sulake.habbo.roomevents.wired_menu
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuTabConfig;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuTabConfigs;
   import com.sulake.habbo.roomevents.wired_menu.tabs._SafeCls_6198;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.utils.Dictionary;
   
   public class WiredMenuView implements _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2452:WiredMenuController;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9985:WiredMenuTabConfigs;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_7189:Dictionary;
      
      private var _SafeStr_7215:String = null;
      
      private var _SafeStr_7287:Boolean = false;
      
      public function WiredMenuView(param1:WiredMenuController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _SafeStr_9985 = new WiredMenuTabConfigs(param1);
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("wired_menu_view_xml").content),1) as _SafeCls_5986;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         discordRegion.addEventListener("WME_CLICK",onClickDiscord);
      }
      
      public function initialize() : void
      {
         initializeTabs();
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         if(!_SafeStr_7287)
         {
            activeTab.startViewing();
            _SafeStr_7287 = true;
         }
      }
      
      public function isShowing() : Boolean
      {
         return _windowManager != null && _window != null && _window.parent != null;
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
            if(_SafeStr_7287)
            {
               activeTab.stopViewing();
               _SafeStr_7287 = false;
            }
         }
      }
      
      private function initializeTabs() : void
      {
         _SafeStr_7189 = new Dictionary();
         var _loc1_:* = null;
         for each(var _loc3_ in tabConfigs)
         {
            if(_loc3_.isCreateImmediately)
            {
               getOrCreateTab(_loc3_.id);
            }
            if(_loc1_ == null && _loc3_.isEnabled)
            {
               _loc1_ = _loc3_;
            }
            var _loc2_:ITabButtonWindow = _window.findChildByName(_loc3_.tabButtonName) as ITabButtonWindow;
            null.addEventListener("WE_SELECTED",onTabSelected);
            _window.findChildByName(_loc3_.containerName).visible = false;
         }
         selectTab(_loc1_.id);
         alignTabs();
      }
      
      public function selectTab(param1:String) : void
      {
         var _loc2_:WiredMenuTabConfig = getTabConfigById(param1);
         if(_loc2_ == null || !_loc2_.isEnabled)
         {
            return;
         }
         tabContext.selector.setSelected(ISelectableWindow(_window.findChildByName(_loc2_.tabButtonName)));
      }
      
      private function alignTabs() : void
      {
         var _loc2_:int = 0;
         var _loc3_:ITabButtonWindow = null;
         var _loc4_:WiredMenuTabConfig = null;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < tabContext.numTabItems)
         {
            _loc3_ = tabContext.getTabItemAt(_loc2_);
            _loc4_ = getTabConfigByTabName(_loc3_.name);
            if(_loc4_.isEnabled)
            {
               _loc1_ += 1;
            }
            else
            {
               _loc3_.visible = false;
               _loc3_.width = 0;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < tabContext.numTabItems)
         {
            _loc3_ = tabContext.getTabItemAt(_loc2_);
            if(_loc3_.visible)
            {
               _loc3_.width = _loc3_.parent.width / _loc1_;
            }
            _loc2_++;
         }
      }
      
      private function onTabSelected(param1:_SafeCls_5966) : void
      {
         var _loc2_:String = null;
         var _loc4_:_SafeCls_5959 = param1.target;
         for each(var _loc3_ in tabConfigs)
         {
            if(_loc3_.tabButtonName == _loc4_.name)
            {
               _loc2_ = _loc3_.id;
               break;
            }
         }
         setActiveTab(_loc2_);
      }
      
      private function setActiveTab(param1:String) : void
      {
         var _loc2_:_SafeCls_6198 = null;
         var _loc5_:WiredMenuTabConfig = null;
         var _loc4_:WiredMenuTabConfig = getTabConfigById(param1);
         if(_loc4_.id == _SafeStr_7215)
         {
            return;
         }
         if(_SafeStr_7215 != null)
         {
            _loc2_ = getTabById(_SafeStr_7215);
            _loc5_ = getTabConfigById(_SafeStr_7215);
            if(_SafeStr_7287)
            {
               _loc2_.stopViewing();
            }
            _loc2_.setTabInactive();
            if(!_loc5_.isReusable)
            {
               _loc2_.dispose();
               delete _SafeStr_7189[_SafeStr_7215];
            }
            _window.findChildByName(_loc5_.containerName).visible = false;
         }
         _SafeStr_7215 = param1;
         var _loc3_:_SafeCls_6198 = getOrCreateTab(param1);
         _window.findChildByName(_loc4_.containerName).visible = true;
         _loc3_.setTabActive();
         if(_SafeStr_7287)
         {
            _loc3_.startViewing();
         }
         headerTitle.text = _SafeStr_2452.localizationManager.getLocalization(_loc4_.titleLocalizationKey,_loc4_.id);
      }
      
      internal function permissionsUpdated() : void
      {
         for each(var _loc1_ in _SafeStr_7189)
         {
            _loc1_.permissionsUpdated();
         }
      }
      
      private function get tabConfigs() : Vector.<WiredMenuTabConfig>
      {
         return _SafeStr_9985.menuTabs;
      }
      
      private function getTabConfigById(param1:String) : WiredMenuTabConfig
      {
         for each(var _loc2_ in tabConfigs)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getTabConfigByTabName(param1:String) : WiredMenuTabConfig
      {
         for each(var _loc2_ in tabConfigs)
         {
            if(_loc2_.tabButtonName == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getTabById(param1:String) : _SafeCls_6198
      {
         return _SafeStr_7189[param1];
      }
      
      public function get activeTab() : _SafeCls_6198
      {
         return getTabById(_SafeStr_7215);
      }
      
      public function get activeTabId() : String
      {
         return _SafeStr_7215;
      }
      
      private function getOrCreateTab(param1:String) : _SafeCls_6198
      {
         var _loc3_:WiredMenuTabConfig = getTabConfigById(param1);
         var _loc2_:_SafeCls_6198 = _SafeStr_7189[param1];
         if(_loc2_ == null)
         {
            _loc2_ = _loc3_.createTab(_SafeStr_2452,_window.findChildByName(_loc3_.containerName) as _SafeCls_5986);
            _SafeStr_7189[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      private function onClickDiscord(param1:WindowMouseEvent) : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_2452.getProperty("wired.discord.link"));
      }
      
      public function dispose() : void
      {
         var _loc1_:_SafeCls_6198 = null;
         var _loc2_:ITabButtonWindow = null;
         if(_SafeStr_2472)
         {
            return;
         }
         hide();
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         for each(var _loc3_ in tabConfigs)
         {
            _loc1_ = getTabById(_loc3_.id);
            if(_loc1_ != null)
            {
               if(_loc3_.id == _SafeStr_7215)
               {
                  if(_SafeStr_7287)
                  {
                     _loc1_.stopViewing();
                  }
                  _loc1_.setTabInactive();
               }
               _loc1_.dispose();
            }
            _loc2_ = _window.findChildByName(_loc3_.tabButtonName) as ITabButtonWindow;
            _loc2_.removeEventListener("WE_SELECTED",onTabSelected);
         }
         _SafeStr_7189 = null;
         _SafeStr_7215 = null;
         _SafeStr_7287 = false;
         _window.dispose();
         _window = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get tabContext() : ITabContextWindow
      {
         return _window.findChildByName("tab_context") as ITabContextWindow;
      }
      
      private function get headerTitle() : ITextWindow
      {
         return _window.findChildByName("header_title") as ITextWindow;
      }
      
      public function get loadingContainer() : _SafeCls_5986
      {
         return _window.findChildByName("loading_view") as _SafeCls_5986;
      }
      
      public function get discordRegion() : IRegionWindow
      {
         return _window.findChildByName("discord_region") as IRegionWindow;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6198 = "_-H2k"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_7189 = "_-Yz"
 * @identifier _SafeStr_7215 = "_-oE"
 * @identifier _SafeStr_7287 = "_-B1t"
 * @identifier _SafeStr_9985 = "_-d1M"
 */
