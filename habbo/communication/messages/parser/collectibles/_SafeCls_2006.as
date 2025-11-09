package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2006
   {
      
      protected var _SafeStr_3387:int;
      
      protected var _SafeStr_2992:String;
      
      protected var _SafeStr_2618:int;
      
      protected var _petFigureString:String;
      
      protected var _SafeStr_2884:Vector.<int>;
      
      protected var _SafeStr_2574:String;
      
      protected var _SafeStr_3652:String;
      
      public function _SafeCls_2006(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3387 = param1.readShort();
         _SafeStr_2992 = param1.readString();
         _SafeStr_2618 = param1.readInteger();
         readAdditionalParams(param1);
         _petFigureString = param1.readString();
         _SafeStr_2884 = new Vector.<int>();
         var _loc3_:int = param1.readInteger();
         var _loc2_:int = 0;
         while(0 < _loc3_)
         {
            _SafeStr_2884.push(param1.readInteger());
            _loc2_++;
         }
         _SafeStr_2574 = param1.readString();
         _SafeStr_3652 = param1.readString();
      }
      
      public function readAdditionalParams(param1:IMessageDataWrapper) : void
      {
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_3387;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_2992;
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function get petFigureString() : String
      {
         return _petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_2884;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get rarity() : String
      {
         return _SafeStr_3652;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_2618 = "_-G1Y"
 * @identifier _SafeStr_2884 = "_-a1O"
 * @identifier _SafeStr_2992 = "_-St"
 * @identifier _SafeStr_3387 = "_-72B"
 * @identifier _SafeStr_3652 = "_-D1N"
 */
