package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class UsersByName extends DefaultSelectorType
   {
      
      public function UsersByName()
      {
         super();
      }
      
      private static function getInput(param1:_SafeCls_5986) : ITextFieldWindow
      {
         return ITextFieldWindow(param1.findChildByName("names_input"));
      }
      
      override public function get code() : int
      {
         return SelectorCodes.USERS_BY_NAME;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc2_:String = getInput(cont).text;
         return _loc2_.replace(/\n\r/g,"\t").replace(/\r/g,"\t").replace(/\n/g,"\t");
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         getInput(cont).text = param1.stringParam.replace(/\t/g,"\r");
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
