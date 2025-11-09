package com.sulake.habbo.ui.widget.chooser
{
   import com.sulake.habbo.utils._SafeCls_6145;
   
   public class ChooserItem
   {
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2537:int;
      
      private var _name:String;
      
      private var _SafeStr_2664:String;
      
      private var _SafeStr_2391:int;
      
      private var _lowerCaseName:String;
      
      public function ChooserItem(param1:int, param2:int, param3:String, param4:String = null, param5:int = 0)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2537 = param2;
         _name = param3;
         _SafeStr_2664 = param4;
         _SafeStr_2391 = param5;
         _lowerCaseName = _name.toLowerCase();
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get owner() : String
      {
         if(_SafeCls_6145.isBuilderClubId(_SafeStr_2485))
         {
            return "Builders Club";
         }
         return _SafeStr_2664;
      }
      
      public function get lowerCaseName() : String
      {
         return _lowerCaseName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6145 = "_-gQ"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2664 = "_-tD"
 */
