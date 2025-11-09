package com.sulake.habbo.window.utils.tableview
{
   public class TableCell
   {
      
      public static var _SafeStr_6606:int = 0;
      
      public static var _SafeStr_8783:int = 1;
      
      private var _SafeStr_2391:int;
      
      private var _SafeStr_6658:Object;
      
      private var _SafeStr_9446:Boolean;
      
      private var _SafeStr_9650:Boolean;
      
      private var _SafeStr_9568:String;
      
      private var _linkClickCallback:Function;
      
      private var _highlightOnChange:Boolean;
      
      private var _SafeStr_9506:String;
      
      private var _textColor:int;
      
      private var _SafeStr_9785:String;
      
      private var _extraBtnCallback:Function;
      
      public function TableCell(param1:int, param2:Object, param3:Boolean = false, param4:Boolean = false, param5:String = null, param6:Function = null, param7:Boolean = false, param8:String = null, param9:uint = 0)
      {
         super();
         _SafeStr_2391 = param1;
         _SafeStr_6658 = param2;
         _SafeStr_9650 = param3;
         _SafeStr_9446 = param4;
         _linkClickCallback = param6;
         if(param5 == null && (param3 || param4))
         {
            param5 = param2 as String;
         }
         _SafeStr_9568 = param5;
         _highlightOnChange = param7;
         _SafeStr_9506 = param8;
         _textColor = param9;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get isEditable() : Boolean
      {
         return _SafeStr_9650;
      }
      
      public function get contents() : Object
      {
         return _SafeStr_6658;
      }
      
      public function get isInspectable() : Boolean
      {
         return _SafeStr_9446;
      }
      
      public function get textFieldValue() : String
      {
         return _SafeStr_9568;
      }
      
      public function get linkClickCallback() : Function
      {
         return _linkClickCallback;
      }
      
      public function get highlightOnChange() : Boolean
      {
         return _highlightOnChange;
      }
      
      public function get tooltipText() : String
      {
         return _SafeStr_9506;
      }
      
      public function get textColor() : int
      {
         return _textColor;
      }
      
      public function setExtraBtn(param1:String, param2:Function) : *
      {
         _SafeStr_9785 = param1;
         _extraBtnCallback = param2;
      }
      
      public function get extraBtn() : String
      {
         return _SafeStr_9785;
      }
      
      public function get extraBtnCallback() : Function
      {
         return _extraBtnCallback;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_6658 = "_-LJ"
 * @identifier _SafeStr_8783 = "_-K2e"
 * @identifier _SafeStr_9446 = "_-62W"
 * @identifier _SafeStr_9506 = "_-815"
 * @identifier _SafeStr_9568 = "_-t1z"
 * @identifier _SafeStr_9650 = "_-h18"
 * @identifier _SafeStr_9785 = "_-qw"
 */
