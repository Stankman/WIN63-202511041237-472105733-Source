package com.sulake.habbo.friendbar.landingview.widget
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISlotAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_6479;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_6480;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.ILayoutNameProvider;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6503;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6506;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.friendbar.landingview.widget.elements.TitleElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.elements._SafeCls_6505;
   
   public class GenericWidget implements ILandingViewWidget, ISlotAwareWidget, ISettingsAwareWidget, _SafeCls_6479, _SafeCls_6480
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_8690:int;
      
      private var _SafeStr_8758:String;
      
      private var _SafeStr_2882:_SafeCls_58;
      
      public function GenericWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         _SafeStr_2882 = new _SafeCls_58();
      }
      
      public static function configureLayout(param1:HabboLandingView, param2:int, param3:String, param4:_SafeCls_5986) : void
      {
         var _loc9_:Array = null;
         var _loc12_:String = null;
         var _loc11_:String = null;
         var _loc5_:String = getConf(param1,param2,param3,"layout");
         var _loc10_:Array = _loc5_.split(";");
         var _loc8_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(param4.findChildByName("bitmap"));
         var _loc6_:_SafeCls_5959 = param4.findChildByName("content_container");
         _loc6_.x = isWideSlot(param2) ? 230 : 0;
         param4.width = isWideSlot(param2) ? param1.dynamicLayoutLeftPaneWidth : param1.dynamicLayoutRightPaneWidth;
         for each(var _loc7_ in _loc10_)
         {
            _loc9_ = _loc7_.split(",");
            _loc12_ = _loc9_[0];
            _loc11_ = _loc9_[1];
            switch(_loc12_)
            {
               case "bitmap.uri":
                  _loc8_.assetUri = _loc11_;
                  break;
               case "bitmap.width":
                  _loc8_.width = parseInt(_loc11_);
                  break;
               case "bitmap.height":
                  _loc8_.height = parseInt(_loc11_);
                  break;
               case "bitmap.x":
                  _loc8_.x = parseInt(_loc11_);
                  break;
               case "bitmap.y":
                  _loc8_.y = parseInt(_loc11_);
                  break;
               case "content.x":
                  _loc6_.x = parseInt(_loc11_);
                  break;
               case "content.y":
                  _loc6_.y = parseInt(_loc11_);
                  break;
               case "content.width":
                  _loc6_.width = parseInt(_loc11_);
                  break;
               case "container.height":
                  param4.height = Math.max(parseInt(_loc11_),param4.height);
            }
         }
      }
      
      private static function getConf(param1:HabboLandingView, param2:int, param3:String, param4:String) : String
      {
         var _loc5_:String = param3 != null ? "landing.view." + param3 + "." + param4 : "landing.view.dynamic.slot." + param2 + "." + param4;
         return param1.getProperty(_loc5_);
      }
      
      private static function isWideSlot(param1:int) : Boolean
      {
         return param1 != 3 && param1 != 5;
      }
      
      public function set slot(param1:int) : void
      {
         _SafeStr_8690 = param1;
      }
      
      public function get configurationCode() : String
      {
         return _SafeStr_8758;
      }
      
      public function set configurationCode(param1:String) : void
      {
         _SafeStr_8758 = param1;
      }
      
      public function get container() : _SafeCls_5959
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
         for each(var _loc1_ in _SafeStr_2882)
         {
            if(_loc1_ is _SafeCls_47)
            {
               _SafeCls_47(_loc1_).dispose();
            }
         }
         _SafeStr_2882 = null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_5986(_landingView.getXmlWindow("generic_widget"));
         configureContentColumn();
         configureLayout(_landingView,_SafeStr_8690,_SafeStr_8758,_container);
      }
      
      public function getElementByName(param1:String) : IElementHandler
      {
         return _SafeStr_2882.getValue(param1) as IElementHandler;
      }
      
      private function configureContentColumn() : void
      {
         var _loc6_:Array = null;
         var _loc8_:String = null;
         var _loc1_:IElementHandler = null;
         var _loc9_:String = null;
         var _loc5_:_SafeCls_5959 = null;
         var _loc2_:String = getConf(_landingView,_SafeStr_8690,_SafeStr_8758,"conf");
         var _loc7_:Array = _loc2_.split(";");
         if(_loc2_ == null || _loc2_ == "")
         {
            return;
         }
         var _loc4_:IItemListWindow = IItemListWindow(_container.findChildByName("content_container"));
         var _loc13_:int = 0;
         var _loc12_:* = _loc7_;
         while(true)
         {
            for each(var _loc3_ in _loc12_)
            {
               _loc6_ = _loc3_.split(",");
               _loc8_ = _loc6_[0];
               _loc1_ = _SafeCls_6505.createHandler(_loc8_);
               _loc9_ = _loc1_ is ILayoutNameProvider ? ILayoutNameProvider(_loc1_).layoutName : "element_" + _loc8_;
               try
               {
                  _loc5_ = _landingView.getXmlWindow(_loc9_);
               }
               catch(e:Error)
               {
                  break;
               }
               if(_loc5_ == null)
               {
                  return;
               }
               if(_loc1_ != null)
               {
                  _loc1_.initialize(_landingView,_loc5_,_loc6_,this);
                  _SafeStr_2882.add(_loc8_,_loc1_);
               }
               if(_loc1_ is _SafeCls_6506 && Boolean(_SafeCls_6506(_loc1_).isFloating(isWideSlot(_SafeStr_8690))))
               {
                  if(_loc1_ is TitleElementHandler)
                  {
                     _loc5_.width = isWideSlot(_SafeStr_8690) ? _landingView.dynamicLayoutLeftPaneWidth : _landingView.dynamicLayoutRightPaneWidth;
                  }
                  _container.addChild(_loc5_);
               }
               else
               {
                  _loc4_.addListItem(_loc5_);
               }
            }
            return;
         }
      }
      
      public function refresh() : void
      {
         for each(var _loc1_ in _SafeStr_2882)
         {
            _loc1_.refresh();
         }
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
      
      public function disable() : void
      {
         for each(var _loc1_ in _SafeStr_2882)
         {
            if(_loc1_ is _SafeCls_6503)
            {
               _SafeCls_6503(_loc1_).disable();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6479 = "_-61w"
 * @identifier _SafeCls_6480 = "_-q3"
 * @identifier _SafeCls_6503 = "_-A1y"
 * @identifier _SafeCls_6505 = "_-1B"
 * @identifier _SafeCls_6506 = "_-D19"
 * @identifier _SafeStr_2882 = "_-NA"
 * @identifier _SafeStr_8690 = "_-BX"
 * @identifier _SafeStr_8758 = "_-oq"
 */
