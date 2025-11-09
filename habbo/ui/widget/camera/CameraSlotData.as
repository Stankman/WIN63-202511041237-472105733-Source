package com.sulake.habbo.ui.widget.camera
{
   import flash.display.BitmapData;
   
   public class CameraSlotData
   {
      
      public var image:BitmapData;
      
      private var _SafeStr_2294:Date;
      
      public var isEmpty:Boolean;
      
      public function CameraSlotData()
      {
         super();
      }
      
      public function setDate(param1:Date) : void
      {
         _SafeStr_2294 = param1;
      }
      
      public function get dateString() : String
      {
         return _SafeStr_2294.date + "/" + (_SafeStr_2294.month + 1) + "/" + _SafeStr_2294.getFullYear() + " " + _SafeStr_2294.getHours() + ":" + addLeadingZero(_SafeStr_2294.getMinutes());
      }
      
      private function addLeadingZero(param1:int) : String
      {
         var _loc2_:String = param1.toString();
         if(_loc2_.length == 1)
         {
            _loc2_ = "0" + _loc2_;
         }
         return _loc2_;
      }
      
      public function getDateTimestamp() : int
      {
         return _SafeStr_2294.time;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2294 = "_-R0"
 */
