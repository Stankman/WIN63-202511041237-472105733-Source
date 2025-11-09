package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import _SafePkg_1436._SafeCls_1961;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   
   public class FuseObjectData
   {
      
      private var _name:String;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2146:int;
      
      private var _SafeStr_2143:int;
      
      private var _SafeStr_2957:int;
      
      private var _SafeStr_3083:int;
      
      private var _SafeStr_2160:int;
      
      private var _SafeStr_3136:int;
      
      private var _SafeStr_3579:int;
      
      private var _SafeStr_3620:Boolean;
      
      private var _SafeStr_3054:IStuffData;
      
      public function FuseObjectData()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _name = param1.readString();
         _SafeStr_2485 = param1.readInteger();
         _SafeStr_2146 = param1.readInteger();
         _SafeStr_2143 = param1.readInteger();
         _SafeStr_2957 = param1.readInteger();
         _SafeStr_3083 = param1.readInteger();
         _SafeStr_2160 = param1.readInteger();
         _SafeStr_3136 = param1.readInteger();
         _SafeStr_3579 = param1.readInteger();
         _SafeStr_3620 = param1.readBoolean();
         _SafeStr_3054 = _SafeCls_1961.parseStuffData(param1);
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get xDimension() : int
      {
         return _SafeStr_2957;
      }
      
      public function get yDimension() : int
      {
         return _SafeStr_3083;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
      
      public function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      public function get altitude() : int
      {
         return _SafeStr_3579;
      }
      
      public function get canStandOn() : Boolean
      {
         return _SafeStr_3620;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1961 = "_-E25"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2957 = "_-S11"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3083 = "_-41O"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3579 = "_-6d"
 * @identifier _SafeStr_3620 = "_-p9"
 */
