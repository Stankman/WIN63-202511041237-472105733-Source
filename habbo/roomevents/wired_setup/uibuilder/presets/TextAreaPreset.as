package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextAreaParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TextAreaPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7485:_SafeCls_5959;
      
      private var _SafeStr_6589:ITextFieldWindow;
      
      private var _SafeStr_6992:TextPreset;
      
      private var _SafeStr_3101:TextAreaParam;
      
      private var _SafeStr_8332:int;
      
      public function TextAreaPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:TextAreaParam)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("growing_container_view") as _SafeCls_5986;
         _SafeStr_7485 = param3.createTextInputView();
         _SafeStr_6589 = _SafeStr_7485.findChildByName("field") as ITextFieldWindow;
         _SafeStr_8332 = _SafeStr_7485.width - _SafeStr_6589.width;
         _SafeStr_3101 = param4;
         if(param4.maxCharacters > 0)
         {
            _SafeStr_6589.maxChars = param4.maxCharacters;
         }
         _SafeStr_6589.text = _SafeStr_3101.initialText;
         if(param4.placeholder != null)
         {
            _SafeStr_6992 = param2.createText(param4.placeholder,new TextParam(1));
            _SafeStr_6992.window.blend = 0.5;
            _SafeStr_6992.window.tags.push("HALF_BLEND");
            _SafeStr_6992.window.x = _SafeStr_8332 / 2;
            _container.addChild(_SafeStr_6992.window);
         }
         _SafeStr_6589.addEventListener("WE_CHANGE",textHasChanged);
         textHasChanged(null);
         _SafeStr_6589.multiline = true;
         _SafeStr_6589.wordWrap = false;
         if(param4.width >= 0)
         {
            _SafeStr_7485.width = param4.width + _SafeStr_8332;
         }
         _SafeStr_7485.height = param4.height;
         if(param4.maxLines >= 0)
         {
            _SafeStr_6589.maxLines = param4.maxLines;
         }
         _SafeStr_6589.editable = param4.editable;
         _SafeStr_6589.restrict = param4.restrict;
         _container.addChild(_SafeStr_7485);
      }
      
      private function textHasChanged(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_6992)
         {
            _SafeStr_6992.window.visible = _SafeStr_6589.length == 0;
         }
      }
      
      public function get text() : String
      {
         return _SafeStr_6589.text.replace(/\n\r/g,"\n").replace(/\r/g,"\n");
      }
      
      public function set text(param1:String) : void
      {
         _SafeStr_6589.text = param1.replace(/\n/g,"\r");
         textHasChanged(null);
      }
      
      public function reset() : void
      {
         _SafeStr_6589.text = "";
         textHasChanged(null);
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         var _loc2_:int = int(_SafeStr_3101.width >= 0 ? _SafeStr_3101.width + _SafeStr_8332 : param1);
         _SafeStr_7485.width = _loc2_;
         if(_SafeStr_6992 != null)
         {
            _SafeStr_6992.resizeToWidth(_loc2_ - _SafeStr_8332);
         }
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         return _SafeStr_6992 == null ? [] : [_SafeStr_6992];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _SafeStr_6992 = null;
         _SafeStr_3101 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_3101 = "_-rJ"
 * @identifier _SafeStr_6589 = "_-c11"
 * @identifier _SafeStr_6992 = "_-w18"
 * @identifier _SafeStr_7485 = "_-v1e"
 * @identifier _SafeStr_8332 = "_-01J"
 */
