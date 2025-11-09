package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectFurnitureActionEvent;
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class FurnitureSoundMachineLogic extends FurnitureMultiStateLogic
   {
      
      private var _SafeStr_8798:Boolean;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_8156:int = -1;
      
      public function FurnitureSoundMachineLogic()
      {
         super();
      }
      
      override public function getEventTypes() : Array
      {
         var _loc1_:Array = ["ROFCAE_SOUND_MACHINE_START","ROFCAE_SOUND_MACHINE_STOP","ROFCAE_SOUND_MACHINE_DISPOSE","ROFCAE_SOUND_MACHINE_INIT"];
         return getAllEventTypes(super.getEventTypes(),_loc1_);
      }
      
      override public function dispose() : void
      {
         requestDispose();
         super.dispose();
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         var _loc3_:RoomObjectDataUpdateMessage = null;
         var _loc2_:int = 0;
         super.processUpdateMessage(param1);
         if(object == null)
         {
            return;
         }
         if(object.getModelController().getNumber("furniture_real_room_object") == 1)
         {
            if(!_SafeStr_4000)
            {
               requestInitialize();
            }
            _loc3_ = param1 as RoomObjectDataUpdateMessage;
            if(_loc3_ == null)
            {
               return;
            }
            _loc2_ = int(object.getState(0));
            if(_loc2_ != _SafeStr_8156)
            {
               _SafeStr_8156 = _loc2_;
               if(_loc2_ == 1)
               {
                  requestPlayList();
               }
               else if(_loc2_ == 0)
               {
                  requestStopPlaying();
               }
            }
         }
      }
      
      private function requestInitialize() : void
      {
         if(object == null || eventDispatcher == null)
         {
            return;
         }
         _SafeStr_8798 = true;
         var _loc1_:RoomObjectFurnitureActionEvent = new RoomObjectFurnitureActionEvent("ROFCAE_SOUND_MACHINE_INIT",object);
         eventDispatcher.dispatchEvent(_loc1_);
         _SafeStr_4000 = true;
      }
      
      private function requestPlayList() : void
      {
         if(object == null || eventDispatcher == null)
         {
            return;
         }
         _SafeStr_8798 = true;
         var _loc1_:RoomObjectFurnitureActionEvent = new RoomObjectFurnitureActionEvent("ROFCAE_SOUND_MACHINE_START",object);
         eventDispatcher.dispatchEvent(_loc1_);
      }
      
      private function requestStopPlaying() : void
      {
         if(object == null || eventDispatcher == null)
         {
            return;
         }
         var _loc1_:RoomObjectFurnitureActionEvent = new RoomObjectFurnitureActionEvent("ROFCAE_SOUND_MACHINE_STOP",object);
         eventDispatcher.dispatchEvent(_loc1_);
      }
      
      private function requestDispose() : void
      {
         if(!_SafeStr_8798)
         {
            return;
         }
         var _loc1_:RoomObjectFurnitureActionEvent = new RoomObjectFurnitureActionEvent("ROFCAE_SOUND_MACHINE_DISPOSE",object);
         eventDispatcher.dispatchEvent(_loc1_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_8156 = "_-42h"
 * @identifier _SafeStr_8798 = "_-H1P"
 */
