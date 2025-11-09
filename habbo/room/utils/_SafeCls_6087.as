package com.sulake.habbo.room.utils
{
   import com.sulake.room.object.IRoomObjectController;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6087
   {
      
      private var _SafeStr_6981:IRoomObjectController;
      
      private var _SafeStr_9643:Boolean;
      
      public function _SafeCls_6087(param1:IRoomObjectController, param2:Boolean)
      {
         super();
         _SafeStr_6981 = param1;
         _SafeStr_9643 = param2;
      }
      
      public function get object() : IRoomObjectController
      {
         return _SafeStr_6981;
      }
      
      public function get groupBadge() : Boolean
      {
         return _SafeStr_9643;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6087 = "_-02t"
 * @identifier _SafeStr_6981 = "_-92S"
 * @identifier _SafeStr_9643 = "_-V1s"
 */
