package com.sulake.core.communication.util
{
   import flash.utils.ByteArray;
   
   public class Short
   {
      
      private var _SafeStr_7854:ByteArray;
      
      public function Short(param1:int)
      {
         super();
         _SafeStr_7854 = new ByteArray();
         _SafeStr_7854.writeShort(param1);
         _SafeStr_7854.position = 0;
      }
      
      public function get value() : int
      {
         var _loc1_:int = 0;
         _SafeStr_7854.position = 0;
         if(_SafeStr_7854.bytesAvailable)
         {
            _loc1_ = _SafeStr_7854.readShort();
            _SafeStr_7854.position = 0;
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7854 = "_-i1f"
 */
