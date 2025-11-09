package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class WiredUIPreset implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      protected var _roomEvents:HabboUserDefinedRoomEvents;
      
      protected var _SafeStr_6665:PresetManager;
      
      protected var _SafeStr_6580:WiredStyle;
      
      private var _SafeStr_8162:SpacerPreset;
      
      private var _blendingBackgroundColor:int = 0;
      
      private var _SafeStr_8412:Boolean;
      
      public function WiredUIPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super();
         _roomEvents = param1;
         _SafeStr_6665 = param2;
         _SafeStr_6580 = param3;
      }
      
      protected static function toArray(param1:*) : Array
      {
         var _loc2_:Array = [];
         for each(var _loc3_ in param1)
         {
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function get window() : _SafeCls_5959
      {
         return null;
      }
      
      public function resizeToWidth(param1:int) : void
      {
      }
      
      public function hasStaticWidth() : Boolean
      {
         return false;
      }
      
      public function get staticWidth() : int
      {
         return -1;
      }
      
      public function alignRight() : WiredUIPreset
      {
         return new AlignRightWrapperPreset(_roomEvents,_SafeStr_6665,_SafeStr_6580,this);
      }
      
      public function alignCenter() : WiredUIPreset
      {
         return new AlignCenterWrapperPreset(_roomEvents,_SafeStr_6665,_SafeStr_6580,this);
      }
      
      public function staticHeight(param1:int) : WiredUIPreset
      {
         return new StaticHeightPreset(_roomEvents,_SafeStr_6665,_SafeStr_6580,this,param1);
      }
      
      public function wrapWindow(param1:_SafeCls_5959) : WiredUIPreset
      {
         return new WindowWrapperPreset(_roomEvents,_SafeStr_6665,_SafeStr_6580,param1);
      }
      
      public function noDisable() : WiredUIPreset
      {
         window.tags.push("DO_NOT_DISABLE");
         return this;
      }
      
      public function halfBlend() : WiredUIPreset
      {
         window.blend = 0.5;
         window.tags.push("HALF_BLEND");
         return this;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         if(_SafeStr_8412 == param1)
         {
            return;
         }
         _SafeStr_8412 = param1;
         updateDisabledState();
      }
      
      protected function updateDisabledState() : void
      {
         Util.disableSection(window,_SafeStr_8412);
         if(!_SafeStr_8412)
         {
            for each(var _loc1_ in childPresets)
            {
               _loc1_.updateDisabledState();
            }
         }
      }
      
      protected function get childPresets() : Array
      {
         return [];
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_8412;
      }
      
      public function set visible(param1:Boolean) : void
      {
         window.visible = param1;
      }
      
      public function get visible() : Boolean
      {
         return window.visible;
      }
      
      protected function loc(param1:String) : String
      {
         return _roomEvents.localization.getLocalization(param1,param1);
      }
      
      protected function l(param1:String) : String
      {
         return _roomEvents.localization.getLocalization("wiredfurni.params." + param1,param1);
      }
      
      protected function get localizations() : _SafeCls_52
      {
         return _roomEvents.localization;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_8162 = null;
         _roomEvents = null;
         _SafeStr_6580 = null;
         _SafeStr_6665 = null;
         for each(var _loc1_ in childPresets)
         {
            _loc1_.dispose();
         }
         _disposed = true;
      }
      
      public function set blendSpacer(param1:SpacerPreset) : void
      {
         _SafeStr_8162 = param1;
         updateBackgroundColorBlending();
      }
      
      protected function set blendingBackgroundColor(param1:int) : void
      {
         _blendingBackgroundColor = param1;
         updateBackgroundColorBlending();
      }
      
      private function updateBackgroundColorBlending() : void
      {
         var _loc1_:* = false;
         if(_SafeStr_8162 != null)
         {
            _loc1_ = _blendingBackgroundColor != 0;
            _SafeStr_8162.backgroundEnabled = _loc1_;
            if(_loc1_)
            {
               _SafeStr_8162.backgroundColor = _blendingBackgroundColor;
            }
         }
      }
      
      protected function getAssetFullName(param1:String) : String
      {
         return "wired_styles_" + _SafeStr_6580.name + "_" + param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6665 = "_-ii"
 * @identifier _SafeStr_8162 = "_-Q1s"
 * @identifier _SafeStr_8412 = "_-cI"
 */
