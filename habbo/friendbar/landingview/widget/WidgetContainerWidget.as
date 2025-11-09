package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_158._SafeCls_1217;
   import _SafePkg_413._SafeCls_750;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISlotAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_6479;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.LandingViewWidgetType;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainer;
   import flash.utils.Dictionary;
   
   public class WidgetContainerWidget implements ILandingViewWidget, ISlotAwareWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_6557:Dictionary = new Dictionary();
      
      private var _SafeStr_7575:CommonWidgetSettings;
      
      private var _SafeStr_8690:int;
      
      private var _SafeStr_3104:String;
      
      private var _SafeStr_7751:WidgetContainer;
      
      public function WidgetContainerWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public static function hideChildren(param1:_SafeCls_5986) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            param1.getChildAt(_loc2_).visible = false;
            _loc2_++;
         }
      }
      
      public function set slot(param1:int) : void
      {
         _SafeStr_8690 = param1;
      }
      
      public function get container() : _SafeCls_5959
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_5986(_landingView.getXmlWindow("widget_container_widget"));
         _SafeStr_7575 = new CommonWidgetSettings(_landingView);
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_750(onTimingCode));
         _SafeStr_3104 = _landingView.getProperty("landing.view.dynamic.slot." + _SafeStr_8690 + ".conf");
      }
      
      public function refresh() : void
      {
         _landingView.send(new _SafeCls_1217(_SafeStr_3104));
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function refreshContent() : void
      {
         hideChildren(_container);
         if(_SafeStr_7751 != null)
         {
            _SafeStr_7751.refresh(_container);
            _SafeStr_7751.container.visible = true;
            _container.height = _SafeStr_7751.container.height;
            _container.width = _SafeStr_7751.container.width;
         }
      }
      
      private function createWidgetContainer(param1:String) : WidgetContainer
      {
         var _loc3_:String = _landingView.getProperty("landing.view." + param1 + ".widget");
         var _loc2_:ILandingViewWidget = LandingViewWidgetType.getWidgetForType(_loc3_,_landingView);
         if(_loc2_ == null)
         {
            return null;
         }
         if(_loc2_ is ISlotAwareWidget)
         {
            ISlotAwareWidget(_loc2_).slot = _SafeStr_8690;
         }
         if(_loc2_ is _SafeCls_6479)
         {
            _SafeCls_6479(_loc2_).configurationCode = param1;
         }
         var _loc4_:WidgetContainer = new WidgetContainer(_loc2_,null,_SafeStr_7575,_container);
         _SafeStr_6557[param1] = _loc4_;
         return _loc4_;
      }
      
      private function onTimingCode(param1:_SafeCls_750) : void
      {
         if(param1.getParser().schedulingStr == _SafeStr_3104 && !disposed)
         {
            switchCurrentWidget(param1.getParser().code);
            refreshContent();
         }
      }
      
      private function switchCurrentWidget(param1:String) : void
      {
         if(param1 == "")
         {
            _SafeStr_7751 = null;
            return;
         }
         var _loc2_:WidgetContainer = _SafeStr_6557[param1];
         if(_loc2_ == null)
         {
            _loc2_ = createWidgetContainer(param1);
         }
         _SafeStr_7751 = _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_750 = "_-V1e"
 * @identifier _SafeCls_1217 = "_-P12"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6479 = "_-61w"
 * @identifier _SafePkg_158 = "_-HQ"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafeStr_3104 = "_-s1u"
 * @identifier _SafeStr_6557 = "_-hV"
 * @identifier _SafeStr_7575 = "_-IQ"
 * @identifier _SafeStr_7751 = "_-5Z"
 * @identifier _SafeStr_8690 = "_-BX"
 */
