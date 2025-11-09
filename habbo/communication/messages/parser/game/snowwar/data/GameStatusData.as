package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_58;
   
   public class GameStatusData
   {
      
      private var _SafeStr_3062:int;
      
      private var _SafeStr_3153:int;
      
      private var _SafeStr_2873:_SafeCls_58;
      
      public function GameStatusData(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function get turn() : int
      {
         return _SafeStr_3062;
      }
      
      public function get checksum() : int
      {
         return _SafeStr_3153;
      }
      
      public function get events() : _SafeCls_58
      {
         return _SafeStr_2873;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_3062 = param1.readInteger();
         _SafeStr_3153 = param1.readInteger();
         _SafeStr_2873 = new _SafeCls_58();
         var _loc2_:int = param1.readInteger();
         var _loc5_:int = 0;
         while(0 < _loc2_)
         {
            var _loc6_:int = param1.readInteger();
            var _loc8_:Array = [];
            var _loc7_:int = 0;
            _SafeStr_2873.add(0,null);
            _loc5_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2873 = "_-7U"
 * @identifier _SafeStr_3062 = "_-nD"
 * @identifier _SafeStr_3153 = "_-t1O"
 */
