package com.sulake.habbo.window.utils.tableview
{
   public class TableColumn
   {
      
      private var _SafeStr_2485:String;
      
      private var _columnName:String;
      
      private var _SafeStr_9962:Number;
      
      private var _SafeStr_9066:String;
      
      public function TableColumn(param1:String, param2:String, param3:Number, param4:String = "center")
      {
         super();
         _SafeStr_2485 = param1;
         _columnName = param2;
         _SafeStr_9962 = param3;
         if(param4 == "left")
         {
            param4 = "none";
         }
         _SafeStr_9066 = param4;
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get columnName() : String
      {
         return _columnName;
      }
      
      public function get widthFactor() : Number
      {
         return _SafeStr_9962;
      }
      
      public function get alignment() : String
      {
         return _SafeStr_9066;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_9066 = "_-jj"
 * @identifier _SafeStr_9962 = "_-Yx"
 */
