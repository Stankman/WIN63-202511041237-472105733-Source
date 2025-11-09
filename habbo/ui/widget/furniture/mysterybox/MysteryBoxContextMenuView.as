package com.sulake.habbo.ui.widget.furniture.mysterybox
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextInfoView;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   
   public class MysteryBoxContextMenuView extends FurnitureContextInfoView
   {
      
      private var _SafeStr_9807:Boolean;
      
      public function MysteryBoxContextMenuView(param1:_SafeCls_6004)
      {
         super(param1);
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(_SafeStr_6541 == null || _SafeStr_6541.assets == null || _SafeStr_6541.windowManager == null)
         {
            return;
         }
         if(_SafeStr_6927)
         {
            activeView = getMinimizedView();
         }
         else
         {
            if(_window == null || Boolean(_window.disposed))
            {
               _loc1_ = _SafeStr_6541.assets.getAssetByName("mysterybox_menu").content as XML;
               _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
               if(_window == null)
               {
                  return;
               }
               _window.addEventListener("WME_OVER",onMouseHoverEvent);
               _window.addEventListener("WME_OUT",onMouseHoverEvent);
               var _loc2_:_SafeCls_5959 = _window.findChildByName("minimize");
            }
            _window.findChildByName("buttons").procedure = buttonEventProc;
            _window.visible = false;
            activeView = _window;
            _SafeStr_6679 = false;
            refreshOwnerMode();
         }
      }
      
      private function refreshOwnerMode() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.findChildByName("label").caption = "${mysterybox.context." + (_SafeStr_9807 ? "owner" : "other") + ".use}";
      }
      
      override protected function buttonEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:FurnitureContextMenuWidget = null;
         if(disposed || _window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               var _loc5_:* = param2.parent.name;
               if("use" === _loc5_)
               {
                  _loc4_ = _SafeStr_6541 as FurnitureContextMenuWidget;
                  if(_loc4_ != null)
                  {
                     _loc4_.showMysteryBoxOpenDialog(_SafeStr_6981);
                  }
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
      
      public function set isOwnerMode(param1:Boolean) : void
      {
         _SafeStr_9807 = param1;
         refreshOwnerMode();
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
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6679 = "_-f16"
 * @identifier _SafeStr_6927 = "_-v1S"
 * @identifier _SafeStr_6981 = "_-92S"
 * @identifier _SafeStr_9807 = "_-D1J"
 */
