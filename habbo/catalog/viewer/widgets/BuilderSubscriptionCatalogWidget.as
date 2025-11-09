package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBuilderSubscriptionUpdatedEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class BuilderSubscriptionCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_47
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_8761:String;
      
      public function BuilderSubscriptionCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_8761 = _catalog.getProperty("builders_club.buy_membership_page");
         updateSubscriptionInfo();
         _window.procedure = windowProcedure;
         events.addEventListener("CWE_BUILDER_SUBSCRIPTION_UPDATED",onBuilderSubscriptionUpdated);
         return true;
      }
      
      private function updateSubscriptionInfo() : void
      {
         var _loc4_:Number = _catalog.builderSecondsLeft;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("subscribe_button");
         var _loc3_:_SafeCls_5959 = _window.findChildByName("subscribe_button_sms");
         var _loc1_:_SafeCls_5959 = _window.findChildByName("subscribe_button_big");
         var _loc5_:_SafeCls_5959 = _window.findChildByName("try_button");
         if(_loc5_ == null || _loc2_ == null || _loc1_ == null)
         {
            return;
         }
         if(_loc4_ > 0 || _catalog.getCatalogNavigator("BUILDERS_CLUB").getOptionalNodeByName(_catalog.getProperty("builders_club.try_page")) == null)
         {
            _loc1_.visible = true;
            _loc2_.visible = false;
            _loc5_.visible = false;
            _loc3_.visible = false;
         }
         else
         {
            _loc1_.visible = false;
            _loc2_.visible = false;
            _loc5_.visible = true;
            _loc3_.visible = false;
         }
         if(_SafeStr_8761 != null && _SafeStr_8761 != "")
         {
            _loc3_.visible = true;
            if(!_loc5_.visible)
            {
               _loc3_.x = _loc5_.x;
               _loc3_.y = _loc5_.y;
            }
            if(_loc1_.visible)
            {
               _loc1_.visible = false;
               _loc2_.visible = false;
            }
         }
      }
      
      private function onBuilderSubscriptionUpdated(param1:CatalogWidgetBuilderSubscriptionUpdatedEvent) : void
      {
         updateSubscriptionInfo();
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "subscribe_button_big":
            case "subscribe_button":
               HabboWebTools.openWebPageAndMinimizeClient(_catalog.getProperty("web.shop.subscription.relativeUrl"));
               break;
            case "subscribe_button_sms":
               HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_8761);
               break;
            case "try_button":
               _catalog.openCatalogPage(_catalog.getProperty("builders_club.try_page"),"BUILDERS_CLUB");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_8761 = "_-QO"
 */
