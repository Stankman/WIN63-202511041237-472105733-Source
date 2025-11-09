package com.sulake.habbo.friendbar.landingview.layout
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.IResizeAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_6480;
   
   public class WidgetContainer implements _SafeCls_47
   {
      
      private var _SafeStr_6541:ILandingViewWidget;
      
      private var _placeholderName:String;
      
      private var _SafeStr_9245:_SafeCls_5986;
      
      private var _SafeStr_2186:Boolean;
      
      private var _SafeStr_7575:CommonWidgetSettings;
      
      public function WidgetContainer(param1:ILandingViewWidget, param2:String, param3:CommonWidgetSettings, param4:_SafeCls_5986 = null)
      {
         super();
         _SafeStr_6541 = param1;
         _placeholderName = param2;
         _SafeStr_7575 = param3;
         _SafeStr_9245 = param4;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6541)
         {
            _SafeStr_6541.dispose();
            _SafeStr_6541 = null;
         }
         if(_SafeStr_7575)
         {
            _SafeStr_7575 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6541 == null && _SafeStr_7575 == null;
      }
      
      public function refresh(param1:_SafeCls_5986) : void
      {
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(param1.findChildByName("content_background"));
         if(!_SafeStr_2186)
         {
            _SafeStr_2186 = true;
            if(_placeholderName != null)
            {
               var _loc3_:_SafeCls_5959 = _loc2_.getChildByName(_placeholderName);
               return;
            }
            if(!(_SafeStr_9245 != null && _SafeStr_6541 != null))
            {
               return;
            }
            _SafeStr_6541.initialize();
            _SafeStr_9245.addChild(_SafeStr_6541.container);
         }
         if(_SafeStr_6541.container != null)
         {
            if(_SafeStr_6541 is ISettingsAwareWidget && _SafeStr_7575 != null)
            {
               ISettingsAwareWidget(_SafeStr_6541).settings = _SafeStr_7575;
            }
            _SafeStr_6541.refresh();
         }
      }
      
      public function get container() : _SafeCls_5959
      {
         return _SafeStr_6541.container;
      }
      
      public function windowResized() : void
      {
         if(_SafeStr_6541 != null && _SafeStr_6541.container != null && _SafeStr_6541 is IResizeAwareWidget)
         {
            IResizeAwareWidget(_SafeStr_6541).windowResized();
         }
      }
      
      public function disable() : void
      {
         if(_SafeStr_6541 != null && _SafeStr_6541.container != null && _SafeStr_6541 is _SafeCls_6480)
         {
            _SafeCls_6480(_SafeStr_6541).disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6480 = "_-q3"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7575 = "_-IQ"
 * @identifier _SafeStr_9245 = "_-814"
 */
