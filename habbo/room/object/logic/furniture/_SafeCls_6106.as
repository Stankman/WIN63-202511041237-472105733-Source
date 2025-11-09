package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectFloorHoleEvent;
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class _SafeCls_6106 extends FurnitureMultiStateLogic
   {
      
      private static const STATE_HOLE:int = 0;
      
      private var _SafeStr_8156:int = -1;
      
      private var _SafeStr_6704:Vector3d = null;
      
      public function _SafeCls_6106()
      {
         super();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_8156 == 0)
         {
            eventDispatcher.dispatchEvent(new RoomObjectFloorHoleEvent("ROFHO_REMOVE_HOLE",object));
         }
         super.dispose();
      }
      
      override public function getEventTypes() : Array
      {
         var _loc1_:Array = ["ROFHO_ADD_HOLE","ROFHO_REMOVE_HOLE"];
         return getAllEventTypes(super.getEventTypes(),_loc1_);
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         var _loc4_:RoomObjectDataUpdateMessage = null;
         var _loc3_:int = 0;
         var _loc2_:IVector3d = null;
         super.processUpdateMessage(param1);
         if(object != null)
         {
            _loc4_ = param1 as RoomObjectDataUpdateMessage;
            if(_loc4_ != null)
            {
               _loc3_ = int(object.getState(0));
               handleStateUpdate(_loc3_);
            }
            _loc2_ = object.getLocation();
            if(_SafeStr_6704 == null)
            {
               _SafeStr_6704 = new Vector3d();
            }
            else if(_loc2_.x != _SafeStr_6704.x || _loc2_.y != _SafeStr_6704.y)
            {
               if(_SafeStr_8156 == 0)
               {
                  if(eventDispatcher != null)
                  {
                     eventDispatcher.dispatchEvent(new RoomObjectFloorHoleEvent("ROFHO_ADD_HOLE",object));
                  }
               }
            }
            _SafeStr_6704.assign(_loc2_);
         }
      }
      
      private function handleStateUpdate(param1:int) : void
      {
         if(param1 != _SafeStr_8156)
         {
            if(eventDispatcher != null)
            {
               if(param1 == 0)
               {
                  eventDispatcher.dispatchEvent(new RoomObjectFloorHoleEvent("ROFHO_ADD_HOLE",object));
               }
               else if(_SafeStr_8156 == 0)
               {
                  eventDispatcher.dispatchEvent(new RoomObjectFloorHoleEvent("ROFHO_REMOVE_HOLE",object));
               }
            }
            _SafeStr_8156 = param1;
         }
      }
      
      private function handleAutomaticStateUpdate() : void
      {
         var _loc3_:IRoomObjectModel = null;
         var _loc2_:Number = NaN;
         var _loc4_:int = 0;
         var _loc1_:IRoomObject = object;
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.getModel();
            if(_loc3_ != null)
            {
               _loc2_ = Number(_loc3_.getNumber("furniture_automatic_state_index"));
               if(!isNaN(_loc2_))
               {
                  _loc4_ = _loc2_;
                  _loc4_ = _loc4_ % 2;
                  handleStateUpdate(_loc4_);
               }
            }
         }
      }
      
      override public function update(param1:int) : void
      {
         super.update(param1);
         handleAutomaticStateUpdate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6106 = "_-zg"
 * @identifier _SafeStr_6704 = "_-ef"
 * @identifier _SafeStr_8156 = "_-42h"
 */
