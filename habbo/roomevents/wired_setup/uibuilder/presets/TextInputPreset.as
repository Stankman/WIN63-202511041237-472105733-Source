package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TextInputPreset extends WiredUIPreset implements _SafeCls_75
   {
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7485:_SafeCls_5959;
      
      private var _SafeStr_6589:ITextFieldWindow;
      
      private var _SafeStr_6992:TextPreset;
      
      private var _SafeStr_3101:TextInputParam;
      
      private var _SafeStr_8993:String;
      
      private var _SafeStr_8529:Array = null;
      
      private var _SafeStr_8332:int;
      
      public function TextInputPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:TextInputParam)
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
            _SafeStr_6992 = param2.createText(param4.placeholder,new TextParam(2));
            _SafeStr_6992.window.blend = 0.5;
            _SafeStr_6992.window.tags.push("HALF_BLEND");
            _container.addChild(_SafeStr_6992.window);
            _SafeStr_6992.window.x = _SafeStr_8332 / 2;
            _SafeStr_6589.addEventListener("WE_CHANGE",updatePlaceholderVisibility);
            updatePlaceholderVisibility(null);
         }
         if(param4.width >= 0)
         {
            _SafeStr_7485.width = param4.width + _SafeStr_8332;
         }
         _SafeStr_6589.editable = param4.editable;
         _SafeStr_6589.restrict = param4.restrict;
         _container.addChild(_SafeStr_7485);
      }
      
      private function updatePlaceholderVisibility(param1:_SafeCls_5966) : void
      {
         _SafeStr_6992.window.visible = _SafeStr_6589.text.length == 0;
      }
      
      public function get text() : String
      {
         return _SafeStr_6589.text;
      }
      
      public function set text(param1:String) : void
      {
         _SafeStr_6589.text = param1;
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
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_3101.width >= 0;
      }
      
      override public function get staticWidth() : int
      {
         return _SafeStr_3101.width + _SafeStr_8332;
      }
      
      override protected function get childPresets() : Array
      {
         return _SafeStr_6992 == null ? [] : [_SafeStr_6992];
      }
      
      public function addListener(param1:Function) : void
      {
         if(_SafeStr_8529 == null)
         {
            _SafeStr_8529 = [];
            _SafeStr_8993 = _SafeStr_6589.text;
            _roomEvents.context.registerUpdateReceiver(this,0);
         }
         _SafeStr_8529.push(param1);
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_6589.text != _SafeStr_8993)
         {
            for each(var _loc2_ in _SafeStr_8529)
            {
               _loc2_(_SafeStr_6589.text);
            }
            _SafeStr_8993 = _SafeStr_6589.text;
         }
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
         _SafeStr_7485 = null;
         _SafeStr_6992 = null;
         _SafeStr_3101 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_3101 = "_-rJ"
 * @identifier _SafeStr_6589 = "_-c11"
 * @identifier _SafeStr_6992 = "_-w18"
 * @identifier _SafeStr_7485 = "_-v1e"
 * @identifier _SafeStr_8332 = "_-01J"
 * @identifier _SafeStr_8529 = "_-32G"
 * @identifier _SafeStr_8993 = "_-K2N"
 */
