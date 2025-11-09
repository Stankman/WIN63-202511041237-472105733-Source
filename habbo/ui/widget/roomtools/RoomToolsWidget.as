package com.sulake.habbo.ui.widget.roomtools
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.RoomToolsWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.chatinput.RoomChatInputWidget;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RoomToolsWidget extends RoomWidgetBase
   {
      
      private static const ROOM_HISTORY_MAX_LENGTH:int = 10;
      
      private static var _SafeStr_8321:int;
      
      private static var _visitedRooms:Vector.<_SafeCls_1994> = new Vector.<_SafeCls_1994>();
      
      private var _currentRoomName:String = "";
      
      private var _SafeStr_6638:RoomToolsToolbarCtrl;
      
      private var _SafeStr_7092:RoomToolsInfoCtrl;
      
      private var _SafeStr_6547:IRoomDesktop;
      
      private var _SafeStr_8003:_SafeCls_4303;
      
      private var _SafeStr_7434:Timer;
      
      public function RoomToolsWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:RoomUI)
      {
         super(param1,param2,param3,param4.localization);
         handler.widget = this;
         _SafeStr_6547 = param4.desktop;
         _SafeStr_8003 = param4.freeFlowChat;
         _SafeStr_7092 = new RoomToolsInfoCtrl(this,param2,param3);
         _SafeStr_6638 = new RoomToolsToolbarCtrl(this,param2,param3);
         _SafeStr_6638.updateRoomHistoryButtons();
         _SafeStr_6638.setChatHistoryButton(!_SafeStr_8003 || !_SafeStr_8003.isDisabledInPreferences);
         var _loc5_:String = param4.getProperty("camera.launch.ui.position");
         _SafeStr_6638.setCameraButton(handler.container.sessionDataManager.isPerkAllowed("CAMERA") && (StringUtil.isBlank(_loc5_) || _loc5_ == "room-menu"));
         _SafeStr_6638.setLikeButton(handler.canRate);
         _SafeStr_6638.setCollapsed(handler.sessionDataManager.isNoob || !(handler.sessionDataManager.uiFlags & 2));
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7434)
         {
            _SafeStr_7434.stop();
            _SafeStr_7434 = null;
         }
         if(_SafeStr_6638)
         {
            _SafeStr_6638.dispose();
            _SafeStr_6638 = null;
         }
         if(_SafeStr_7092)
         {
            _SafeStr_7092.dispose();
            _SafeStr_7092 = null;
         }
         _SafeStr_8003 = null;
         _SafeStr_6547 = null;
         super.dispose();
      }
      
      public function updateRoomData(param1:_SafeCls_1994) : void
      {
         for each(var _loc2_ in _visitedRooms)
         {
            if(_loc2_.flatId == param1.flatId)
            {
               _loc2_.roomName = param1.roomName;
            }
         }
      }
      
      public function storeRoomData(param1:_SafeCls_1994) : void
      {
         for each(var _loc2_ in _visitedRooms)
         {
            if(_loc2_.flatId == param1.flatId)
            {
               return;
            }
         }
         _visitedRooms.push(param1);
         if(_visitedRooms.length > 10)
         {
            _visitedRooms.shift();
         }
         _SafeStr_8321 = _visitedRooms.length - 1;
         if(_SafeStr_6638)
         {
            _SafeStr_6638.setLikeButton(handler.canRate);
         }
      }
      
      public function showRoomInfo(param1:Boolean, param2:String, param3:String, param4:Array) : void
      {
         if(!_SafeStr_7092)
         {
            return;
         }
         _currentRoomName = param2;
         _SafeStr_7092.showRoomInfo(param1,param2,param3,param4);
      }
      
      public function enterNewRoom(param1:int) : void
      {
         if(!_SafeStr_6638 || !_SafeStr_7092)
         {
            return;
         }
         var _loc3_:int = 0;
         for each(var _loc2_ in _visitedRooms)
         {
            if(_loc2_.flatId == param1)
            {
               _SafeStr_8321 = _loc3_;
            }
            _loc3_++;
         }
         _SafeStr_6638.disableRoomHistoryButtons();
         if(_SafeStr_7434 != null)
         {
            _SafeStr_7434.stop();
         }
         _SafeStr_7434 = new Timer(2000,1);
         _SafeStr_7434.addEventListener("timer",roomButtonTimerEventHandler);
         _SafeStr_7434.start();
         _SafeStr_7092.setElementVisible("tags",true);
      }
      
      private function roomButtonTimerEventHandler(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         if(_loc2_)
         {
            _loc2_.stop();
            _loc2_.removeEventListener("timer",roomButtonTimerEventHandler);
         }
         if(_SafeStr_6638)
         {
            _SafeStr_6638.updateRoomHistoryButtons();
         }
      }
      
      public function setCollapsed(param1:Boolean) : void
      {
         if(_SafeStr_6638)
         {
            _SafeStr_6638.setCollapsed(param1);
         }
         if(_SafeStr_7092)
         {
            _SafeStr_7092.setToolbarCollapsed(param1);
         }
      }
      
      public function get handler() : RoomToolsWidgetHandler
      {
         return _SafeStr_6562 as RoomToolsWidgetHandler;
      }
      
      public function getIconLocation(param1:String) : _SafeCls_5959
      {
         return _SafeStr_6638.window.findChildByName(param1);
      }
      
      public function getWidgetAreaWidth() : int
      {
         return _SafeStr_6638 ? _SafeStr_6638.right : 0;
      }
      
      public function getChatInputY() : int
      {
         if(!_SafeStr_6547)
         {
            return 0;
         }
         var _loc1_:RoomChatInputWidget = _SafeStr_6547.getWidget("RWE_CHAT_INPUT_WIDGET") as RoomChatInputWidget;
         if(!_loc1_)
         {
            return 0;
         }
         return _loc1_.getChatInputY();
      }
      
      public function getRoomToolbarRight() : int
      {
         return _SafeStr_6638 ? _SafeStr_6638.right : 0;
      }
      
      public function goToNextRoom() : void
      {
         var _loc1_:* = _SafeStr_8321 + 1;
         var _loc2_:int = int(_visitedRooms.length);
         if(_loc1_ > _loc2_)
         {
            _loc1_ = _loc2_;
         }
         handler.goToPrivateRoom(_visitedRooms[_loc1_].flatId);
         _SafeStr_6638.disableRoomHistoryButtons();
      }
      
      public function goToPreviousRoom() : void
      {
         var _loc1_:int = _SafeStr_8321 - 1;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         handler.goToPrivateRoom(_visitedRooms[_loc1_].flatId);
         _SafeStr_6638.disableRoomHistoryButtons();
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _SafeStr_8003;
      }
      
      public function get visitedRooms() : Vector.<_SafeCls_1994>
      {
         return _visitedRooms;
      }
      
      public function get currentRoomIndex() : int
      {
         return _SafeStr_8321;
      }
      
      public function get currentRoomName() : String
      {
         return _currentRoomName;
      }
      
      override public function release() : void
      {
         _SafeStr_6638.release();
         _SafeStr_6638.visible = false;
         _SafeStr_7092.hide();
         _SafeStr_8003.visible = false;
         super.release();
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
         _SafeStr_6547 = param1;
         _SafeStr_6638.visible = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_6547 = "_-W1z"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6638 = "_-b1A"
 * @identifier _SafeStr_7092 = "_-91h"
 * @identifier _SafeStr_7434 = "_-h10"
 * @identifier _SafeStr_8003 = "_-C1F"
 * @identifier _SafeStr_8321 = "_-I28"
 */
