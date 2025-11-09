package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   public class _SafeCls_6296 extends DefaultActionType
   {
      
      public function _SafeCls_6296()
      {
         super();
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.users.title.bots";
         }
         return super.userSelectionTitle(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6296 = "_-R1z"
 */
