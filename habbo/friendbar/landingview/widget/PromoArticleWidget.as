package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_228._SafeCls_227;
   import _SafePkg_228._SafeCls_2063;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.landingview._SafeCls_1010;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class PromoArticleWidget implements ILandingViewWidget, ISettingsAwareWidget, _SafeCls_75
   {
      
      private static const REFRESH_PERIOD_IN_MILLIS:Number = 600000;
      
      private static const FADE_LENGTH:Number = 500;
      
      private static const MAX_ARTICLES:int = 10;
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7237:int = 0;
      
      private var _SafeStr_2895:Array = [];
      
      private var _lastRequestTime:Date;
      
      private var _SafeStr_7811:IMessageEvent;
      
      private var _SafeStr_7669:uint = 0;
      
      public function PromoArticleWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_5986(_landingView.getXmlWindow("promo_article"));
         _container.procedure = onMouse;
         _SafeStr_7811 = new _SafeCls_227(onPromoArticles);
         _landingView.communicationManager.addHabboConnectionMessageEvent(_SafeStr_7811);
      }
      
      public function refresh() : void
      {
         if(_lastRequestTime == null || _lastRequestTime.time + 600000 < new Date().time)
         {
            _landingView.send(new _SafeCls_1010());
            _lastRequestTime = new Date();
         }
         else
         {
            goToArticle(_SafeStr_7237);
         }
      }
      
      public function get container() : _SafeCls_5959
      {
         return _container;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7811 && _landingView)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_7811);
            _SafeStr_7811.dispose();
            _SafeStr_7811 = null;
         }
         if(_container)
         {
            _container.dispose();
            _container = null;
         }
         _landingView = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
      
      private function refreshContent() : void
      {
         setArticleContent();
         setNavigationDisks();
      }
      
      private function setArticleContent() : void
      {
         var _loc1_:_SafeCls_2063 = _SafeStr_2895[_SafeStr_7237];
         if(_loc1_)
         {
            _container.findChildByName("promo_title").caption = _loc1_.title;
            _container.findChildByName("promo_text").caption = _loc1_.bodyText;
            _container.findChildByName("button").visible = !(_loc1_.linkType == 2 || _loc1_.linkType == 0 && _loc1_.linkContent == "");
            _container.findChildByName("button").immediateClickMode = true;
            _container.findChildByName("button").caption = _loc1_.buttonText;
            _container.findChildByName("promo_image").visible = _loc1_.imageUrl != "";
            try
            {
               IStaticBitmapWrapperWindow(_container.findChildByName("promo_image")).assetUri = "${image.library.url}" + _loc1_.imageUrl;
            }
            catch(e:Error)
            {
               _landingView.context.warning("Missing image url for promo article with title: " + _loc1_.title);
            }
         }
      }
      
      private function setNavigationDisks() : void
      {
         var _loc3_:int = 0;
         var _loc4_:IRegionWindow = null;
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_container.findChildByName("navigation"));
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            _loc4_ = IRegionWindow(_loc1_.getChildAt(_loc3_));
            if(_SafeStr_2895.length > _loc3_)
            {
               var _loc2_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_loc4_.getChildAt(0));
               null.assetUri = "progress_disk_flat_" + (_SafeStr_7237 == _loc3_ ? "on" : "off");
               _loc4_.visible = true;
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc3_++;
         }
      }
      
      private function goToArticle(param1:int) : void
      {
         var _loc2_:* = param1 == _SafeStr_7237;
         if(_SafeStr_2895.length == 0)
         {
            return;
         }
         if(param1 < 0)
         {
            _SafeStr_7237 = _SafeStr_2895.length - 1;
         }
         else if(param1 >= _SafeStr_2895.length)
         {
            _SafeStr_7237 = 0;
         }
         else
         {
            _SafeStr_7237 = param1;
         }
         if(_loc2_)
         {
            refreshContent();
         }
         else
         {
            startFade();
         }
      }
      
      private function startFade() : void
      {
         _SafeStr_7669 = 0;
         _landingView.registerUpdateReceiver(this,1);
      }
      
      private function stopFade() : void
      {
         _landingView.removeUpdateReceiver(this);
         setBlend(1);
      }
      
      private function followLink() : void
      {
         var _loc1_:_SafeCls_2063 = _SafeStr_2895[_SafeStr_7237];
         switch(_loc1_.linkType)
         {
            case 0:
               HabboWebTools.openWebPage(_loc1_.linkContent);
               break;
            case 1:
               _landingView.context.createLinkEvent(_loc1_.linkContent);
         }
      }
      
      private function onMouse(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2.name == "article_navigation")
         {
            if(param1.type == "WME_OVER")
            {
               hoverOverNavigation(param2,true);
            }
            else if(param1.type == "WME_OUT" && param2.id != _SafeStr_7237)
            {
               hoverOverNavigation(param2,false);
            }
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "button":
               followLink();
               break;
            case "article_navigation":
               goToArticle(param2.id);
         }
      }
      
      private function hoverOverNavigation(param1:_SafeCls_5959, param2:Boolean) : void
      {
         var _loc3_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_SafeCls_5986(param1).getChildAt(0));
         if(!_loc3_)
         {
            return;
         }
         _loc3_.assetUri = "progress_disk_flat_" + (param2 ? "on" : "off");
      }
      
      private function onPromoArticles(param1:_SafeCls_227) : void
      {
         _SafeStr_2895 = [];
         for each(var _loc2_ in param1.getParser().articles)
         {
            _SafeStr_2895.push(_loc2_);
         }
         refresh();
      }
      
      private function setBlend(param1:Number) : void
      {
         _container.findChildByName("promo_title").blend = param1;
         _container.findChildByName("promo_text").blend = param1;
         _container.findChildByName("button").blend = param1;
         _container.findChildByName("promo_image").blend = param1;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:uint = _SafeStr_7669 + param1;
         if(_SafeStr_7669 < 500)
         {
            setBlend(Math.max(0,1 - _SafeStr_7669 / 500));
            if(_loc2_ >= 500)
            {
               refreshContent();
            }
         }
         else
         {
            setBlend(Math.min(1,(_SafeStr_7669 - 500) / 500));
         }
         _SafeStr_7669 = _loc2_;
         if(_SafeStr_7669 >= 500 * 2)
         {
            stopFade();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_227 = "_-cP"
 * @identifier _SafeCls_1010 = "_-OY"
 * @identifier _SafeCls_2063 = "_-u1T"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_228 = "_-EO"
 * @identifier _SafeStr_2895 = "_-UO"
 * @identifier _SafeStr_7237 = "_-lt"
 * @identifier _SafeStr_7669 = "_-E2c"
 * @identifier _SafeStr_7811 = "_-p1"
 */
