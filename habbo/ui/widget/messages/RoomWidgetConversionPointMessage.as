package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetConversionPointMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10286:String = "RWCPM_CONVERSION_POINT";
      
      private var _SafeStr_2537:String;
      
      private var _SafeStr_9922:String;
      
      private var _action:String;
      
      private var _extraString:String;
      
      private var _SafeStr_3677:int;
      
      public function RoomWidgetConversionPointMessage(param1:String, param2:String, param3:String, param4:String, param5:String = "", param6:int = 0)
      {
         super(param1);
         _SafeStr_2537 = param2;
         _SafeStr_9922 = param3;
         _action = param4;
         _extraString = param5 ? param5 : "";
         _SafeStr_3677 = param6 ? param6 : 0;
      }
      
      public function get category() : String
      {
         return _SafeStr_2537;
      }
      
      public function get pointType() : String
      {
         return _SafeStr_9922;
      }
      
      public function get action() : String
      {
         return _action;
      }
      
      public function get extraString() : String
      {
         return _extraString;
      }
      
      public function get extraInt() : int
      {
         return _SafeStr_3677;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_3677 = "_-Q5"
 * @identifier _SafeStr_9922 = "_-K2r"
 * @identifier _SafeStr_10286 = "_-v4"
 */
