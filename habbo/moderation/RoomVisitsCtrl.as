package com.sulake.habbo.moderation
{
   import _SafePkg_301._SafeCls_1986;
   import _SafePkg_301._SafeCls_2107;
   import _SafePkg_329._SafeCls_1201;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RoomVisitsCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static var ROOM_ROW_POOL_MAX_SIZE:int = 200;
      
      private static var ROOM_ROW_POOL:Array = [];
      
      private var _main:ModerationManager;
      
      private var _frame:_SafeCls_6138;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_2533:int;
      
      private var _rooms:Array;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7724:_SafeCls_5986;
      
      private var _SafeStr_7255:Timer;
      
      private var _SafeStr_8423:Array = [];
      
      public function RoomVisitsCtrl(param1:ModerationManager, param2:int)
      {
         super();
         _main = param1;
         _SafeStr_2533 = param2;
      }
      
      public static function getFormattedTime(param1:int, param2:int) : String
      {
         return padToTwoDigits(param1) + ":" + padToTwoDigits(param2);
      }
      
      public static function padToTwoDigits(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : "" + param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _SafeStr_7255 = new Timer(300,1);
         _SafeStr_7255.addEventListener("timer",onResizeTimer);
         _main.messageHandler.addRoomVisitsListener(this);
         _main.connection.send(new _SafeCls_1201(_SafeStr_2533));
         _frame = _SafeCls_6138(_main.getXmlWindow("roomvisits_frame"));
         _SafeStr_2134 = IItemListWindow(_frame.findChildByName("visits_list"));
         _SafeStr_7724 = _SafeStr_2134.getListItemAt(0) as _SafeCls_5986;
         _SafeStr_2134.removeListItems();
         _frame.procedure = onWindow;
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
      }
      
      public function onRoomVisits(param1:_SafeCls_1986) : void
      {
         if(param1.userId != _SafeStr_2533)
         {
            return;
         }
         if(_disposed)
         {
            return;
         }
         this._rooms = param1.rooms;
         _frame.caption = "Room visits: " + param1.userName;
         populate();
         onResizeTimer(null);
         _frame.visible = true;
         _main.messageHandler.removeRoomVisitsListener(this);
      }
      
      public function getType() : int
      {
         return 6;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_2533;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _frame;
      }
      
      private function populate() : void
      {
         var _loc2_:* = null;
         var _loc1_:* = true;
         for each(_loc2_ in _rooms)
         {
            populateRoomRow(_loc2_,_loc1_);
            _loc1_ = !_loc1_;
         }
      }
      
      private function populateRoomRow(param1:_SafeCls_2107, param2:Boolean) : void
      {
         var _loc4_:_SafeCls_5986 = getRoomRowWindow();
         var _loc3_:uint = param2 ? 4288861930 : 4294967295;
         _loc4_.color = _loc3_;
         var _loc7_:_SafeCls_5959 = _loc4_.findChildByName("room_name_txt");
         _loc7_.caption = param1.roomName;
         new OpenRoomTool(_frame,_main,_loc7_,param1.roomId);
         _loc7_.color = _loc3_;
         var _loc5_:ITextWindow = ITextWindow(_loc4_.findChildByName("time_txt"));
         _loc5_.text = getFormattedTime(param1.enterHour,param1.enterMinute);
         var _loc6_:ITextWindow = ITextWindow(_loc4_.findChildByName("view_room_txt"));
         new OpenRoomInSpectatorMode(_main,_loc6_,param1.roomId);
         _loc6_.color = _loc3_;
         addRoomRowToList(_loc4_,_SafeStr_2134);
      }
      
      private function addRoomRowToList(param1:_SafeCls_5986, param2:IItemListWindow) : void
      {
         param2.addListItem(param1);
         _SafeStr_8423.push(param1);
      }
      
      private function getRoomRowWindow() : _SafeCls_5986
      {
         if(ROOM_ROW_POOL.length > 0)
         {
            return ROOM_ROW_POOL.pop() as _SafeCls_5986;
         }
         return _SafeCls_5986(_SafeStr_7724.clone());
      }
      
      private function storeRoomRowWindow(param1:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:_SafeCls_5959 = null;
         if(ROOM_ROW_POOL.length < ROOM_ROW_POOL_MAX_SIZE)
         {
            _loc3_ = param1.findChildByName("room_name_txt");
            _loc3_.procedure = null;
            _loc2_ = param1.findChildByName("view_room_txt");
            _loc2_.procedure = null;
            param1.width = _SafeStr_7724.width;
            param1.height = _SafeStr_7724.height;
            ROOM_ROW_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onWindow(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_RESIZED" || param2 != _frame)
         {
            return;
         }
         if(!this._SafeStr_7255.running)
         {
            this._SafeStr_7255.reset();
            this._SafeStr_7255.start();
         }
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.parent);
         var _loc5_:_SafeCls_5959 = _loc3_.getChildByName("scroller") as _SafeCls_5959;
         var _loc4_:* = _SafeStr_2134.scrollableRegion.height > _SafeStr_2134.height;
         if(_loc5_.visible)
         {
            if(!_loc4_)
            {
               _loc5_.visible = false;
               _SafeStr_2134.width += 17;
            }
         }
         else if(_loc4_)
         {
            _loc5_.visible = true;
            _SafeStr_2134.width -= 17;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_2134 != null)
         {
            _SafeStr_2134.removeListItems();
            _SafeStr_2134.dispose();
            _SafeStr_2134 = null;
         }
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _main = null;
         if(_SafeStr_7255 != null)
         {
            _SafeStr_7255.stop();
            _SafeStr_7255.removeEventListener("timer",onResizeTimer);
            _SafeStr_7255 = null;
         }
         for each(var _loc1_ in _SafeStr_8423)
         {
            storeRoomRowWindow(null);
         }
         if(_SafeStr_7724 != null)
         {
            _SafeStr_7724.dispose();
            _SafeStr_7724 = null;
         }
         _SafeStr_8423 = [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1201 = "_-Vu"
 * @identifier _SafeCls_1986 = "_-J2C"
 * @identifier _SafeCls_2107 = "_-e2"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_301 = "_-AE"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_7255 = "_-M"
 * @identifier _SafeStr_7724 = "_-N1H"
 * @identifier _SafeStr_8423 = "_-41r"
 */
