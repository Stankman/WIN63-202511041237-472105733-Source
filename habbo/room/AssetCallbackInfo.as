package com.sulake.habbo.room
{
   public class AssetCallbackInfo
   {
      
      private var _SafeStr_2485:int;
      
      private var _listeners:Vector.<_SafeCls_5993>;
      
      public function AssetCallbackInfo(param1:int)
      {
         super();
         this._SafeStr_2485 = param1;
         this._listeners = new Vector.<_SafeCls_5993>();
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get listeners() : Vector.<_SafeCls_5993>
      {
         return _listeners;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
