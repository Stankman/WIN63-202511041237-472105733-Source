package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_6191;
   
   public class SourceTypeSelectorParam
   {
      
      private var _SafeStr_2626:Array;
      
      private var _SafeStr_9677:int;
      
      private var _SafeStr_2200:_SafeCls_6191;
      
      public function SourceTypeSelectorParam(param1:Array, param2:_SafeCls_6191, param3:int = 0)
      {
         super();
         _SafeStr_2626 = param1;
         _SafeStr_9677 = param3;
         _SafeStr_2200 = param2;
      }
      
      public function get ids() : Array
      {
         return _SafeStr_2626;
      }
      
      public function get currentSelection() : int
      {
         return _SafeStr_9677;
      }
      
      public function get listener() : _SafeCls_6191
      {
         return _SafeStr_2200;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafeStr_2200 = "_-E2O"
 * @identifier _SafeStr_2626 = "_-Mo"
 * @identifier _SafeStr_9677 = "_-6o"
 */
