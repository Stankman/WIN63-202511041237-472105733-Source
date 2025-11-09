package com.sulake.habbo.room.object.logic.furniture
{
   public class _SafeCls_6054 extends FurnitureMultiStateLogic
   {
      
      public function _SafeCls_6054()
      {
         super();
      }
      
      override public function get widget() : String
      {
         return "RWE_CUSTOM_STACK_HEIGHT";
      }
      
      override public function initialize(param1:XML) : void
      {
         super.initialize(param1);
         if(object != null && object.getModelController() != null)
         {
            object.getModelController().setNumber("furniture_always_stackable",1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6054 = "_-qh"
 */
