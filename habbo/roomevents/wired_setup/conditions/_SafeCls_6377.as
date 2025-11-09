package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6377 extends DefaultConditionType
   {
      
      public function _SafeCls_6377()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.ACTOR_IS_WEARING_EFFECT;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_ACTOR_IS_WEARING_EFFECT;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(int(getInput(cont).text));
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         getInput(cont).text = param1.intParams[0];
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getInput(param1:_SafeCls_5986) : ITextFieldWindow
      {
         return ITextFieldWindow(param1.findChildByName("effect_id"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6377 = "_-D1i"
 * @identifier _SafeCls_6492 = "_-32x"
 */
