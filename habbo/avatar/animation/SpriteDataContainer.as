package com.sulake.habbo.avatar.animation
{
   public class SpriteDataContainer implements ISpriteDataContainer
   {
      
      private var _SafeStr_8191:_SafeCls_6183;
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_9370:int;
      
      private var _SafeStr_9588:String;
      
      private var _SafeStr_9458:Boolean;
      
      private var _SafeStr_9524:Boolean;
      
      private var _SafeStr_8974:Array;
      
      private var _SafeStr_9072:Array;
      
      private var _SafeStr_8698:Array;
      
      public function SpriteDataContainer(param1:_SafeCls_6183, param2:XML)
      {
         super();
         _SafeStr_8191 = param1;
         _SafeStr_2485 = String(param2.@id);
         _SafeStr_9370 = parseInt(param2.@ink);
         _SafeStr_9588 = String(param2.@member);
         _SafeStr_9524 = Boolean(parseInt(param2.@staticY));
         _SafeStr_9458 = Boolean(parseInt(param2.@directions));
         _SafeStr_8974 = [];
         _SafeStr_9072 = [];
         _SafeStr_8698 = [];
         for each(var _loc3_ in param2.direction)
         {
            var _loc4_:int = parseInt(_loc3_.@id);
            _SafeStr_8974[0] = parseInt(_loc3_.@dx);
            _SafeStr_9072[0] = parseInt(_loc3_.@dy);
            _SafeStr_8698[0] = parseInt(_loc3_.@dz);
         }
      }
      
      public function getDirectionOffsetX(param1:int) : int
      {
         if(param1 < _SafeStr_8974.length)
         {
            return _SafeStr_8974[param1];
         }
         return 0;
      }
      
      public function getDirectionOffsetY(param1:int) : int
      {
         if(param1 < _SafeStr_9072.length)
         {
            return _SafeStr_9072[param1];
         }
         return 0;
      }
      
      public function getDirectionOffsetZ(param1:int) : int
      {
         if(param1 < _SafeStr_8698.length)
         {
            return _SafeStr_8698[param1];
         }
         return 0;
      }
      
      public function get animation() : _SafeCls_6183
      {
         return _SafeStr_8191;
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get ink() : int
      {
         return _SafeStr_9370;
      }
      
      public function get member() : String
      {
         return _SafeStr_9588;
      }
      
      public function get hasDirections() : Boolean
      {
         return _SafeStr_9458;
      }
      
      public function get hasStaticY() : Boolean
      {
         return _SafeStr_9524;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6183 = "_-X"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_8191 = "_-S1F"
 * @identifier _SafeStr_8698 = "_-I2Q"
 * @identifier _SafeStr_8974 = "_-TP"
 * @identifier _SafeStr_9072 = "_-71Q"
 * @identifier _SafeStr_9370 = "_-G2A"
 * @identifier _SafeStr_9458 = "_-JV"
 * @identifier _SafeStr_9524 = "_-m1i"
 * @identifier _SafeStr_9588 = "_-E2z"
 */
