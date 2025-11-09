package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniActionMessage;
   
   public class GenericUsableFurnitureContextMenuView extends FurnitureContextInfoView
   {
      
      private var _SafeStr_3189:int;
      
      public function GenericUsableFurnitureContextMenuView(param1:_SafeCls_6004)
      {
         super(param1);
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
               _loc1_ = XmlAsset(_SafeStr_6541.assets.getAssetByName("generic_usable_menu")).content as XML;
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
            _window.findChildByName("furni_name").caption = "${furni.generic_usable.name}";
            _window.findChildByName("buttons").procedure = buttonEventProc;
            _window.visible = false;
            activeView = _window;
            _SafeStr_6679 = false;
         }
      }
      
      override protected function buttonEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(disposed || !_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               var _loc4_:* = param2.parent.name;
               if("use" === _loc4_)
               {
                  _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetFurniActionMessage("RWFAM_USE",_SafeStr_6981.getId(),_SafeStr_3189));
               }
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
      
      public function set objectCategory(param1:int) : void
      {
         _SafeStr_3189 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeStr_3189 = "_-L1E"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6679 = "_-f16"
 * @identifier _SafeStr_6927 = "_-v1S"
 * @identifier _SafeStr_6981 = "_-92S"
 */
