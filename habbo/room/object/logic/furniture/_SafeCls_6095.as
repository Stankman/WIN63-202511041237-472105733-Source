package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.habbo.room.object.data._SafeCls_2044;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class _SafeCls_6095 extends FurnitureMultiStateLogic
   {
      
      private var _SafeStr_9254:int = 0;
      
      private var _SafeStr_9535:Number = 0;
      
      private var _SafeStr_7840:int = 0;
      
      public function _SafeCls_6095()
      {
         super();
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:RoomObjectDataUpdateMessage = param1 as RoomObjectDataUpdateMessage;
         if(_loc2_ != null)
         {
            handleDataUpdateMessage(_loc2_);
            return;
         }
         super.processUpdateMessage(param1);
      }
      
      private function handleDataUpdateMessage(param1:RoomObjectDataUpdateMessage) : void
      {
         var _loc4_:int = param1.state / 1000;
         var _loc2_:int = param1.state % 1000;
         if(_loc2_ == 0)
         {
            _SafeStr_7840 = 0;
            var _loc3_:_SafeCls_2044 = new _SafeCls_2044();
            null.setString(String(_loc4_));
            param1 = new RoomObjectDataUpdateMessage(_loc4_,null,param1.extra);
            super.processUpdateMessage(param1);
         }
         else
         {
            _SafeStr_9254 = _loc4_;
            _SafeStr_9535 = param1.extra;
            _SafeStr_7840 = lastUpdateTime + _loc2_;
         }
      }
      
      override public function update(param1:int) : void
      {
         if(_SafeStr_7840 > 0 && param1 >= _SafeStr_7840)
         {
            _SafeStr_7840 = 0;
            var _loc2_:_SafeCls_2044 = new _SafeCls_2044();
            null.setString(String(_SafeStr_9254));
            var _loc3_:RoomObjectDataUpdateMessage = new RoomObjectDataUpdateMessage(_SafeStr_9254,null,_SafeStr_9535);
            super.processUpdateMessage(null);
         }
         super.update(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2044 = "_-K1o"
 * @identifier _SafeCls_6095 = "_-t1g"
 * @identifier _SafeStr_7840 = "_-c"
 * @identifier _SafeStr_9254 = "_-92n"
 * @identifier _SafeStr_9535 = "_-ss"
 */
