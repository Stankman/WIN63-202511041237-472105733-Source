package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1980
   {
      
      private var _SafeStr_2992:int;
      
      private var _startTime:int;
      
      private var _endTime:int;
      
      private var _SafeStr_3306:Boolean;
      
      private var _SafeStr_3250:int;
      
      private var _SafeStr_3407:Boolean;
      
      private var _SafeStr_2250:String;
      
      public function _SafeCls_1980(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_2992 = param1.readInteger();
         _startTime = param1.readInteger();
         _endTime = param1.readInteger();
         _SafeStr_3306 = param1.readBoolean();
         _SafeStr_3250 = param1.readInteger();
         _SafeStr_3407 = param1.readBoolean();
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               _SafeStr_2250 = "s";
               break;
            case 1:
               _SafeStr_2250 = "i";
               break;
            case 2:
               _SafeStr_2250 = "cl";
               break;
            default:
               _SafeStr_2250 = "s";
         }
      }
      
      public function get itemTypeId() : int
      {
         return _SafeStr_2992;
      }
      
      public function get startTime() : int
      {
         return _startTime;
      }
      
      public function get endTime() : int
      {
         return _endTime;
      }
      
      public function get regionLocked() : Boolean
      {
         return _SafeStr_3306;
      }
      
      public function get price() : int
      {
         return _SafeStr_3250;
      }
      
      public function get limitedEdition() : Boolean
      {
         return _SafeStr_3407;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_2250;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1980 = "_-D1a"
 * @identifier _SafeStr_2250 = "_-E1Q"
 * @identifier _SafeStr_2992 = "_-St"
 * @identifier _SafeStr_3250 = "_-Y1M"
 * @identifier _SafeStr_3306 = "_-oH"
 * @identifier _SafeStr_3407 = "_-51I"
 */
