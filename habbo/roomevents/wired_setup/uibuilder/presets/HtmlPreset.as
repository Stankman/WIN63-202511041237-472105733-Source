package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.HtmlTextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class HtmlPreset extends TextPreset
   {
      
      private var _SafeStr_7311:HtmlTextParam;
      
      public function HtmlPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:HtmlTextParam)
      {
         super(param1,param2,param3,param4,param5);
         _SafeStr_7311 = param5;
         (window as _SafeCls_6022).selectable = _SafeStr_7311.selectable;
      }
      
      override protected function createView() : ITextWindow
      {
         return _SafeStr_6580.createHtmlView();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_7311 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_7311 = "_-g1W"
 */
