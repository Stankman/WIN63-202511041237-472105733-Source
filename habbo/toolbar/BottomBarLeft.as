package com.sulake.habbo.toolbar
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6279;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.motion.Motion;
   import com.sulake.core.window.utils._SafeCls_6125;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.roomevents.events.WiredMenuEvent;
   import com.sulake.habbo.toolbar.memenu.MeMenuNewController;
   import com.sulake.habbo.toolbar.progmenu.ProgMenuController;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BottomBarLeft implements ILinkEventTracker
   {
      
      private static const ICON_BG_COLOR_OVER:uint = 7433577;
      
      private static const ICON_BG_COLOR_OUT:uint = 5723213;
      
      private static const ICON_MOUSE_OVER:String = "_hover";
      
      private static const ICON_MOUSE_OUT:String = "_normal";
      
      private static const COUNTER_MARGIN:int = 0;
      
      private static const ME_MENU_ICON_NAME:String = "icon_me_menu";
      
      private static const ICON_REGION_WIDTH:int = 45;
      
      private static const ICON_LABEL_HEIGHT:int = 20;
      
      private static const WINDOW_RIGHT_PADDING:int = 10;
      
      private static const COLLAPSED_MARGIN:int = 185;
      
      private static const DEFAULT_LOCATION:Point = new Point(0,500);
      
      private static const LANDING_VIEW_LOCATION:Point = new Point(0,500);
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      private var _disposed:Boolean;
      
      private var _toolbar:HabboToolbar;
      
      private var _assets:_SafeCls_55;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _unseenItemCounters:_SafeCls_58;
      
      private var _SafeStr_6826:_SafeCls_5986;
      
      private var _SafeStr_9746:Boolean;
      
      private var _SafeStr_7606:BitmapData;
      
      private var _left_arrow:IRegionWindow;
      
      private var _right_arrow:IRegionWindow;
      
      private var _buttonContainer:_SafeCls_6279;
      
      private var _SafeStr_8371:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_8444:String;
      
      private var _SafeStr_9929:int;
      
      private var _SafeStr_9669:int;
      
      private var _SafeStr_9705:int;
      
      private var _SafeStr_9844:int;
      
      private var _SafeStr_7285:Boolean = false;
      
      private var _SafeStr_7359:MeMenuNewController;
      
      private var _SafeStr_7373:ProgMenuController;
      
      public function BottomBarLeft(param1:HabboToolbar, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IEventDispatcher)
      {
         super();
         _toolbar = param1;
         _windowManager = param2;
         _assets = param3;
         _SafeStr_2128 = param4;
         _SafeStr_7359 = new MeMenuNewController(_toolbar,this);
         _SafeStr_7373 = new ProgMenuController(_toolbar,this);
         _unseenItemCounters = new _SafeCls_58();
         var _loc13_:XmlAsset = param3.getAssetByName("bottom_bar_left_xml") as XmlAsset;
         _window = param2.buildFromXML(_loc13_.content as XML) as _SafeCls_5986;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _window.addEventListener("WE_PARENT_RESIZED",onParentResized);
         _buttonContainer = _window.getChildByName("toolbar_items") as _SafeCls_6279;
         var _loc14_:_SafeCls_5986 = _window.getChildByName("arrow_container_left") as _SafeCls_5986;
         var _loc10_:_SafeCls_5986 = _window.getChildByName("arrow_container_right") as _SafeCls_5986;
         _left_arrow = _loc14_.getChildByName("collapse_left") as IRegionWindow;
         _right_arrow = _loc10_.getChildByName("collapse_right") as IRegionWindow;
         if(_left_arrow)
         {
            _left_arrow.addEventListener("WME_CLICK",onCollapseToolsBar);
         }
         if(_right_arrow)
         {
            _right_arrow.addEventListener("WME_CLICK",onCollapseToolsBar);
         }
         _SafeStr_8371 = _buttonContainer.getChildByName("line") as IStaticBitmapWrapperWindow;
         var _loc9_:Array = [];
         _window.groupChildrenWithTag("TOGGLE",_loc9_,-1);
         for each(var _loc7_ in _loc9_)
         {
            if(_loc7_ && _loc7_ is IRegionWindow)
            {
               _loc7_.addEventListener("WME_CLICK",onIconClick);
            }
         }
         iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"),false);
         iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY"),false);
         iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_WIRED_MENU"),false);
         var _loc12_:Boolean = param1.getBoolean("games_icon_enabled");
         if(_loc12_)
         {
            iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_GAMES"),true);
         }
         else
         {
            iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_GAMES"),false);
         }
         var _loc11_:XmlAsset = param3.getAssetByName("new_items_label_xml") as XmlAsset;
         _SafeStr_6826 = param2.buildFromXML(_loc11_.content as XML,2) as _SafeCls_5986;
         if(_SafeStr_6826 == null)
         {
            throw new Error("Failed to construct toolbar label from XML!");
         }
         var _loc5_:_SafeCls_5986 = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR")) as _SafeCls_5986;
         if(_loc5_)
         {
            _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR"),null);
         }
         _loc5_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU")) as _SafeCls_5986;
         if(_loc5_)
         {
            _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"),null);
         }
         _loc5_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY")) as _SafeCls_5986;
         if(_loc5_)
         {
            _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY"),null);
         }
         var _loc8_:_SafeCls_5986 = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE")) as _SafeCls_5986;
         _loc8_.addChild(_SafeStr_6826);
         _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE"),_loc8_);
         var _loc15_:ITextWindow = _SafeStr_6826.findChildByName("new_textfield") as ITextWindow;
         var _loc6_:ILocalization = param1.localization.getLocalizationRaw("toolbar.new_additions.notification");
         if(_loc6_ != null)
         {
            _loc15_.text = _loc6_.value;
         }
         _SafeStr_6826.visible = false;
         _SafeStr_6826.x = _loc8_.width - _SafeStr_6826.width - 0;
         _SafeStr_6826.y = 0;
         _SafeStr_9746 = isNewItemsNotificationEnabled();
         checkSize();
         (param1 as _SafeCls_54).context.addLinkEventTracker(this);
      }
      
      private function onPanicButton(param1:WindowMouseEvent, param2:*) : void
      {
         _toolbar.toggleWindowVisibility("PANIC");
      }
      
      private function onParentResized(param1:_SafeCls_5966) : void
      {
         checkSize();
      }
      
      private function checkSize() : void
      {
         if(!_window || !_windowManager)
         {
            return;
         }
         _left_arrow.visible = !_SafeStr_7285;
         _right_arrow.visible = _SafeStr_7285;
         _window.y = _window.desktop.height - _window.height;
         _window.width = 45 * calculateNewWidth() + 10 + 150;
         if(!_SafeStr_7285)
         {
            if(_SafeStr_7359 != null)
            {
               _SafeStr_7359.reposition();
            }
            if(_SafeStr_7373 != null)
            {
               _SafeStr_7373.reposition();
            }
         }
         _window.invalidate();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7359 != null)
         {
            _SafeStr_7359.dispose();
            _SafeStr_7359 = null;
         }
         if(_SafeStr_7373 != null)
         {
            _SafeStr_7373.dispose();
            _SafeStr_7373 = null;
         }
         if(_SafeStr_7606 != null)
         {
            _SafeStr_7606.dispose();
            _SafeStr_7606 = null;
         }
         if(_unseenItemCounters != null)
         {
            _unseenItemCounters.dispose();
            _unseenItemCounters = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6826 != null)
         {
            _SafeStr_6826.dispose();
            _SafeStr_6826 = null;
         }
         if(_windowManager)
         {
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR"));
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"));
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY"));
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE"));
         }
         if(_toolbar)
         {
            (_toolbar as _SafeCls_54).context.removeLinkEventTracker(this);
            _toolbar = null;
         }
         _windowManager = null;
         _assets = null;
         _disposed = true;
         if(_SafeStr_2128)
         {
            _SafeStr_2128 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      private function disableCatalogIcon() : void
      {
         var _loc1_:_SafeCls_5986 = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE")) as _SafeCls_5986;
         _loc1_.blend = 0.5;
         _loc1_.disable();
      }
      
      public function onCatalogEvent(param1:CatalogEvent) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc3_:String = null;
         switch(param1.type)
         {
            case "CATALOG_INITIALIZED":
               _loc2_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE")) as _SafeCls_5986;
               _loc2_.blend = 1;
               _loc2_.enable();
               _loc3_ = _toolbar.getProperty("open.catalog.page");
               if(_loc3_.length > 0 && _toolbar.catalog)
               {
                  _toolbar.catalog.openCatalogPage("hc_membership");
                  _toolbar.setProperty("open.catalog.page","");
               }
               break;
            case "CATALOG_NOT_READY":
               disableCatalogIcon();
               break;
            case "CATALOG_NEW_ITEMS_SHOW":
               if(_SafeStr_6826 != null && _SafeStr_9746)
               {
                  _SafeStr_6826.visible = true;
               }
               break;
            case "CATALOG_NEW_ITEMS_HIDE":
               if(_SafeStr_6826 != null)
               {
                  _SafeStr_6826.visible = false;
               }
         }
      }
      
      public function onWiredMenuEvent(param1:WiredMenuEvent) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc3_:* = param1.type;
         if("WIRED_MENU_BUTTON_PREFERENCE_CHANGED" === _loc3_)
         {
            _loc2_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_WIRED_MENU")) as _SafeCls_5986;
            _loc2_.visible = _toolbar.roomEvents != null && _toolbar.roomEvents.showToolbarMenuButton();
         }
         checkSize();
      }
      
      public function setToolbarState(param1:String) : void
      {
         var _loc3_:String = null;
         if(param1 == "HTE_STATE_HIDDEN")
         {
            _window.visible = false;
            return;
         }
         _window.visible = true;
         if(param1 != "HTE_STATE_COLLAPSED")
         {
            _SafeStr_8444 = param1;
         }
         var _loc7_:Array = [];
         _window.groupChildrenWithTag("TOGGLE",_loc7_,-1);
         switch(param1)
         {
            case "HTE_STATE_GAME_CENTER_VIEW":
               _loc3_ = "VISIBLE_GAME_CENTER";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HTE_STATE_HOTEL_VIEW":
               _loc3_ = "VISIBLE_HOTEL";
               _window.position = LANDING_VIEW_LOCATION;
               break;
            case "HTE_STATE_NOOB_NOT_HOME":
               _loc3_ = "VISIBLE_NOOB";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HETE_STATE_NOOB_HOME":
               _loc3_ = "VISIBLE_ROOM";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HTE_STATE_ROOM_VIEW":
               _loc3_ = "VISIBLE_ROOM";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HTE_STATE_COLLAPSED":
               _loc3_ = "VISIBLE_COLLAPSED";
               _window.position = DEFAULT_LOCATION;
         }
         var _loc4_:Boolean = param1 == "HTE_STATE_ROOM_VIEW" || param1 == "HETE_STATE_NOOB_HOME" || param1 == "HTE_STATE_NOOB_NOT_HOME" || _SafeStr_7285 && (_SafeStr_8444 == "HTE_STATE_ROOM_VIEW" || _SafeStr_8444 == "HETE_STATE_NOOB_HOME" || _SafeStr_8444 == "HTE_STATE_NOOB_NOT_HOME");
         for each(var _loc2_ in _loc7_)
         {
            if(_loc2_)
            {
               _loc2_.visible = _loc2_.tags.indexOf(_loc3_) >= 0;
               if(_loc2_.name == "STORIES" && !_SafeStr_7285)
               {
                  _loc2_.visible &&= _toolbar.getBoolean("toolbar.stories.enabled");
               }
               else if(_loc2_.name == "BUILDER" && !_SafeStr_7285)
               {
                  _loc2_.visible &&= _toolbar.getBoolean("builders.club.enabled");
               }
               else if(_loc2_.name == "GAMES")
               {
                  _loc2_.visible &&= _toolbar.getBoolean("games_icon_enabled");
               }
               else if(_loc2_.name == "CAMERA")
               {
                  var _loc5_:String = _toolbar.getProperty("camera.launch.ui.position");
                  var _loc6_:Boolean = _toolbar.sessionDataManager.isPerkAllowed("CAMERA");
                  _loc2_.visible = _loc4_ && null == "bottom-icons";
               }
               else if(_loc2_.name == "WIRED_MENU")
               {
                  _loc2_.visible = _loc4_ && _toolbar.roomEvents != null && _toolbar.roomEvents.showToolbarMenuButton();
               }
            }
         }
         checkSize();
      }
      
      public function iconVisibility(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5986 = _window.findChildByName(param1) as _SafeCls_5986;
         if(_loc3_)
         {
            _loc3_.visible = param2;
         }
         checkSize();
      }
      
      public function calculateNewWidth() : int
      {
         var _loc3_:Array = [];
         var _loc2_:int = 1;
         _window.groupChildrenWithTag("TOGGLE",_loc3_,-1);
         for each(var _loc1_ in _loc3_)
         {
            if(_loc1_ && _loc1_.visible)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      private function onNaviHover(param1:WindowMouseEvent) : void
      {
         var _loc2_:Rectangle = null;
         if(_toolbar.navigator == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "WME_OVER":
               _loc2_ = getIconLocation("HTIE_ICON_NAVIGATOR");
               _toolbar.navigator.showToolbarHover(new Point(_loc2_.right + 15,_loc2_.y));
               break;
            case "WME_OUT":
               _toolbar.navigator.hideToolbarHover(true);
         }
      }
      
      private function onIconHoverMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5986 = param1.target as _SafeCls_5986;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:_SafeCls_6057 = _loc2_.findChildByTag("ICON_BORDER") as _SafeCls_6057;
         var _loc4_:_SafeCls_6125 = _loc2_.findChildByTag("ICON_BMP") as _SafeCls_6125;
         _SafeCls_48.log(param1);
         switch(param1.type)
         {
            case "WME_OVER":
               setIconHoverState(_loc4_,"_hover");
               setIconBgHoverState(_loc3_,"_hover");
               if(param1.target.name == "NAVIGATOR")
               {
                  onNaviHover(param1);
               }
               break;
            case "WME_OUT":
               setIconHoverState(_loc4_,"_normal");
               setIconBgHoverState(_loc3_,"_normal");
               if(param1.target.name == "NAVIGATOR")
               {
                  onNaviHover(param1);
               }
         }
      }
      
      private function setIconHoverState(param1:_SafeCls_6125, param2:String) : void
      {
         var _loc3_:IStaticBitmapWrapperWindow = null;
         var _loc4_:_SafeCls_6139 = null;
         if(param1 is IStaticBitmapWrapperWindow)
         {
            _loc3_ = param1 as IStaticBitmapWrapperWindow;
            _loc3_.assetUri = _loc3_.name + param2;
         }
         else if(param1 is _SafeCls_6139)
         {
            _loc4_ = param1 as _SafeCls_6139;
            if(_loc4_.name == "icon_me_menu")
            {
               _loc4_.bitmap = _SafeStr_7606;
            }
         }
      }
      
      private function setIconBgHoverState(param1:_SafeCls_5986, param2:String) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 == "_hover")
         {
            param1.color = 7433577;
         }
         else
         {
            param1.color = 5723213;
         }
      }
      
      private function onIconClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = _SafeCls_5959(param1.target).name;
         _toolbar.toggleWindowVisibility(_loc2_);
         _windowManager.hideMatchingHint(_loc2_);
      }
      
      public function setIconBitmap(param1:String, param2:BitmapData) : void
      {
         var _loc3_:String = null;
         if(!param2)
         {
            return;
         }
         var _loc5_:* = param1;
         if("HTIE_ICON_MEMENU" === _loc5_)
         {
            _loc3_ = "icon_me_menu";
            setMeMenuIconBitmaps(param2);
         }
         var _loc4_:_SafeCls_6125 = _window.findChildByName(_loc3_) as _SafeCls_6125;
         if(_loc4_ != null)
         {
            setIconHoverState(_loc4_,"_normal");
         }
      }
      
      private function getIconName(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "HTIE_ICON_CATALOGUE":
               _loc2_ = "icons_toolbar_catalogue";
               break;
            case "HTIE_ICON_INVENTORY":
               _loc2_ = "icons_toolbar_inventory";
               break;
            case "HTIE_ICON_MEMENU":
               _loc2_ = "MEMENU";
               break;
            case "HTIE_ICON_NAVIGATOR":
               _loc2_ = "icons_toolbar_navigator";
               break;
            case "HTIE_ICON_PROGRESSION":
               _loc2_ = "icons_toolbar_progression";
               break;
            case "HTIE_ICON_GAMES":
               _loc2_ = "icons_toolbar_games";
               break;
            case "HTIE_ICON_STORIES":
               _loc2_ = "icons_toolbar_stories";
               break;
            case "HTIE_ICON_RECEPTION":
               _loc2_ = "icons_toolbar_reception";
               break;
            case "HTIE_ICON_BUILDER":
               _loc2_ = "icons_toolbar_builder";
               break;
            case "HTIE_ICON_CAMERA":
               _loc2_ = "icons_toolbar_camera";
               break;
            case "HTIE_ICON_WIRED_MENU":
               _loc2_ = "icons_toolbar_wired_menu";
         }
         return _loc2_;
      }
      
      public function getIconLocation(param1:String) : Rectangle
      {
         var _loc2_:Rectangle = new Rectangle();
         var _loc5_:String = null;
         _loc5_ = getIconName(param1);
         if(_loc5_ != null)
         {
            var _loc4_:_SafeCls_5959 = _window.findChildByName(_loc5_);
         }
         var _loc3_:Rectangle = _SafeStr_7359.getIconPosition(param1);
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = _SafeStr_7373.getIconPosition(param1);
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         return null;
      }
      
      public function geIcon(param1:String) : _SafeCls_5959
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:String = getIconName(param1);
         _loc3_ = _window.findChildByName(_loc2_);
         if(!_loc3_)
         {
            _loc3_ = _SafeStr_7359.getIcon(param1);
         }
         if(!_loc3_)
         {
            _loc3_ = _SafeStr_7373.getIcon(param1);
         }
         return _loc3_;
      }
      
      private function setMeMenuIconBitmaps(param1:BitmapData) : void
      {
         if(_SafeStr_7606 != null)
         {
            _SafeStr_7606.dispose();
         }
         if(param1 != null)
         {
            _SafeStr_7606 = param1.clone();
         }
         param1.dispose();
      }
      
      public function setUnseenItemCount(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_5986 = getUnseenItemCounter(param1);
         if(!_loc3_)
         {
            return;
         }
         if(param2 < 0)
         {
            _loc3_.visible = true;
            _loc3_.findChildByName("count").caption = " ";
         }
         else if(param2 > 0)
         {
            _loc3_.visible = true;
            _loc3_.findChildByName("count").caption = param2.toString();
         }
         else
         {
            _loc3_.visible = false;
         }
      }
      
      public function getUnseenItemCounter(param1:String) : _SafeCls_5986
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc4_:String = HabboToolbarIconEnum.getIconName(param1);
         if(!_loc4_)
         {
            _SafeCls_48.log("[Toolbar] Unknown icon type for unseen item counter for iconId: " + param1);
         }
         var _loc3_:_SafeCls_5986 = _unseenItemCounters.getValue(param1) as _SafeCls_5986;
         if(!_loc3_)
         {
            _loc3_ = _windowManager.createUnseenItemCounter();
            _loc2_ = _window.findChildByName(_loc4_) as _SafeCls_5986;
            if(_loc2_)
            {
               if(param1 == "HTIE_ICON_MEMENU")
               {
                  _loc3_.setParamFlag(16,false);
               }
               _loc2_.addChild(_loc3_);
               _loc3_.x = _loc2_.width - _loc3_.width - 0;
               _loc3_.y = 0;
               _unseenItemCounters.add(param1,_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function isNewItemsNotificationEnabled() : Boolean
      {
         return _toolbar.getBoolean("toolbar.new_additions.notification.enabled");
      }
      
      public function animateToIcon(param1:String, param2:BitmapData, param3:int, param4:int) : Motion
      {
         var _loc16_:int = param2 ? param2.width : 20;
         var _loc19_:int = param2 ? param2.height : 20;
         var _loc18_:_SafeCls_6139 = _windowManager.create("ToolBarTransition",21,0,0,new Rectangle(param3,param4,_loc16_,_loc19_)) as _SafeCls_6139;
         if(param2)
         {
            _loc18_.bitmap = param2;
            _loc18_.disposesBitmap = true;
            _loc18_.filters = [new GlowFilter(16777215,1,2,2,255,1,false,false)];
         }
         _windowManager.getDesktop(2).addChild(_loc18_);
         var _loc7_:String = null;
         _loc7_ = getIconName(param1);
         if(_loc7_ != null)
         {
            var _loc14_:_SafeCls_5959 = _window.findChildByName(_loc7_);
         }
         _loc18_.dispose();
         return null;
      }
      
      public function set onDuty(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName("guide_icon");
         if(_loc2_ != null)
         {
            _loc2_.visible = param1;
         }
      }
      
      public function set unseenAchievementCount(param1:int) : void
      {
         _SafeStr_9669 = param1;
      }
      
      public function set unseenDailyTasksCount(param1:int) : void
      {
         _SafeStr_9705 = param1;
      }
      
      public function set unseenMiniMailMessageCount(param1:int) : void
      {
         _SafeStr_9929 = param1;
      }
      
      public function set unseenForumsCount(param1:int) : void
      {
         _SafeStr_9844 = param1;
      }
      
      public function get unseenMeMenuCount() : int
      {
         return _SafeStr_9929 + _SafeStr_9844;
      }
      
      public function get unseenProgMenuCount() : int
      {
         return _SafeStr_9669 + _SafeStr_9705;
      }
      
      public function get memenu() : MeMenuNewController
      {
         return _SafeStr_7359;
      }
      
      public function get progmenu() : ProgMenuController
      {
         return _SafeStr_7373;
      }
      
      public function get linkPattern() : String
      {
         return "toolbar/";
      }
      
      private function onCollapseToolsBar(param1:WindowMouseEvent) : void
      {
         _SafeStr_7285 = !_SafeStr_7285;
         if(_SafeStr_7285)
         {
            setToolbarState("HTE_STATE_COLLAPSED");
         }
         else
         {
            setToolbarState(_SafeStr_8444);
         }
         checkSize();
         _toolbar.roomUI.triggerbottomBarResize();
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "memenu":
               memenu.toggleVisibility();
               break;
            case "highlight":
               if(_loc2_.length <= 2)
               {
                  return;
               }
               switch(_loc2_[2])
               {
                  case "catalog":
                     _windowManager.showHint(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE"));
                     break;
                  case "navigator":
                     _windowManager.showHint(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR"));
                     break;
                  case "memenu":
                     _windowManager.showHint(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"));
               }
               break;
            default:
               _SafeCls_48.log("Toolbar unknown link-type received: " + _loc2_[1]);
         }
      }
      
      public function getToolbarAreaWidth() : int
      {
         if(!_SafeStr_8371 || !_SafeStr_8371.parent)
         {
            return 0;
         }
         return _SafeStr_7285 ? 185 : _SafeStr_8371.x + _SafeStr_8371.parent.x;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6279 = "_-D1I"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_6826 = "_-S1V"
 * @identifier _SafeStr_7285 = "_-YN"
 * @identifier _SafeStr_7359 = "_-42S"
 * @identifier _SafeStr_7373 = "_-b1S"
 * @identifier _SafeStr_7606 = "_-22O"
 * @identifier _SafeStr_8371 = "_-l1i"
 * @identifier _SafeStr_8444 = "_-N2z"
 * @identifier _SafeStr_9669 = "_-I2N"
 * @identifier _SafeStr_9705 = "_-yZ"
 * @identifier _SafeStr_9746 = "_-WQ"
 * @identifier _SafeStr_9844 = "_-m1W"
 * @identifier _SafeStr_9929 = "_-yU"
 */
