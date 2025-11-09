package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_2064._SafeCls_6478;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   
   public class DefaultVariableType extends DefaultElement implements _SafeCls_6157, _SafeCls_75
   {
      
      private var _initialVariableName:String;
      
      public function DefaultVariableType()
      {
         super();
      }
      
      protected static function isVariableStored(param1:int) : Boolean
      {
         return param1 == _SafeCls_6478._SafeStr_3840 || param1 == _SafeCls_6478._SafeStr_3822;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         super.onEditStart(param1);
         roomEvents.context.registerUpdateReceiver(this,0);
      }
      
      override public function onEditEnd() : void
      {
         super.onEditEnd();
         roomEvents.context.removeUpdateReceiver(this);
      }
      
      protected function get variableNameTxt() : ITextFieldWindow
      {
         return ITextFieldWindow(cont.findChildByName("variable_name"));
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:String = variableNameTxt.text;
         var _loc3_:String = variableNameTxt.text.split(" ").join("_").toLowerCase();
         if(_loc2_ != _loc3_)
         {
            variableNameTxt.text = _loc3_;
         }
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function set initialVariableName(param1:String) : void
      {
         _initialVariableName = param1;
         variableNameTxt.text = param1;
      }
      
      public function get initialVariableName() : String
      {
         return _initialVariableName;
      }
      
      public function variableType() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6157 = "_-Sy"
 * @identifier _SafeCls_6478 = "_-O"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3822 = "_-D2O"
 * @identifier _SafeStr_3840 = "_-p2"
 */
