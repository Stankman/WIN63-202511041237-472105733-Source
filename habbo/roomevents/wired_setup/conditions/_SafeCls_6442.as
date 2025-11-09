package com.sulake.habbo.roomevents.wired_setup.conditions
{
   public class _SafeCls_6442 extends DefaultConditionType
   {
      
      public function _SafeCls_6442()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.STUFF_TYPE_MATCHES;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_STUFF_TYPE_MATCHES;
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.match." + param1;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6442 = "_-N1"
 * @identifier _SafeCls_6492 = "_-32x"
 */
