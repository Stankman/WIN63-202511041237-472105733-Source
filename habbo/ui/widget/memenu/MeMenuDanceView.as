package com.sulake.habbo.ui.widget.memenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDanceMessage;
   
   public class MeMenuDanceView implements IMeMenuView
   {
      
      private var _SafeStr_6541:MeMenuWidget;
      
      private var _window:_SafeCls_5986;
      
      public function MeMenuDanceView()
      {
         super();
      }
      
      public function init(param1:MeMenuWidget, param2:String) : void
      {
         _SafeStr_6541 = param1;
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc7_:int = 0;
         var _loc5_:Boolean = false;
         var _loc2_:_SafeCls_5959 = null;
         var _loc6_:XmlAsset = _SafeStr_6541.assets.getAssetByName("memenu_dance") as XmlAsset;
         if(_loc6_)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc6_.content as XML) as _SafeCls_5986;
         }
         if(_window == null)
         {
            throw new Error("Failed to construct dance view window from XML!");
         }
         _window.name = param1;
         var _loc3_:Array = [];
         _loc3_.push(_window.findChildByName("stop_dancing_button"));
         _loc3_.push(_window.findChildByName("back_btn"));
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_ != null)
            {
               _loc2_.addEventListener("WME_CLICK",onButtonClicked);
            }
         }
         var _loc8_:IItemListWindow = _window.findChildByName("buttonContainer") as IItemListWindow;
         var _loc4_:XmlAsset = _SafeStr_6541.assets.getAssetByName("memenu_dance_button") as XmlAsset;
         if(_loc8_ != null)
         {
            _loc7_ = 1;
            while(_loc7_ <= 4)
            {
               _loc5_ = false;
               if(RoomWidgetDanceMessage._SafeStr_9634.indexOf(_loc7_) >= 0)
               {
                  _loc5_ = _SafeStr_6541.allowHabboClubDances;
               }
               else
               {
                  _loc5_ = true;
               }
               if(_loc5_)
               {
                  _loc2_ = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML) as _SafeCls_5959;
                  _loc2_.name = "dance_" + _loc7_ + "_button";
                  _loc2_.caption = "${widget.memenu.dance" + _loc7_ + "}";
                  _loc2_.addEventListener("WME_CLICK",onButtonClicked);
                  _loc8_.addListItemAt(_loc2_,_loc8_.numListItems - 1);
                  if(_SafeStr_6541.hasEffectOn)
                  {
                     _loc2_.disable();
                  }
                  else
                  {
                     _loc2_.enable();
                  }
               }
               _loc7_++;
            }
         }
         var _loc9_:_SafeCls_5959 = _window.findChildByName("club_info");
         if(_loc9_ != null && _SafeStr_6541.isHabboClubActive)
         {
            _loc9_.visible = false;
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc4_:String;
         switch(_loc4_ = _loc2_.name)
         {
            case "dance_1_button":
            case "dance_2_button":
            case "dance_3_button":
            case "dance_4_button":
               _loc5_ = _loc4_.split("_");
               _loc3_ = parseInt(_loc5_[1]);
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetDanceMessage(_loc3_));
               _SafeStr_6541.isDancing = true;
               _SafeStr_6541.hide();
               HabboTracking.getInstance().trackEventLog("MeMenu","click","dance_start");
               break;
            case "stop_dancing_button":
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetDanceMessage(0));
               _SafeStr_6541.isDancing = false;
               _SafeStr_6541.hide();
               HabboTracking.getInstance().trackEventLog("MeMenu","click","dance_stop");
               break;
            case "back_btn":
               _SafeStr_6541.changeView("me_menu_top_view");
               break;
            default:
               _SafeCls_48.log("Me Menu Dance View: unknown button: " + _loc4_);
         }
      }
      
      public function updateUnseenItemCount(param1:String, param2:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_9634 = "_-dh"
 */
