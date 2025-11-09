package com.sulake.habbo.ui.handler
{
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.object.data._SafeCls_2109;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.highscore.HighScoreDisplayWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class _SafeCls_6199 implements IRoomWidgetHandler
   {
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_6541:HighScoreDisplayWidget = null;
      
      private var _SafeStr_7341:RoomEngineObjectEvent = null;
      
      public function _SafeCls_6199()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get type() : String
      {
         return "RWE_HIGH_SCORE_DISPLAY";
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function set widget(param1:HighScoreDisplayWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _container.addUpdateListener(this);
      }
      
      public function dispose() : void
      {
         if(_container)
         {
            _container.removeUpdateListener(this);
         }
         _SafeStr_2472 = true;
         _container = null;
         _SafeStr_6541 = null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RETWE_REQUEST_HIGH_SCORE_DISPLAY","RETWE_REQUEST_HIDE_HIGH_SCORE_DISPLAY"];
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc4_:RoomEngineObjectEvent = null;
         var _loc2_:IRoomObject = null;
         var _loc5_:IRoomObjectModel = null;
         var _loc3_:_SafeCls_2109 = null;
         if(disposed || param1 == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "RETWE_REQUEST_HIGH_SCORE_DISPLAY":
               _loc4_ = RoomEngineObjectEvent(param1);
               _loc2_ = _container.roomEngine.getRoomObject(_loc4_.roomId,_loc4_.objectId,_loc4_.category);
               if(_loc2_ != null)
               {
                  _loc5_ = _loc2_.getModel();
                  if(_loc5_ != null)
                  {
                     _loc3_ = new _SafeCls_2109();
                     _loc3_.initializeFromRoomObjectModel(_loc5_);
                     _SafeStr_6541.open(_loc4_.objectId,_loc4_.roomId,_loc3_);
                  }
                  _SafeStr_7341 = _loc4_;
               }
               break;
            case "RETWE_REQUEST_HIDE_HIGH_SCORE_DISPLAY":
               _loc4_ = RoomEngineObjectEvent(param1);
               if(_loc4_.roomId == _SafeStr_6541.roomId && _loc4_.objectId == _SafeStr_6541.roomObjId)
               {
                  _SafeStr_6541.close();
               }
         }
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function update() : void
      {
         var _loc1_:IRoomObject = null;
         var _loc2_:Point = null;
         if(_SafeStr_7341 && _SafeStr_6541.isOpen && _SafeStr_6541.roomId == _SafeStr_7341.roomId && _SafeStr_6541.roomObjId == _SafeStr_7341.objectId)
         {
            _loc1_ = _container.roomEngine.getRoomObject(_SafeStr_7341.roomId,_SafeStr_7341.objectId,_SafeStr_7341.category);
            if(_loc1_ != null)
            {
               _loc2_ = _container.roomEngine.getRoomObjectScreenLocation(_SafeStr_7341.roomId,_SafeStr_7341.objectId,_SafeStr_7341.category);
               if(_loc2_ != null)
               {
                  _SafeStr_6541.setRelativePositionToRoomObjectAt(_loc2_.x,_loc2_.y);
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2109 = "_-kd"
 * @identifier _SafeCls_6199 = "_-p1u"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7341 = "_-eg"
 */
