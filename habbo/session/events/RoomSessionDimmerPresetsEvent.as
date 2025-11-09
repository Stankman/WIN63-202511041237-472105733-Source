package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionDimmerPresetsEvent extends RoomSessionEvent
   {
      
      public static const ROOM_DIMMER_PRESETS:String = "RSDPE_PRESETS";
      
      private var _SafeStr_3436:int = 0;
      
      private var _SafeStr_2325:Array = [];
      
      private var _SafeStr_2515:int;
      
      private var _SafeStr_3728:Boolean;
      
      public function RoomSessionDimmerPresetsEvent(param1:String, param2:IRoomSession, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get selectedPresetId() : int
      {
         return _SafeStr_3436;
      }
      
      public function get presetCount() : int
      {
         return _SafeStr_2325.length;
      }
      
      public function set selectedPresetId(param1:int) : void
      {
         _SafeStr_3436 = param1;
      }
      
      public function get itemId() : int
      {
         return _SafeStr_2515;
      }
      
      public function set itemId(param1:int) : void
      {
         _SafeStr_2515 = param1;
      }
      
      public function get isOn() : Boolean
      {
         return _SafeStr_3728;
      }
      
      public function set isOn(param1:Boolean) : void
      {
         _SafeStr_3728 = param1;
      }
      
      public function storePreset(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:RoomSessionDimmerPresetsEventPresetItem = new RoomSessionDimmerPresetsEventPresetItem(param1,param2,param3,param4);
         _SafeStr_2325[param1 - 1] = _loc5_;
      }
      
      public function getPreset(param1:int) : RoomSessionDimmerPresetsEventPresetItem
      {
         if(param1 < 0 || param1 >= _SafeStr_2325.count)
         {
            return null;
         }
         return _SafeStr_2325[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2325 = "_-Y1y"
 * @identifier _SafeStr_2515 = "_-JT"
 * @identifier _SafeStr_3436 = "_-c13"
 * @identifier _SafeStr_3728 = "_-v1s"
 */
