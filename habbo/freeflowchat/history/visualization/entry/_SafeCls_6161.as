package com.sulake.habbo.freeflowchat.history.visualization.entry
{
   import flash.display.Bitmap;
   
   public class _SafeCls_6161 extends Bitmap
   {
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_9591:Boolean;
      
      private var _userName:String;
      
      public function _SafeCls_6161()
      {
         super();
      }
      
      public function get canIgnore() : Boolean
      {
         return _SafeStr_9591;
      }
      
      public function set canIgnore(param1:Boolean) : void
      {
         _SafeStr_9591 = param1;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_2533 = param1;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function set roomId(param1:int) : void
      {
         _SafeStr_2585 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6161 = "_-H1D"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_9591 = "_-m1K"
 */
