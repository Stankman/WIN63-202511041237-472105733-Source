package com.sulake.habbo.avatar.animation
{
   public class AddDataContainer
   {
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_8767:String;
      
      private var _SafeStr_2835:String;
      
      private var _SafeStr_9370:String;
      
      private var _SafeStr_7248:Number = 1;
      
      public function AddDataContainer(param1:XML)
      {
         super();
         _SafeStr_2485 = String(param1.@id);
         _SafeStr_8767 = String(param1.@align);
         _SafeStr_2835 = String(param1.@base);
         _SafeStr_9370 = String(param1.@ink);
         var _loc2_:String = String(param1.@blend);
         if(_loc2_.length > 0)
         {
            _SafeStr_7248 = Number(_loc2_);
            if(_SafeStr_7248 > 1)
            {
               _SafeStr_7248 /= 100;
            }
         }
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get align() : String
      {
         return _SafeStr_8767;
      }
      
      public function get base() : String
      {
         return _SafeStr_2835;
      }
      
      public function get ink() : String
      {
         return _SafeStr_9370;
      }
      
      public function get blend() : Number
      {
         return _SafeStr_7248;
      }
      
      public function get isBlended() : Boolean
      {
         return _SafeStr_7248 != 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2835 = "_-G9"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_8767 = "_-e1c"
 * @identifier _SafeStr_9370 = "_-G2A"
 */
