package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6436 extends DefaultTriggerConf
   {
      
      public function _SafeCls_6436()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6486.BOT_DESTINATION_REACHED;
      }
      
      override public function readStringParamFromForm() : String
      {
         return getInput(cont).text;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         getInput(cont).text = param1.stringParam;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getInput(param1:_SafeCls_5986) : ITextFieldWindow
      {
         return ITextFieldWindow(param1.findChildByName("bot_name"));
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title.bots";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6436 = "_-KI"
 * @identifier _SafeCls_6486 = "_-2h"
 */
