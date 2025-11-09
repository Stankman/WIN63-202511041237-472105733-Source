package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   public class _SafeCls_6412 extends DefaultActionType
   {
      
      public function _SafeCls_6412()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.MOVE_FURNI_TO_FURNI;
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.mv." + param1;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6412 = "_-L23"
 * @identifier _SafeCls_6467 = "_-GY"
 */
