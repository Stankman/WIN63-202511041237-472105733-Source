package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.habbo.room.object.data._SafeCls_2121;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import flash.utils.getTimer;
   
   public class _SafeCls_6109 extends FurnitureMultiStateLogic
   {
      
      private static const UPDATE_INTERVAL:int = 33;
      
      private static const MAX_UPDATE_TIME:int = 1000;
      
      private var _SafeStr_2812:int = 0;
      
      private var _lastUpdate:int = 0;
      
      private var _SafeStr_8024:int = 33;
      
      public function _SafeCls_6109()
      {
         super();
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         var _loc2_:_SafeCls_2121 = null;
         super.processUpdateMessage(param1);
         var _loc3_:RoomObjectDataUpdateMessage = param1 as RoomObjectDataUpdateMessage;
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.data as _SafeCls_2121;
            if(_loc2_ != null)
            {
               updateTotal(_loc2_.result);
            }
         }
      }
      
      private function get currentTotal() : int
      {
         return int(object.getModelController().getNumber("furniture_vote_counter_count"));
      }
      
      private function updateTotal(param1:int) : void
      {
         _SafeStr_2812 = param1;
         if(_lastUpdate == 0)
         {
            object.getModelController().setNumber("furniture_vote_counter_count",param1);
            _lastUpdate = getTimer();
            return;
         }
         if(_SafeStr_2812 != currentTotal)
         {
            var _loc2_:int = Math.abs(_SafeStr_2812 - currentTotal);
            _SafeStr_8024 = 33;
            _lastUpdate = getTimer();
         }
      }
      
      override public function update(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.update(param1);
         if(object != null)
         {
            if(currentTotal != _SafeStr_2812 && param1 >= _lastUpdate + _SafeStr_8024)
            {
               _loc2_ = param1 - _lastUpdate;
               _loc3_ = _loc2_ / _SafeStr_8024;
               _loc4_ = 1;
               if(_SafeStr_2812 < currentTotal)
               {
                  _loc4_ = -1;
               }
               if(_loc3_ > _loc4_ * (_SafeStr_2812 - currentTotal))
               {
                  _loc3_ = _loc4_ * (_SafeStr_2812 - currentTotal);
               }
               object.getModelController().setNumber("furniture_vote_counter_count",currentTotal + _loc4_ * _loc3_);
               _lastUpdate = param1 - (_loc2_ - _loc3_ * _SafeStr_8024);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2121 = "_-O10"
 * @identifier _SafeCls_6109 = "_-42V"
 * @identifier _SafeStr_2812 = "_-bx"
 * @identifier _SafeStr_8024 = "_-Yq"
 */
