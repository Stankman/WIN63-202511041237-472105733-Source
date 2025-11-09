package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderTypeSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6432 extends DefaultAddonType
   {
      
      private var _SafeStr_7714:PlaceholderNameSection;
      
      private var _SafeStr_7437:PlaceholderTypeSection;
      
      public function _SafeCls_6432()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474.USERNAME_PLACEHOLDER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7714 = param1.createPlaceholderNameSection(l("texts.placeholder_name"),"$");
         _SafeStr_7437 = param1.createPlaceholderTypeSection("user");
         param3.addElements(_SafeStr_7714,_SafeStr_7437);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:Array = param1.stringParam.split("\t");
         var _loc5_:Boolean = param1.getBoolean(0);
         var _loc4_:String = _loc2_[0];
         var _loc3_:String = _loc2_.length > 1 ? _loc2_[1] : "";
         _SafeStr_7714.placeholderName = _loc4_;
         _SafeStr_7437.isShowMultiple = _loc5_;
         _SafeStr_7437.delimiter = _loc3_;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7437.isShowMultiple ? 1 : 0];
      }
      
      override public function readStringParamFromForm() : String
      {
         if(!_SafeStr_7437.isShowMultiple)
         {
            return _SafeStr_7714.placeholderName;
         }
         return _SafeStr_7714.placeholderName + "\t" + _SafeStr_7437.delimiter;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6432 = "_-611"
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafeStr_7437 = "_-bt"
 * @identifier _SafeStr_7714 = "_-e16"
 */
