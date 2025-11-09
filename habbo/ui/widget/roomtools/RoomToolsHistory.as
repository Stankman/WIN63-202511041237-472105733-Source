package com.sulake.habbo.ui.widget.roomtools
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.handler.RoomToolsWidgetHandler;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class RoomToolsHistory
   {
      
      private static const PADDING:int = 5;
      
      private static const SPACING:int = 2;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6562:RoomToolsWidgetHandler;
      
      private var _items:Vector.<_SafeCls_5986> = new Vector.<_SafeCls_5986>();
      
      public function RoomToolsHistory(param1:_SafeCls_4295, param2:_SafeCls_55, param3:RoomToolsWidgetHandler)
      {
         super();
         _SafeStr_6562 = param3;
         _assets = param2;
         _windowManager = param1;
         _window = param1.buildFromXML(param2.getAssetByName("room_tools_history_xml").content as XML) as _SafeCls_5986;
      }
      
      public function populate(param1:Vector.<_SafeCls_1994>) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:_SafeCls_5986 = null;
         for each(var _loc4_ in param1)
         {
            _loc2_ = _windowManager.buildFromXML(_assets.getAssetByName("room_tools_history_item_xml").content as XML) as _SafeCls_5986;
            _window.addChild(_loc2_);
            _loc2_.findChildByName("room_name").caption = _loc4_.roomName;
            if(_loc3_)
            {
               _loc2_.y = _loc3_.bottom + 2;
            }
            else
            {
               _loc2_.y = 5;
            }
            _loc2_.x = 5;
            _loc2_.id = _loc4_.flatId;
            _loc2_.procedure = onClick;
            _loc3_ = _loc2_;
            _items.push(_loc2_);
         }
         if(_loc3_)
         {
            _window.height = _loc3_.bottom + 2 * 5;
         }
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _items)
         {
            _loc1_.procedure = null;
            _loc1_.dispose();
         }
         _items = null;
         _windowManager = null;
         _SafeStr_6562 = null;
         _assets = null;
         _window.dispose();
         _window = null;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_6562.goToPrivateRoom(param2.id);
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
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_6562 = "_-61m"
 */
