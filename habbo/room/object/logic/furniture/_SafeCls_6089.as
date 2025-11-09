package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_6089 extends _SafeCls_5958
   {
      
      public function _SafeCls_6089()
      {
         super();
      }
      
      override public function get widget() : String
      {
         return "RWE_CRAFTING";
      }
      
      override public function useObject() : void
      {
         super.useObject();
      }
      
      public function setAnimationState(param1:int) : void
      {
         if(object == null)
         {
            return;
         }
         var _loc2_:IRoomObjectModelController = object.getModelController();
         if(_loc2_ != null)
         {
            _loc2_.setNumber("furniture_automatic_state_index",param1,false);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5958 = "_-52w"
 * @identifier _SafeCls_6089 = "_-Gp"
 */
