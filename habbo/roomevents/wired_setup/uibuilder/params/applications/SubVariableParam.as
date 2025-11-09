package com.sulake.habbo.roomevents.wired_setup.uibuilder.params.applications
{
   public class SubVariableParam
   {
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      public function SubVariableParam(param1:int, param2:String)
      {
         super();
         this._SafeStr_2485 = param1;
         this._name = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get name() : String
      {
         return _name;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 */
