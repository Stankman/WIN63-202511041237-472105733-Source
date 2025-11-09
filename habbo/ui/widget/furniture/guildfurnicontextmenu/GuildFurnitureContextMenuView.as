package com.sulake.habbo.ui.widget.furniture.guildfurnicontextmenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.groups._SafeCls_4383;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextInfoView;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class GuildFurnitureContextMenuView extends FurnitureContextInfoView
   {
      
      protected var _SafeStr_8197:_SafeCls_4383;
      
      protected var _windowManager:_SafeCls_4295;
      
      public var _SafeStr_2693:int = -1;
      
      public var _SafeStr_2501:int = -1;
      
      public var _SafeStr_2691:Boolean = false;
      
      public var _SafeStr_2731:Boolean = false;
      
      public function GuildFurnitureContextMenuView(param1:_SafeCls_6004, param2:_SafeCls_4383, param3:_SafeCls_4295)
      {
         super(param1);
         _SafeStr_6705 = false;
         _SafeStr_8197 = param2;
         _windowManager = param3;
      }
      
      override public function dispose() : void
      {
         _SafeStr_8197 = null;
         _windowManager = null;
         super.dispose();
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         if(_SafeStr_6927)
         {
            activeView = getMinimizedView();
         }
         else
         {
            if(!_window)
            {
               _loc1_ = XmlAsset(_SafeStr_6541.assets.getAssetByName("guild_furni_menu")).content as XML;
               _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
               if(!_window)
               {
                  return;
               }
               _window.addEventListener("WME_OVER",onMouseHoverEvent);
               _window.addEventListener("WME_OUT",onMouseHoverEvent);
               _window.findChildByName("minimize").addEventListener("WME_CLICK",onMinimize);
               _window.findChildByName("minimize").addEventListener("WME_OVER",onMinimizeHover);
               _window.findChildByName("minimize").addEventListener("WME_OUT",onMinimizeHover);
            }
            _SafeStr_6556 = _window.findChildByName("buttons") as IItemListWindow;
            _SafeStr_6556.procedure = buttonEventProc;
            var _loc2_:IRegionWindow = _window.findChildByName("profile_link") as IRegionWindow;
            _window.findChildByName("name").caption = _SafeStr_2752;
            _window.visible = false;
            activeView = _window;
            updateButtons();
            _SafeStr_6679 = false;
         }
      }
      
      protected function updateButtons() : void
      {
         if(!_window || !_SafeStr_6556)
         {
            return;
         }
         _SafeStr_6556.autoArrangeItems = false;
         showButton("join",!_SafeStr_2691,true);
         showButton("open_forum",_SafeStr_2731,true);
         _SafeStr_6556.autoArrangeItems = true;
         _SafeStr_6556.visible = true;
      }
      
      override protected function buttonEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:_SafeCls_54 = null;
         if(disposed)
         {
            return;
         }
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               switch(param2.parent.name)
               {
                  case "join":
                     widget.handler.sendJoinToGroupMessage(_SafeStr_2693);
                     showButton("join",!_SafeStr_2691,false);
                     break;
                  case "home_room":
                     widget.handler.sendGoToHomeRoomMessage(_SafeStr_2501);
                     break;
                  case "open_forum":
                     if(widget != null && widget.roomEngine != null)
                     {
                        _loc4_ = widget.roomEngine as _SafeCls_54;
                        if(_loc4_.context != null)
                        {
                           _loc4_.context.createLinkEvent("groupforum/" + _SafeStr_2693);
                        }
                     }
               }
            }
            if(param2.name == "profile_link")
            {
               _SafeStr_8197.openGroupInfo(_SafeStr_2693);
            }
            _loc3_ = true;
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
         if(_loc3_)
         {
            _SafeStr_6541.removeView(this,false);
         }
      }
      
      private function get widget() : FurnitureContextMenuWidget
      {
         return _SafeStr_6541 as FurnitureContextMenuWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4383 = "_-929"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeStr_2501 = "_-725"
 * @identifier _SafeStr_2691 = "_-O2I"
 * @identifier _SafeStr_2693 = "_-K1a"
 * @identifier _SafeStr_2731 = "_-m1O"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6679 = "_-f16"
 * @identifier _SafeStr_6705 = "_-u15"
 * @identifier _SafeStr_6927 = "_-v1S"
 * @identifier _SafeStr_8197 = "_-y1a"
 */
