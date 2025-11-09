package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_2064._SafeCls_6478;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   
   public class _SafeCls_6298 extends DefaultElement implements _SafeCls_6157
   {
      
      private var _initialVariableName:String;
      
      public function _SafeCls_6298()
      {
         super();
      }
      
      protected static function isVariableStored(param1:int) : Boolean
      {
         return param1 == _SafeCls_6478._SafeStr_3840 || param1 == _SafeCls_6478._SafeStr_3822;
      }
      
      public function set initialVariableName(param1:String) : void
      {
         _initialVariableName = param1;
         variableNameSection.variableName = param1;
      }
      
      public function get initialVariableName() : String
      {
         return _initialVariableName;
      }
      
      public function variableType() : int
      {
         return 0;
      }
      
      protected function get variableNameSection() : VariableNameSection
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6157 = "_-Sy"
 * @identifier _SafeCls_6298 = "_-th"
 * @identifier _SafeCls_6478 = "_-O"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3822 = "_-D2O"
 * @identifier _SafeStr_3840 = "_-p2"
 */
