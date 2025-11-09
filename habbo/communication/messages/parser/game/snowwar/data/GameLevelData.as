package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class GameLevelData
   {
      
      private var _width:int;
      
      private var _SafeStr_2160:int;
      
      private var _SafeStr_2242:String;
      
      private var _SafeStr_2878:Array = [];
      
      public function GameLevelData(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
      
      public function get heightMap() : String
      {
         return _SafeStr_2242;
      }
      
      public function get fuseObjects() : Array
      {
         return _SafeStr_2878;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _width = param1.readInteger();
         _SafeStr_2160 = param1.readInteger();
         _SafeStr_2242 = param1.readString();
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            var _loc4_:FuseObjectData = new FuseObjectData();
            _loc4_.parse(param1);
            _SafeStr_2878.push(null);
            _loc3_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2242 = "_-V1O"
 * @identifier _SafeStr_2878 = "_-IK"
 */
