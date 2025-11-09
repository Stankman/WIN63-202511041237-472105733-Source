package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TextPreset extends WiredUIPreset
   {
      
      private var _SafeStr_7311:TextParam;
      
      private var _window:ITextWindow;
      
      public function TextPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:TextParam)
      {
         super(param1,param2,param3);
         _SafeStr_7311 = param5;
         _window = createView();
         if(_SafeStr_7311.fontSize != -1)
         {
            _window.fontSize = _SafeStr_7311.fontSize;
         }
         if(_SafeStr_7311.textColor != 0)
         {
            _window.textColor = _SafeStr_7311.textColor;
         }
         _window.text = param4;
         if(param5.mode == 1)
         {
            _window.multiline = true;
            _window.wordWrap = true;
            _window.maxLines = param5.maxLines;
            if(param5.alignment != null)
            {
               _window.autoSize = param5.alignment;
            }
         }
         if(param5.mode == 2)
         {
            _window.overflowReplace = "...";
            _window.autoSize = "none";
         }
      }
      
      protected function createView() : ITextWindow
      {
         var _loc1_:ITextWindow = _SafeStr_6580.createTextView(_SafeStr_7311.bold);
         _loc1_.underline = _SafeStr_7311.underline;
         return _loc1_;
      }
      
      public function get text() : String
      {
         return _window.text;
      }
      
      public function set text(param1:String) : void
      {
         _window.text = param1;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return canStretch;
      }
      
      override public function get staticWidth() : int
      {
         if(canStretch)
         {
            return _window.width;
         }
         throw new Exception("Non stretching text has no static width");
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         if(!canStretch)
         {
            _window.width = param1;
         }
      }
      
      public function get canStretch() : Boolean
      {
         return _SafeStr_7311.mode == 0;
      }
      
      public function get width() : int
      {
         return _window.width;
      }
      
      public function get fontSize() : int
      {
         return (_window as ITextWindow).fontSize;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _window.dispose();
         _window = null;
         _SafeStr_7311 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_7311 = "_-g1W"
 */
